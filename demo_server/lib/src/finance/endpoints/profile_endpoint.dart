import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../services/finance_service.dart';

class ProfileEndpoint extends Endpoint {
  Future<UserProfile> getOrCreate(Session session) async {
    final userId = requireUserId(session);
    return ensureProfile(session, userId);
  }

  Future<UserProfile> update(
    Session session, {
    String? displayName,
    String? college,
    int? monthlyIncomeMinor,
    String? currencyCode,
    String? financialGoal,
    String? riskTolerance,
    bool? onboardingComplete,
  }) async {
    final userId = requireUserId(session);
    final profile = await ensureProfile(session, userId);

    if (monthlyIncomeMinor != null && monthlyIncomeMinor < 0) {
      throw ArgumentError.value(
        monthlyIncomeMinor,
        'monthlyIncomeMinor',
        'Must not be negative',
      );
    }

    final name = displayName?.trim();
    final updated = profile.copyWith(
      displayName: name == null || name.isEmpty ? profile.displayName : name,
      college: college?.trim(),
      monthlyIncomeMinor: monthlyIncomeMinor ?? profile.monthlyIncomeMinor,
      currencyCode: (currencyCode?.trim().isEmpty ?? true)
          ? profile.currencyCode
          : currencyCode!.trim(),
      financialGoal: financialGoal?.trim(),
      riskTolerance: riskTolerance ?? profile.riskTolerance,
      onboardingComplete: onboardingComplete ?? profile.onboardingComplete,
      updatedAt: DateTime.now().toUtc(),
    );
    return UserProfile.db.updateRow(session, updated);
  }

  Future<DashboardSummary> dashboard(Session session) async {
    final userId = requireUserId(session);
    return dashboardFor(session, userId);
  }

  Future<List<Wallet>> wallets(Session session) async {
    final userId = requireUserId(session);
    await ensureProfile(session, userId);
    return walletsFor(session, userId);
  }

  Future<Wallet> createWallet(
    Session session, {
    required String name,
    WalletType type = WalletType.bank,
    int balanceMinor = 0,
    bool isDefault = false,
  }) async {
    final userId = requireUserId(session);
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError.value(name, 'name', 'Cannot be empty');
    }
    if (balanceMinor < 0) {
      throw ArgumentError.value(
        balanceMinor,
        'balanceMinor',
        'Must not be negative',
      );
    }
    if (isDefault) {
      final wallets = await walletsFor(session, userId);
      for (final wallet in wallets) {
        if (wallet.isDefault) {
          await Wallet.db.updateRow(
            session,
            wallet.copyWith(isDefault: false),
          );
        }
      }
    }
    return Wallet.db.insertRow(
      session,
      Wallet(
        userId: userId,
        name: trimmed,
        type: type,
        balanceMinor: balanceMinor,
        isDefault: isDefault,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<Wallet> updateWallet(
    Session session, {
    required int walletId,
    String? name,
    WalletType? type,
    int? balanceMinor,
    bool? isDefault,
  }) async {
    final userId = requireUserId(session);
    final wallet = await Wallet.db.findFirstRow(
      session,
      where: (t) => t.id.equals(walletId) & t.userId.equals(userId),
    );
    if (wallet == null) {
      throw ArgumentError.value(walletId, 'walletId', 'Wallet not found');
    }
    if (balanceMinor != null && balanceMinor < 0) {
      throw ArgumentError.value(
        balanceMinor,
        'balanceMinor',
        'Must not be negative',
      );
    }
    if (isDefault == true) {
      final wallets = await walletsFor(session, userId);
      for (final other in wallets) {
        if (other.id != walletId && other.isDefault) {
          await Wallet.db.updateRow(session, other.copyWith(isDefault: false));
        }
      }
    }
    final updated = wallet.copyWith(
      name: (name?.trim().isEmpty ?? true) ? wallet.name : name!.trim(),
      type: type ?? wallet.type,
      balanceMinor: balanceMinor ?? wallet.balanceMinor,
      isDefault: isDefault ?? wallet.isDefault,
    );
    return Wallet.db.updateRow(session, updated);
  }

  Future<void> deleteWallet(Session session, int walletId) async {
    final userId = requireUserId(session);
    final wallet = await Wallet.db.findFirstRow(
      session,
      where: (t) => t.id.equals(walletId) & t.userId.equals(userId),
    );
    if (wallet == null) return;
    final linked = await SpendTransaction.db.count(
      session,
      where: (t) => t.userId.equals(userId) & t.walletId.equals(walletId),
    );
    if (linked > 0) {
      throw ArgumentError.value(
        walletId,
        'walletId',
        'Move or remove linked transactions first',
      );
    }
    final wallets = await walletsFor(session, userId);
    if (wallets.length == 1) {
      throw ArgumentError.value(
        walletId,
        'walletId',
        'At least one wallet is required',
      );
    }
    await Wallet.db.deleteRow(session, wallet);
  }
}
