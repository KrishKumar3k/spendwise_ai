// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../app/format.dart';
import '../app/theme.dart';

/// MagicUI-inspired animated number ticker for currency and integer metrics.
class MagicNumberTicker extends StatelessWidget {
  const MagicNumberTicker({
    super.key,
    required this.amountMinor,
    required this.currencyCode,
    this.style,
    this.showSign = false,
    this.duration = const Duration(milliseconds: 650),
  });

  final int amountMinor;
  final String currencyCode;
  final TextStyle? style;
  final bool showSign;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: amountMinor.toDouble()),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (context, value, _) {
        final effectiveStyle = (style ?? Theme.of(context).textTheme.titleLarge)
            ?.copyWith(fontFeatures: const [FontFeature.tabularFigures()]);
        return Text(
          formatMoney(value.round(), currencyCode, showSign: showSign),
          style: effectiveStyle,
        );
      },
    );
  }
}

/// MagicUI-inspired staggered fade + slide entrance.
class MagicBlurFade extends StatefulWidget {
  const MagicBlurFade({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 360),
    this.offsetY = 14,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final double offsetY;

  @override
  State<MagicBlurFade> createState() => _MagicBlurFadeState();
}

class _MagicBlurFadeState extends State<MagicBlurFade> {
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    if (widget.delay == Duration.zero) {
      _visible = true;
    } else {
      Future.delayed(widget.delay, () {
        if (mounted) setState(() => _visible = true);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: _visible ? 1 : 0,
      duration: widget.duration,
      curve: Curves.easeOutCubic,
      child: AnimatedSlide(
        offset: _visible ? Offset.zero : Offset(0, widget.offsetY / 100),
        duration: widget.duration,
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    );
  }
}

/// MagicUI-inspired dot-matrix background painter for hero surfaces.
class MagicDotPattern extends StatelessWidget {
  const MagicDotPattern({
    super.key,
    required this.child,
    this.dotColor = const Color(0x18FFFFFF),
    this.spacing = 18,
    this.radius = 1.2,
  });

  final Widget child;
  final Color dotColor;
  final double spacing;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DotPatternPainter(
        color: dotColor,
        spacing: spacing,
        radius: radius,
      ),
      child: child,
    );
  }
}

class _DotPatternPainter extends CustomPainter {
  _DotPatternPainter({
    required this.color,
    required this.spacing,
    required this.radius,
  });

  final Color color;
  final double spacing;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    for (double x = spacing / 2; x < size.width; x += spacing) {
      for (double y = spacing / 2; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), radius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DotPatternPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.spacing != spacing ||
      oldDelegate.radius != radius;
}

/// MagicUI-inspired subtle animated shine border card for hero/AI surfaces.
class MagicShineCard extends StatefulWidget {
  const MagicShineCard({
    super.key,
    required this.child,
    this.backgroundColor = AppColors.ink,
    this.shineColors = const [
      AppColors.acid,
      AppColors.mint,
      AppColors.lilac,
      AppColors.acid,
    ],
    this.radius = 24,
    this.padding = const EdgeInsets.all(22),
  });

  final Widget child;
  final Color backgroundColor;
  final List<Color> shineColors;
  final double radius;
  final EdgeInsetsGeometry padding;

  @override
  State<MagicShineCard> createState() => _MagicShineCardState();
}

class _MagicShineCardState extends State<MagicShineCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          padding: const EdgeInsets.all(1.5),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.radius),
            gradient: SweepGradient(
              transform: GradientRotation(_controller.value * 6.283185),
              colors: widget.shineColors,
            ),
          ),
          child: child,
        );
      },
      child: Container(
        padding: widget.padding,
        decoration: BoxDecoration(
          color: widget.backgroundColor,
          borderRadius: BorderRadius.circular(widget.radius - 1.5),
        ),
        child: widget.child,
      ),
    );
  }
}

/// MagicUI-inspired shimmer CTA button for primary AI or quick actions.
class MagicShimmerButton extends StatefulWidget {
  const MagicShimmerButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.backgroundColor = AppColors.acid,
    this.foregroundColor = AppColors.ink,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color foregroundColor;

  @override
  State<MagicShimmerButton> createState() => _MagicShimmerButtonState();
}

class _MagicShimmerButtonState extends State<MagicShimmerButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: widget.backgroundColor,
      borderRadius: BorderRadius.circular(14),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: widget.onPressed,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  final pos = (_controller.value * 2.4) - 0.7;
                  return DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment(pos - 0.4, -0.5),
                        end: Alignment(pos + 0.4, 0.5),
                        colors: [
                          Colors.transparent,
                          Colors.white.withValues(alpha: 0.28),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(widget.icon, size: 18, color: widget.foregroundColor),
                  const SizedBox(width: 8),
                  Text(
                    widget.label,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: widget.foregroundColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// MagicUI-inspired responsive Bento Grid for dashboard and analytics cards.
class MagicBentoGrid extends StatelessWidget {
  const MagicBentoGrid({
    super.key,
    required this.children,
    this.spacing = 14,
  });

  final List<Widget> children;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final cols = width >= 920
            ? 4
            : width >= 560
            ? 2
            : 1;
        final tileWidth = (width - spacing * (cols - 1)) / cols;
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final child in children)
              SizedBox(width: tileWidth, child: child),
          ],
        );
      },
    );
  }
}
