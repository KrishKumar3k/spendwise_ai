import 'package:serverpod/serverpod.dart';

/// Lightweight in-memory sliding-window rate limiter per user/action to protect
/// expensive endpoints (AI, OCR, invite code guessing, and write bursts)
/// against traffic spikes and abuse.
class RateLimiter {
  RateLimiter._();

  static final Map<String, List<DateTime>> _buckets = {};
  static DateTime _lastCleanup = DateTime.now().toUtc();

  static void check(
    UuidValue userId,
    String action, {
    required int maxRequests,
    Duration window = const Duration(minutes: 1),
  }) {
    final now = DateTime.now().toUtc();
    final cutoff = now.subtract(window);

    if (now.difference(_lastCleanup) > const Duration(minutes: 5)) {
      _buckets.removeWhere((_, timestamps) {
        timestamps.removeWhere((t) => t.isBefore(cutoff));
        return timestamps.isEmpty;
      });
      _lastCleanup = now;
    }

    final key = '${userId.toString()}:$action';
    final timestamps = _buckets.putIfAbsent(key, () => <DateTime>[]);
    timestamps.removeWhere((t) => t.isBefore(cutoff));

    if (timestamps.length >= maxRequests) {
      throw ArgumentError(
        'Too many requests for $action. Please wait a moment and try again.',
      );
    }
    timestamps.add(now);
  }
}
