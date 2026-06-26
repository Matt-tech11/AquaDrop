import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class UniWaveHeader extends StatelessWidget {
  const UniWaveHeader({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _WaveClipper(),
      child: Container(
        color: UniColors.primary,
        width: double.infinity,
        // padding: const EdgeInsets.all(16),
        child: Stack(
          children: [
            // Decorative transparent shapes
            Positioned(
              top: -30,
              left: -40,
              child: _circleDecoration(
                120,
                UniColors.textWhite.withOpacity(0.1),
              ),
            ),
            Positioned(
              top: 60,
              right: -50,
              child: _circleDecoration(
                180,
                UniColors.textWhite.withOpacity(0.1),
              ),
            ),
            Positioned(
              bottom: -40,
              left: 80,
              child: _circleDecoration(
                100,
                UniColors.textWhite.withOpacity(0.1),
              ),
            ),

            // Main content (child)
            Padding(padding: const EdgeInsets.all(16.0), child: child),
          ],
        ),
      ),
    );
  }
}

Widget _circleDecoration(double size, Color color) {
  return Container(
    width: size,
    height: size,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}

class _WaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height - 40);

    var firstControlPoint = Offset(size.width / 4, size.height);
    var firstEndPoint = Offset(size.width / 2, size.height - 40);
    path.quadraticBezierTo(
      firstControlPoint.dx,
      firstControlPoint.dy,
      firstEndPoint.dx,
      firstEndPoint.dy,
    );

    var secondControlPoint = Offset(3 * size.width / 4, size.height - 80);
    var secondEndPoint = Offset(size.width, size.height - 40);
    path.quadraticBezierTo(
      secondControlPoint.dx,
      secondControlPoint.dy,
      secondEndPoint.dx,
      secondEndPoint.dy,
    );

    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
