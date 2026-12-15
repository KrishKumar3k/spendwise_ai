import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../services/finance_service.dart';

class SubscriptionEndpoint extends Endpoint {
  Future<List<Subscription>> list(Session session) async {
    final userId = requireUserId(session);
    final subscriptions = await Subscription.db.find(
      session,
      where: (t) => t.userId.equals(userId),
    );
    subscriptions.sort(
      (a, b) => a.nextBillingDate.compareTo(b.nextBillingDate),
    );
    return subscriptions;
  }

  Future<Subscription> create(
    Session session, {
    required String name,
    required int amountMinor,
    required DateTime nextBillingDate,
    BillFrequency frequency = BillFrequency.monthly,
  }) async {
    final userId = requireUserId(session);
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError.value(name, 'name', 'Cannot be empty');
    }
    if (amountMinor <= 0) {
      throw ArgumentError.value(amountMinor, 'amountMinor', 'Must be positive');
    }
    return Subscription.db.insertRow(
      session,
      Subscription(
        userId: userId,
        name: trimmed,
        amountMinor: amountMinor,
        nextBillingDate: nextBillingDate.toUtc(),
        frequency: frequency,
        status: SubscriptionStatus.active,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<Subscription> setStatus(
    Session session, {
    required int subscriptionId,
    required SubscriptionStatus status,
  }) async {
    final userId = requireUserId(session);
    final subscription = await Subscription.db.findFirstRow(
      session,
      where: (t) => t.id.equals(subscriptionId) & t.userId.equals(userId),
    );
    if (subscription == null) {
      throw ArgumentError.value(
        subscriptionId,
        'subscriptionId',
        'Subscription not found',
      );
    }
    return Subscription.db.updateRow(
      session,
      subscription.copyWith(status: status),
    );
  }

  Future<void> delete(Session session, int subscriptionId) async {
    final userId = requireUserId(session);
    final subscription = await Subscription.db.findFirstRow(
      session,
      where: (t) => t.id.equals(subscriptionId) & t.userId.equals(userId),
    );
    if (subscription != null) {
      await Subscription.db.deleteRow(session, subscription);
    }
  }
}
