import 'package:flutter/material.dart';

class SpaceBackground extends StatelessWidget {
  const SpaceBackground({super.key, this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF101A30), Color(0xFF070A13), Color(0xFF020308)],
            ),
          ),
        ),
        CustomPaint(painter: _StarsPainter()),
        if (child != null) child!,
      ],
    );
  }
}

class _StarsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withOpacity(.58);
    const points = <Offset>[
      Offset(.08, .12), Offset(.22, .19), Offset(.81, .10), Offset(.92, .22),
      Offset(.13, .42), Offset(.72, .36), Offset(.88, .53), Offset(.28, .68),
      Offset(.06, .82), Offset(.62, .78), Offset(.94, .89), Offset(.42, .91),
      Offset(.52, .14), Offset(.35, .31), Offset(.76, .94), Offset(.18, .91),
    ];
    for (var i = 0; i < points.length; i++) {
      canvas.drawCircle(Offset(points[i].dx * size.width, points[i].dy * size.height),
          i % 4 == 0 ? 1.5 : 0.8, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
