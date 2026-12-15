import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';
import '../services/finance_service.dart';

class NotificationEndpoint extends Endpoint {
  Future<List<AppNotification>> list(
    Session session, {
    int limit = 100,
  }) async {
    final userId = requireUserId(session);
    final notifications = await AppNotification.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      limit: limit.clamp(1, 300).toInt(),
    );
    notifications.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return notifications;
  }

  Future<int> unreadCount(Session session) async {
    final userId = requireUserId(session);
    return AppNotification.db.count(
      session,
      where: (t) => t.userId.equals(userId) & t.isRead.equals(false),
    );
  }

  Future<AppNotification> markRead(
    Session session,
    int notificationId,
  ) async {
    final userId = requireUserId(session);
    final notification = await AppNotification.db.findFirstRow(
      session,
      where: (t) => t.id.equals(notificationId) & t.userId.equals(userId),
    );
    if (notification == null) {
      throw ArgumentError.value(
        notificationId,
        'notificationId',
        'Notification not found',
      );
    }
    return AppNotification.db.updateRow(
      session,
      notification.copyWith(isRead: true),
    );
  }

  Future<void> markAllRead(Session session) async {
    final userId = requireUserId(session);
    final notifications = await AppNotification.db.find(
      session,
      where: (t) => t.userId.equals(userId) & t.isRead.equals(false),
    );
    for (final notification in notifications) {
      await AppNotification.db.updateRow(
        session,
        notification.copyWith(isRead: true),
      );
    }
  }

  Future<void> delete(Session session, int notificationId) async {
    final userId = requireUserId(session);
    final notification = await AppNotification.db.findFirstRow(
      session,
      where: (t) => t.id.equals(notificationId) & t.userId.equals(userId),
    );
    if (notification != null) {
      await AppNotification.db.deleteRow(session, notification);
    }
  }
}
