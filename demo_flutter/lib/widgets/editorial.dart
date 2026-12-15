import 'dart:math' as math;

import 'package:demo_client/demo_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../app/format.dart';
import '../app/theme.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({
    super.key,
    this.compact = false,
    this.light = false,
    this.iconOnly = false,
  });

  final bool compact;
  final bool light;
  final bool iconOnly;

  @override
  Widget build(BuildContext context) {
    final ink = light ? AppColors.paper : AppColors.ink;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: compact ? 32 : 40,
          height: compact ? 32 : 40,
          decoration: BoxDecoration(
            color: AppColors.acid,
            borderRadius: BorderRadius.circular(compact ? 9 : 12),
            border: Border.all(color: ink, width: 1.3),
          ),
          alignment: Alignment.center,
          child: CustomPaint(
            size: Size(compact ? 16 : 20, compact ? 16 : 20),
            painter: _SpendMarkPainter(ink),
          ),
        ),
        if (!iconOnly) ...[
          const SizedBox(width: 10),
          Text(
            'SpendWise',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: ink,
              letterSpacing: -0.7,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ],
    );
  }
}

class _SpendMarkPainter extends CustomPainter {
  _SpendMarkPainter(this.color);
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;
    final path = Path()
      ..moveTo(size.width * 0.1, size.height * 0.72)
      ..lineTo(size.width * 0.38, size.height * 0.44)
      ..lineTo(size.width * 0.58, size.height * 0.6)
      ..lineTo(size.width * 0.9, size.height * 0.2);
    canvas.drawPath(path, paint);
    canvas.drawCircle(
      Offset(size.width * 0.9, size.height * 0.2),
      2.4,
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(covariant _SpendMarkPainter oldDelegate) =>
      oldDelegate.color != color;
}

class EditorialHeader extends StatelessWidget {
  const EditorialHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  final String eyebrow;
  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                eyebrow.toUpperCase(),
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  letterSpacing: 1.6,
                  color: AppColors.inkSoft,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                title,
                style: Theme.of(context).textTheme.displaySmall,
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 8),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 620),
                  child: Text(
                    subtitle!,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
            ],
          ),
        ),
        if (trailing != null) ...[const SizedBox(width: 16), trailing!],
      ],
    );
  }
}

class SurfaceCard extends StatelessWidget {
  const SurfaceCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.color = AppColors.white,
    this.borderColor = AppColors.line,
    this.radius = 22,
    this.onTap,
    this.offsetShadow = true,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color color;
  final Color borderColor;
  final double radius;
  final VoidCallback? onTap;
  final bool offsetShadow;

  @override
  Widget build(BuildContext context) {
    final content = AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderColor, width: 1.2),
        boxShadow: offsetShadow
            ? const [
                BoxShadow(
                  color: Color(0x14191712),
                  offset: Offset(3, 4),
                  blurRadius: 0,
                ),
              ]
            : null,
      ),
      child: child,
    );
    if (onTap == null) return content;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(radius),
      child: content,
    );
  }
}

class SectionHeading extends StatelessWidget {
  const SectionHeading({
    super.key,
    required this.title,
    this.action,
    this.subtitle,
    this.padding = const EdgeInsets.only(bottom: 12),
  });

  final String title;
  final String? subtitle;
  final Widget? action;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleLarge),
                if (subtitle != null) ...[
                  const SizedBox(height: 3),
                  Text(
                    subtitle!,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ],
            ),
          ),
          ?action,
        ],
      ),
    );
  }
}

class MoneyText extends StatelessWidget {
  const MoneyText({
    super.key,
    required this.amountMinor,
    required this.currencyCode,
    this.style,
    this.showSign = false,
    this.color,
  });

  final int amountMinor;
  final String currencyCode;
  final TextStyle? style;
  final bool showSign;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Text(
      formatMoney(amountMinor, currencyCode, showSign: showSign),
      style: (style ?? Theme.of(context).textTheme.titleLarge)?.copyWith(
        color: color,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    );
  }
}

