import 'package:flutter/material.dart';

class NinetiesCaliBackground extends StatelessWidget {
  final Widget child;

  const NinetiesCaliBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          'assets/backgrounds/90s_cali_bg.png',
          fit: BoxFit.cover,
          alignment: Alignment.center,
          errorBuilder: (_, _, _) {
            return const _PaintedFallbackBackground();
          },
        ),
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white.withValues(alpha: 0.06),
                  Colors.transparent,
                  const Color(0xFF120C24).withValues(alpha: 0.18),
                ],
                stops: const [0.0, 0.54, 1.0],
              ),
            ),
          ),
        ),
        CustomPaint(painter: _NinetiesCaliGridPainter()),
        child,
      ],
    );
  }
}

class _PaintedFallbackBackground extends StatelessWidget {
  const _PaintedFallbackBackground();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFFFB34E),
            Color(0xFFFF4E97),
            Color(0xFF201331),
          ],
          stops: [0.0, 0.50, 1.0],
        ),
      ),
      child: CustomPaint(painter: _NinetiesCaliFallbackPainter()),
    );
  }
}

class _NinetiesCaliGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final horizon = size.height * 0.74;
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.13)
      ..strokeWidth = 1;

    for (double y = horizon; y < size.height; y += 24) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }

    final center = size.width / 2;
    for (double x = -size.width; x <= size.width * 2; x += 48) {
      canvas.drawLine(Offset(center, horizon), Offset(x, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _NinetiesCaliFallbackPainter extends CustomPainter {
  const _NinetiesCaliFallbackPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final horizon = size.height * 0.67;
    _drawStripedSun(canvas, size, horizon);
    _drawClouds(canvas, size);
    _drawSkyline(canvas, size, horizon);
    _drawPalms(canvas, size, horizon);
  }

  void _drawStripedSun(Canvas canvas, Size size, double horizon) {
    final center = Offset(size.width * 0.52, horizon - size.height * 0.19);
    final radius = size.width * 0.18;
    final sunPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFFFF5C7), Color(0xFFFFC36B)],
      ).createShader(Rect.fromCircle(center: center, radius: radius));

    canvas.save();
    canvas.clipPath(Path()..addOval(Rect.fromCircle(center: center, radius: radius)));
    canvas.drawCircle(center, radius, sunPaint);

    final stripePaint = Paint()
      ..color = const Color(0xFFFF4E97).withValues(alpha: 0.52)
      ..style = PaintingStyle.fill;
    for (double y = center.dy + radius * 0.10; y < center.dy + radius; y += 24) {
      canvas.drawRect(Rect.fromLTWH(center.dx - radius, y, radius * 2, 10), stripePaint);
    }
    canvas.restore();
  }

  void _drawClouds(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withValues(alpha: 0.24);
    void cloud(double x, double y, double scale) {
      canvas.drawOval(Rect.fromLTWH(x, y + 12 * scale, 120 * scale, 16 * scale), paint);
      canvas.drawCircle(Offset(x + 30 * scale, y + 14 * scale), 24 * scale, paint);
      canvas.drawCircle(Offset(x + 62 * scale, y + 5 * scale), 32 * scale, paint);
      canvas.drawCircle(Offset(x + 96 * scale, y + 17 * scale), 20 * scale, paint);
    }

    cloud(size.width * 0.04, size.height * 0.16, 0.75);
    cloud(size.width * 0.72, size.height * 0.10, 0.70);
    cloud(size.width * 0.20, size.height * 0.31, 0.52);
  }

  void _drawSkyline(Canvas canvas, Size size, double horizon) {
    final far = Paint()..color = const Color(0xFF6A285F).withValues(alpha: 0.44);
    final near = Paint()..color = const Color(0xFF16142C).withValues(alpha: 0.92);
    _buildings(canvas, size, horizon - 38, far, 0.65);
    _buildings(canvas, size, horizon + 8, near, 1.0);
    _windows(canvas, size, horizon + 8);
  }

  void _buildings(Canvas canvas, Size size, double base, Paint paint, double scale) {
    final widths = [0.07, 0.10, 0.06, 0.12, 0.08, 0.10, 0.07, 0.11, 0.08, 0.09, 0.07, 0.12];
    double x = -size.width * 0.03;
    for (int i = 0; i < widths.length; i++) {
      final w = widths[i] * size.width;
      final h = (54 + (i * 23) % 92) * scale;
      canvas.drawRect(Rect.fromLTWH(x, base - h, w, h + size.height), paint);
      x += w * 0.82;
    }
  }

  void _windows(Canvas canvas, Size size, double base) {
    final paint = Paint()..color = const Color(0xFFFF4E97).withValues(alpha: 0.66);
    for (double x = 20; x < size.width; x += 78) {
      for (double y = base - 95; y < base - 14; y += 20) {
        canvas.drawRect(Rect.fromLTWH(x, y, 7, 8), paint);
        canvas.drawRect(Rect.fromLTWH(x + 16, y, 7, 8), paint);
      }
    }
  }

  void _drawPalms(Canvas canvas, Size size, double horizon) {
    final paint = Paint()
      ..color = const Color(0xFF0C112A)
      ..strokeCap = StrokeCap.round;
    _palm(canvas, Offset(size.width * 0.12, horizon + 28), 130, paint);
    _palm(canvas, Offset(size.width * 0.88, horizon + 22), 118, paint);
  }

  void _palm(Canvas canvas, Offset root, double height, Paint paint) {
    final top = Offset(root.dx, root.dy - height);
    paint.strokeWidth = 8;
    final trunk = Path()
      ..moveTo(root.dx, root.dy)
      ..cubicTo(root.dx - 18, root.dy - height * 0.34, root.dx + 12, root.dy - height * 0.66, top.dx, top.dy);
    canvas.drawPath(trunk, paint);

    paint.strokeWidth = 8;
    for (final end in const [
      Offset(-66, -8),
      Offset(-45, -34),
      Offset(-18, -54),
      Offset(18, -54),
      Offset(45, -34),
      Offset(66, -8),
      Offset(0, -68),
    ]) {
      final leaf = Path()
        ..moveTo(top.dx, top.dy)
        ..quadraticBezierTo(top.dx + end.dx * 0.45, top.dy + end.dy * 0.10, top.dx + end.dx, top.dy + end.dy);
      canvas.drawPath(leaf, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
