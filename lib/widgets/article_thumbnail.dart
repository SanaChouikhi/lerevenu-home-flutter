import 'dart:math';
import 'package:flutter/material.dart';
import '../core/category_style.dart';

/// Editorial illustration placeholder for an article.
///
/// Deliberately not a network image: reproducing lerevenu.com's actual
/// photos would raise both a copyright question and an unnecessary network
/// dependency for a fake-data test. Instead this renders a dark,
/// chart-like generative visual (a nod to the site's own market-data
/// photography) colour-coded per rubrique — offline, instant, and
/// consistent across the app (see README).
class ArticleThumbnail extends StatelessWidget {
  final String category;
  final double? width;
  final double height;
  final BorderRadius borderRadius;

  const ArticleThumbnail({
    super.key,
    required this.category,
    this.width,
    this.height = 96,
    this.borderRadius = const BorderRadius.all(Radius.circular(12)),
  });

  @override
  Widget build(BuildContext context) {
    final style = CategoryStyle.of(category);
    return ClipRRect(
      borderRadius: borderRadius,
      child: Container(
        width: width,
        height: height,
        decoration: const BoxDecoration(color: Color(0xFF13100E)),
        child: Stack(
          fit: StackFit.expand,
          children: [
            CustomPaint(
              painter: _SparklinePainter(color: style.color, seed: category.hashCode),
            ),
            Positioned(
              right: 8,
              bottom: 8,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.35),
                  shape: BoxShape.circle,
                ),
                child: Icon(style.icon, color: Colors.white, size: height * 0.16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Draws a faint stock-chart-like line, echoing Le Revenu's own market
/// visuals without reproducing any real photo or data.
class _SparklinePainter extends CustomPainter {
  final Color color;
  final int seed;

  _SparklinePainter({required this.color, required this.seed});

  @override
  void paint(Canvas canvas, Size size) {
    final rng = Random(seed);
    final bgPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [color.withOpacity(0.28), Colors.black.withOpacity(0.05)],
      ).createShader(Offset.zero & size);
    canvas.drawRect(Offset.zero & size, bgPaint);

    final path = Path();
    final points = 7;
    double x = 0;
    double y = size.height * (0.4 + rng.nextDouble() * 0.3);
    path.moveTo(x, y);
    for (int i = 1; i <= points; i++) {
      x = size.width * i / points;
      y = size.height * (0.25 + rng.nextDouble() * 0.5);
      path.lineTo(x, y);
    }

    final linePaint = Paint()
      ..color = color.withOpacity(0.9)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(covariant _SparklinePainter oldDelegate) => false;
}