class MetricCard extends StatelessWidget {
  const MetricCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.detail,
    this.accent = AppColors.acid,
    this.valueColor = AppColors.ink,
    this.onTap,
  });

  final String label;
  final String value;
  final IconData icon;
  final String? detail;
  final Color accent;
  final Color valueColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      onTap: onTap,
      padding: const EdgeInsets.all(17),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: accent,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.ink, width: 1.1),
                ),
                child: Icon(icon, size: 18, color: AppColors.ink),
              ),
              const Spacer(),
              Icon(
                Icons.arrow_outward_rounded,
                size: 16,
                color: AppColors.inkSoft.withValues(alpha: 0.5),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.fade,
            softWrap: false,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: valueColor,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label.toUpperCase(),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              letterSpacing: 1.1,
            ),
          ),
          if (detail != null) ...[
            const SizedBox(height: 6),
            Text(
              detail!,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ],
      ),
    );
  }
}

class StatusPill extends StatelessWidget {
  const StatusPill({
    super.key,
    required this.label,
    this.color = AppColors.acid,
    this.icon,
  });

  final String label;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: AppColors.ink.withValues(alpha: 0.22)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: AppColors.ink),
            const SizedBox(width: 5),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppColors.ink,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class ThinProgress extends StatelessWidget {
  const ThinProgress({
    super.key,
    required this.value,
    this.color = AppColors.ink,
    this.background = AppColors.paperDeep,
    this.height = 8,
  });

  final double value;
  final Color color;
  final Color background;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(100),
      child: LinearProgressIndicator(
        value: value.clamp(0, 1),
        minHeight: height,
        backgroundColor: background,
        valueColor: AlwaysStoppedAnimation(color),
      ),
    );
  }
}

class CategoryGlyph extends StatelessWidget {
  const CategoryGlyph({
    super.key,
    required this.icon,
    required this.color,
    this.size = 42,
  });

  final String icon;
  final String color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final palette = categoryColor(color);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: palette.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(size * 0.3),
        border: Border.all(color: AppColors.ink.withValues(alpha: 0.08)),
      ),
      alignment: Alignment.center,
      child: Icon(
        categoryIcon(icon),
        size: size * 0.46,
        color: palette,
      ),
    );
  }
}

class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.action,
  });

  final IconData icon;
  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 28),
      child: Column(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: AppColors.acid.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: AppColors.ink),
          ),
          const SizedBox(height: 14),
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 6),
          Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          if (action != null) ...[const SizedBox(height: 16), action!],
        ],
      ),
    );
  }
}

class AppErrorCard extends StatelessWidget {
  const AppErrorCard({super.key, required this.error, this.onRetry});

  final Object error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      color: const Color(0xFFFFE9E3),
      borderColor: AppColors.coral,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.error_outline_rounded, color: AppColors.coral),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Something went sideways',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  '$error',
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          if (onRetry != null)
            IconButton(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              tooltip: 'Retry',
            ),
        ],
      ),
    );
  }
}

class AppLoadingCard extends StatelessWidget {
  const AppLoadingCard({super.key, this.height = 140});

  final double height;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      padding: EdgeInsets.zero,
      child: SizedBox(
        height: height,
        child: const Center(
          child: SizedBox(
            width: 26,
            height: 26,
            child: CircularProgressIndicator(
              strokeWidth: 2.4,
              color: AppColors.ink,
            ),
          ),
        ),
      ),
    );
  }
}

class DonutChart extends StatelessWidget {
  const DonutChart({
    super.key,
    required this.segments,
    required this.currencyCode,
    this.size = 176,
  });

  final List<CategorySpend> segments;
  final String currencyCode;
  final double size;

