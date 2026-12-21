import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../services/finance_service.dart';
import '../services/rate_limiter.dart';

class TransactionEndpoint extends Endpoint {
  Future<List<SpendTransaction>> list(
    Session session, {
    String? query,
    int? categoryId,
    int? walletId,
    DateTime? from,
    DateTime? to,
    int limit = 100,
    int offset = 0,
  }) async {
    final userId = requireUserId(session);
    final transactions = await transactionsFor(session, userId);
    final search = query?.trim().toLowerCase();
    final filtered = transactions.where((transaction) {
      if (categoryId != null && transaction.categoryId != categoryId) {
        return false;
      }
      if (walletId != null && transaction.walletId != walletId) return false;
      if (from != null && transaction.occurredAt.isBefore(from.toUtc())) {
        return false;
      }
      if (to != null && !transaction.occurredAt.isBefore(to.toUtc())) {
        return false;
      }
      if (search != null && search.isNotEmpty) {
        final haystack = [
          transaction.description,
          transaction.merchant ?? '',
          transaction.note ?? '',
        ].join(' ').toLowerCase();
        if (!haystack.contains(search)) return false;
      }
      return true;
    }).toList();
    final start = offset.clamp(0, filtered.length).toInt();
    final safeLimit = limit.clamp(1, 500).toInt();
    final end = (start + safeLimit).clamp(start, filtered.length).toInt();
    return filtered.sublist(start, end);
  }

  Future<SpendTransaction> create(
    Session session, {
    required int amountMinor,
    required String description,
    TransactionType type = TransactionType.expense,
    int? categoryId,
    int? walletId,
    int? toWalletId,
    String? merchant,
    DateTime? occurredAt,
    String? note,
  }) async {
    final userId = requireUserId(session);
    RateLimiter.check(userId, 'transaction.create', maxRequests: 60);
    await ensureProfile(session, userId);
    return createTransactionRecord(
      session,
      userId,
      amountMinor: amountMinor,
      description: description,
      type: type,
      categoryId: categoryId,
      walletId: walletId,
      toWalletId: toWalletId,
      merchant: merchant,
      occurredAt: occurredAt,
      note: note,
    );
  }

  Future<SpendTransaction> update(
    Session session, {
    required int transactionId,
    int? amountMinor,
    String? description,
    TransactionType? type,
    int? categoryId,
    int? walletId,
    int? toWalletId,
    String? merchant,
    DateTime? occurredAt,
    String? note,
  }) async {
    final userId = requireUserId(session);
    final existing = await SpendTransaction.db.findFirstRow(
      session,
      where: (t) => t.id.equals(transactionId) & t.userId.equals(userId),
    );
    if (existing == null) {
      throw ArgumentError.value(
        transactionId,
        'transactionId',
        'Transaction not found',
      );
    }
    return updateTransactionRecord(
      session,
      userId,
      existing,
      amountMinor: amountMinor,
      description: description,
      type: type,
      categoryId: categoryId,
      walletId: walletId,
      toWalletId: toWalletId,
      merchant: merchant,
      occurredAt: occurredAt,
      note: note,
    );
  }

  Future<void> delete(Session session, int transactionId) async {
    final userId = requireUserId(session);
    final existing = await SpendTransaction.db.findFirstRow(
      session,
      where: (t) => t.id.equals(transactionId) & t.userId.equals(userId),
    );
    if (existing == null) return;
    await removeTransactionRecord(session, userId, existing);
  }
}
