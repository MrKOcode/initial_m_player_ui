import 'package:flutter/material.dart';

class DragonFrame extends StatelessWidget {
  final Widget child;

  const DragonFrame({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    const dragonBlue = Color(0xFF0D47A1);
    const dragonCyan = Color(0xFF00E5FF);

    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: 260,
          height: 260,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const SweepGradient(
              colors: [
                dragonBlue,
                dragonCyan,
                Colors.white,
                dragonCyan,
                dragonBlue,
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: dragonCyan.withOpacity(0.7),
                blurRadius: 30,
                spreadRadius: 4,
              ),
            ],
          ),
        ),

        Positioned(top: 12, child: _flameArc(width: 180, height: 70)),
        Positioned(left: 16, bottom: 24, child: _flameArc(width: 80, height: 60)),
        Positioned(right: 16, bottom: 18, child: _flameArc(width: 80, height: 60)),

        Container(
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [Color(0xFF13192B), Color(0xFF1E2B4E)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(
              color: dragonCyan.withOpacity(0.8),
              width: 3,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: child,
        ),

        Positioned(
          top: -4,
          child: CustomPaint(
            size: const Size(120, 60),
            painter: _DragonHeadPainter(),
          ),
        ),
      ],
    );
  }

  Widget _flameArc({required double width, required double height}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        gradient: const LinearGradient(
          colors: [Color(0x5500E5FF), Color(0x1100E5FF)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x6600E5FF),
            blurRadius: 25,
            spreadRadius: 2,
          ),
        ],
      ),
    );
  }
}

class _DragonHeadPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const dragonBlue = Color(0xFF0D47A1);
    const dragonCyan = Color(0xFF00E5FF);

    final paint = Paint()
      ..shader = const LinearGradient(
        colors: [dragonCyan, dragonBlue],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final path = Path();
    path.moveTo(size.width * 0.1, size.height);
    path.quadraticBezierTo(size.width * 0.05, size.height * 0.4, size.width * 0.3, size.height * 0.25);
    path.quadraticBezierTo(size.width * 0.45, 0, size.width * 0.6, size.height * 0.15);
    path.quadraticBezierTo(size.width * 0.9, size.height * 0.3, size.width * 0.95, size.height * 0.8);
    path.close();

    canvas.drawPath(path, paint);

    // Eye glow
    canvas.drawCircle(
      Offset(size.width * 0.55, size.height * 0.22),
      3,
      Paint()..color = Colors.white.withOpacity(0.9),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