  @override
  Widget build(BuildContext context) {
    final total = segments.fold<int>(0, (sum, item) => sum + item.spentMinor);
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox.expand(
            child: CustomPaint(
              painter: _DonutPainter(segments),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'SPENT',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  letterSpacing: 1.3,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                compactMoney(total, currencyCode),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  _DonutPainter(this.segments);
  final List<CategorySpend> segments;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromCircle(
      center: size.center(Offset.zero),
      radius: size.width / 2 - 11,
    );
    final background = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 18
      ..color = AppColors.paperDeep;
    canvas.drawArc(rect, 0, math.pi * 2, false, background);

    final total = segments.fold<int>(0, (sum, item) => sum + item.spentMinor);
    if (total <= 0) return;

    var start = -math.pi / 2;
    for (final segment in segments) {
      if (segment.spentMinor <= 0) continue;
      final sweep = (segment.spentMinor / total) * math.pi * 2;
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 18
        ..strokeCap = StrokeCap.butt
        ..color = categoryColor(segment.colorHex);
      canvas.drawArc(
        rect,
        start + 0.018,
        math.max(0.01, sweep - 0.036),
        false,
        paint,
      );
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) => true;
}

class MiniBarChart extends StatelessWidget {
  const MiniBarChart({
    super.key,
    required this.values,
    this.height = 92,
    this.color = AppColors.blue,
  });

  final List<int> values;
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(painter: _BarPainter(values, color)),
    );
  }
}

class _BarPainter extends CustomPainter {
  _BarPainter(this.values, this.color);
  final List<int> values;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;
    final maxValue = values.reduce(math.max);
    final gap = size.width / values.length * 0.28;
    final barWidth = (size.width - gap * (values.length - 1)) / values.length;
    for (var i = 0; i < values.length; i++) {
      final ratio = maxValue == 0 ? 0.04 : values[i] / maxValue;
      final barHeight = math.max(4.0, size.height * ratio);
      final rect = RRect.fromRectAndRadius(
        Rect.fromLTWH(
          i * (barWidth + gap),
          size.height - barHeight,
          barWidth,
          barHeight,
        ),
        const Radius.circular(5),
      );
      canvas.drawRRect(
        rect,
        Paint()
          ..color = i == values.length - 1
              ? color
              : color.withValues(alpha: 0.24),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BarPainter oldDelegate) =>
      oldDelegate.values != values || oldDelegate.color != color;
}

Color categoryColor(String hex) {
  final normalized = hex.replaceAll('#', '');
  final value = int.tryParse(normalized, radix: 16);
  if (value == null) return AppColors.blue;
  return Color(normalized.length <= 6 ? 0xFF000000 | value : value);
}

IconData categoryIcon(String name) {
  const icons = <String, IconData>{
    'restaurant': Icons.restaurant_rounded,
    'fastfood': Icons.lunch_dining_rounded,
    'coffee': Icons.local_cafe_rounded,
    'groceries': Icons.shopping_basket_rounded,
    'shopping': Icons.shopping_bag_rounded,
    'book': Icons.menu_book_rounded,
    'school': Icons.school_rounded,
    'transport': Icons.directions_bus_rounded,
    'car': Icons.directions_car_rounded,
    'home': Icons.home_rounded,
    'health': Icons.favorite_rounded,
    'fitness': Icons.fitness_center_rounded,
    'entertainment': Icons.movie_rounded,
    'subscription': Icons.autorenew_rounded,
    'travel': Icons.flight_rounded,
    'gift': Icons.card_giftcard_rounded,
    'income': Icons.south_west_rounded,
    'savings': Icons.savings_rounded,
    'other': Icons.category_rounded,
  };
  return icons[name.toLowerCase()] ?? Icons.category_rounded;
}

IconData walletIcon(WalletType type) {
  switch (type) {
    case WalletType.cash:
      return Icons.payments_rounded;
    case WalletType.bank:
      return Icons.account_balance_rounded;
    case WalletType.upi:
      return Icons.qr_code_rounded;
    case WalletType.credit:
      return Icons.credit_card_rounded;
    case WalletType.other:
      return Icons.wallet_rounded;
  }
}

String walletLabel(WalletType type) {
  switch (type) {
    case WalletType.cash:
      return 'Cash';
    case WalletType.bank:
      return 'Bank';
    case WalletType.upi:
      return 'UPI';
    case WalletType.credit:
      return 'Credit';
    case WalletType.other:
      return 'Other';
  }
}
