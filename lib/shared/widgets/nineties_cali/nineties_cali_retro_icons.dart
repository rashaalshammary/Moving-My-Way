import 'package:flutter/material.dart';

import '../../../core/visual_modes/nineties_cali_tokens.dart';

enum NinetiesCaliIconKind {
  flame,
  play,
  delete,
}

class NinetiesCaliRetroIcon extends StatelessWidget {
  final NinetiesCaliIconKind kind;
  final double size;
  final VoidCallback? onTap;
  final bool compact;

  const NinetiesCaliRetroIcon({
    super.key,
    required this.kind,
    required this.size,
    this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final content = CustomPaint(
      size: Size.square(size),
      painter: _NinetiesCaliRetroIconPainter(kind: kind, compact: compact),
    );

    if (onTap == null) return content;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: content,
    );
  }
}

class _NinetiesCaliRetroIconPainter extends CustomPainter {
  final NinetiesCaliIconKind kind;
  final bool compact;

  const _NinetiesCaliRetroIconPainter({
    required this.kind,
    required this.compact,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final unit = size.width / 48;
    final rect = Offset.zero & size;

    _drawPixelShadow(canvas, rect, unit);
    _drawBadge(canvas, rect, unit);

    switch (kind) {
      case NinetiesCaliIconKind.flame:
        _drawFlame(canvas, size, unit);
        break;
      case NinetiesCaliIconKind.play:
        _drawPlay(canvas, size, unit);
        break;
      case NinetiesCaliIconKind.delete:
        _drawDelete(canvas, size, unit);
        break;
    }

    _drawHighlights(canvas, rect, unit);
  }

  void _drawPixelShadow(Canvas canvas, Rect rect, double unit) {
    final shadow = Paint()
      ..color = NinetiesCaliTokens.line.withValues(alpha: 0.24)
      ..style = PaintingStyle.fill;

    final shadowRect = Rect.fromLTWH(
      rect.left + 4 * unit,
      rect.top + 5 * unit,
      rect.width - 4 * unit,
      rect.height - 4 * unit,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(shadowRect, Radius.circular(9 * unit)),
      shadow,
    );
  }

  void _drawBadge(Canvas canvas, Rect rect, double unit) {
    final badgeRect = Rect.fromLTWH(
      rect.left + 2 * unit,
      rect.top + 1 * unit,
      rect.width - 8 * unit,
      rect.height - 8 * unit,
    );

    final bg = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFFFF7FC),
          Color(0xFFFFB8D8),
          Color(0xFFC3F2E4),
          Color(0xFFB98CFF),
        ],
        stops: [0.0, 0.38, 0.72, 1.0],
      ).createShader(badgeRect);

    canvas.drawRRect(
      RRect.fromRectAndRadius(badgeRect, Radius.circular(compact ? 7 * unit : 10 * unit)),
      bg,
    );

    final border = Paint()
      ..color = NinetiesCaliTokens.line
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.1 * unit;
    canvas.drawRRect(
      RRect.fromRectAndRadius(badgeRect, Radius.circular(compact ? 7 * unit : 10 * unit)),
      border,
    );

    final inner = Paint()
      ..color = Colors.white.withValues(alpha: 0.46)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2 * unit;
    canvas.drawRRect(
      RRect.fromRectAndRadius(badgeRect.deflate(4 * unit), Radius.circular(compact ? 4 * unit : 7 * unit)),
      inner,
    );
  }

  void _drawHighlights(Canvas canvas, Rect rect, double unit) {
    final shine = Paint()
      ..color = Colors.white.withValues(alpha: 0.74)
      ..strokeWidth = 2 * unit
      ..strokeCap = StrokeCap.square;

    canvas.drawLine(
      Offset(rect.left + 11 * unit, rect.top + 9 * unit),
      Offset(rect.left + 22 * unit, rect.top + 9 * unit),
      shine,
    );
    canvas.drawLine(
      Offset(rect.left + 10 * unit, rect.top + 10 * unit),
      Offset(rect.left + 10 * unit, rect.top + 18 * unit),
      shine,
    );
  }

  void _drawFlame(Canvas canvas, Size size, double unit) {
    final outline = Paint()
      ..color = NinetiesCaliTokens.line
      ..style = PaintingStyle.fill;

    final outer = Path()
      ..moveTo(25 * unit, 8 * unit)
      ..cubicTo(20 * unit, 15 * unit, 31 * unit, 17 * unit, 23 * unit, 25 * unit)
      ..cubicTo(18 * unit, 21 * unit, 13 * unit, 27 * unit, 14 * unit, 34 * unit)
      ..cubicTo(15 * unit, 42 * unit, 22 * unit, 45 * unit, 27 * unit, 45 * unit)
      ..cubicTo(35 * unit, 45 * unit, 40 * unit, 39 * unit, 39 * unit, 32 * unit)
      ..cubicTo(38 * unit, 24 * unit, 30 * unit, 22 * unit, 31 * unit, 15 * unit)
      ..cubicTo(29 * unit, 17 * unit, 27 * unit, 17 * unit, 25 * unit, 8 * unit)
      ..close();
    canvas.drawPath(outer, outline);

    final fill = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFFFF1A8), Color(0xFFFF6AAE), Color(0xFF8A5CFF)],
      ).createShader(Rect.fromLTWH(10 * unit, 6 * unit, 32 * unit, 42 * unit));
    canvas.drawPath(outer.shift(Offset(-1.6 * unit, -1.8 * unit)), fill);

    final inner = Paint()..color = const Color(0xFFFFFCEB);
    final innerPath = Path()
      ..moveTo(27 * unit, 23 * unit)
      ..cubicTo(22 * unit, 29 * unit, 24 * unit, 34 * unit, 28 * unit, 38 * unit)
      ..cubicTo(32 * unit, 35 * unit, 33 * unit, 29 * unit, 27 * unit, 23 * unit)
      ..close();
    canvas.drawPath(innerPath, inner);
  }

  void _drawPlay(Canvas canvas, Size size, double unit) {
    final outline = Paint()
      ..color = NinetiesCaliTokens.line
      ..style = PaintingStyle.fill;

    final tri = Path()
      ..moveTo(18 * unit, 13 * unit)
      ..lineTo(38 * unit, 24 * unit)
      ..lineTo(18 * unit, 36 * unit)
      ..close();
    canvas.drawPath(tri, outline);

    final fill = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFFFFFFF), Color(0xFFFF3B8D), Color(0xFF7FF6E4)],
      ).createShader(Rect.fromLTWH(15 * unit, 12 * unit, 25 * unit, 25 * unit));
    canvas.drawPath(tri.shift(Offset(-1.6 * unit, -1.2 * unit)), fill);

    final pixels = Paint()..color = const Color(0xFFFFF7FC).withValues(alpha: 0.72);
    canvas.drawRect(Rect.fromLTWH(21 * unit, 18 * unit, 4 * unit, 4 * unit), pixels);
    canvas.drawRect(Rect.fromLTWH(26 * unit, 21 * unit, 4 * unit, 4 * unit), pixels);
  }

  void _drawDelete(Canvas canvas, Size size, double unit) {
    final outline = Paint()
      ..color = NinetiesCaliTokens.line
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0 * unit
      ..strokeCap = StrokeCap.square
      ..strokeJoin = StrokeJoin.miter;

    final body = Rect.fromLTWH(16 * unit, 18 * unit, 20 * unit, 22 * unit);
    canvas.drawRect(body, outline);
    canvas.drawLine(Offset(14 * unit, 16 * unit), Offset(38 * unit, 16 * unit), outline);
    canvas.drawLine(Offset(21 * unit, 12 * unit), Offset(31 * unit, 12 * unit), outline);
    canvas.drawLine(Offset(21 * unit, 12 * unit), Offset(21 * unit, 16 * unit), outline);
    canvas.drawLine(Offset(31 * unit, 12 * unit), Offset(31 * unit, 16 * unit), outline);

    final fill = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFFFF7FC), Color(0xFFFF3B8D), Color(0xFFB98CFF)],
      ).createShader(body);
    canvas.drawRect(body.deflate(3.2 * unit), fill);

    final line = Paint()
      ..color = NinetiesCaliTokens.line.withValues(alpha: 0.76)
      ..strokeWidth = 1.8 * unit;
    canvas.drawLine(Offset(22 * unit, 22 * unit), Offset(22 * unit, 36 * unit), line);
    canvas.drawLine(Offset(28 * unit, 22 * unit), Offset(28 * unit, 36 * unit), line);
  }

  @override
  bool shouldRepaint(covariant _NinetiesCaliRetroIconPainter oldDelegate) {
    return oldDelegate.kind != kind || oldDelegate.compact != compact;
  }
}
