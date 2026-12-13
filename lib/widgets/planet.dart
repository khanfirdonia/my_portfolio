import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';

class Planet extends StatelessWidget {
  final double size;
  final Color color;
  final bool hasRing;

  const Planet({
    super.key,
    required this.size,
    required this.color,
    this.hasRing = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: hasRing ? size * 1.8 : size * 1.2,
      height: size * 1.2,
      child: CustomPaint(
        painter: _PlanetPainter(color: color, hasRing: hasRing),
      ),
    );
  }
}

class _PlanetPainter extends CustomPainter {
  final Color color;
  final bool hasRing;

  _PlanetPainter({required this.color, required this.hasRing});

  static const Color _deepBlue = Color(0xFF1B3A8A);
  static const double _tilt = -0.35; // inclinaison de l'anneau (radians)

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final r = size.height / 2.4; // rayon de la planète
    final planetRect = Rect.fromCircle(center: center, radius: r);

    final ringRect = Rect.fromCenter(
      center: Offset.zero,
      width: r * 3.3,
      height: r * 0.95,
    );
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = r * 0.13
      ..strokeCap = StrokeCap.round
      ..shader = LinearGradient(colors: [
        Color.lerp(color, Colors.white, 0.6)!,
        color,
        Color.lerp(color, Colors.white, 0.4)!,
      ]).createShader(ringRect);

    // 1. Halo lumineux sous la planète
    canvas.drawCircle(
      center.translate(0, r * 0.15),
      r * 0.95,
      Paint()
        ..color = color.withValues(alpha: 0.35)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.35),
    );

    // 2. Moitié ARRIÈRE de l'anneau
    if (hasRing) _drawRing(canvas, center, ringRect, ringPaint, math.pi);

    // 3. Corps de la planète
    canvas.drawCircle(
      center,
      r,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.35, -0.45),
          colors: [
            Colors.white,
            Color.lerp(color, Colors.white, 0.45)!,
            color,
            Color.lerp(color, _deepBlue, 0.45)!,
          ],
          stops: const [0.0, 0.22, 0.6, 1.0],
        ).createShader(planetRect),
    );

    // 4. Bandes à la surface
    canvas.save();
    canvas.clipPath(Path()..addOval(planetRect));
    canvas.translate(center.dx, center.dy);
    canvas.rotate(_tilt);
    final light = Paint()..color = Colors.white.withValues(alpha: 0.18);
    final dark = Paint()..color = _deepBlue.withValues(alpha: 0.10);
    canvas.drawOval(Rect.fromCenter(center: Offset(0, -r * 0.35), width: r * 2.6, height: r * 0.28), light);
    canvas.drawOval(Rect.fromCenter(center: Offset(0, r * 0.15), width: r * 2.6, height: r * 0.22), dark);
    canvas.drawOval(Rect.fromCenter(center: Offset(0, r * 0.55), width: r * 2.6, height: r * 0.30), light);
    canvas.restore();

    // 5. Reflet de lumière
    canvas.drawOval(
      Rect.fromCenter(
        center: center.translate(-r * 0.35, -r * 0.45),
        width: r * 0.6,
        height: r * 0.35,
      ),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.55)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * 0.12),
    );

    // 6. Moitié AVANT de l'anneau
    if (hasRing) _drawRing(canvas, center, ringRect, ringPaint, 0);
  }

  void _drawRing(Canvas canvas, Offset center, Rect rect, Paint paint, double start) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(_tilt);
    canvas.drawArc(rect, start, math.pi, false, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_PlanetPainter old) =>
      old.color != color || old.hasRing != hasRing;
}