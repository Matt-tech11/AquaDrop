import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class UniLayeredHeader extends StatelessWidget {
  const UniLayeredHeader({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipPath(
          clipper: _LayerClipper1(),
          child: Container(
            color: UniColors.primary.withOpacity(0.8),
            height: 220,
          ),
        ),
        ClipPath(
          clipper: _LayerClipper2(),
          child: Container(
            color: UniColors.primary,
            height: 200,
          ),
        ),
        Positioned.fill(child: child),
      ],
    );
  }
}

class _LayerClipper1 extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 60);
    path.lineTo(size.width, size.height - 100);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class _LayerClipper2 extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 40);
    path.lineTo(size.width, size.height - 80);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
