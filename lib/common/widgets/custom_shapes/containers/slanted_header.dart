import 'package:aqua_drop/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class UniSlantedHeader extends StatelessWidget {
  const UniSlantedHeader({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _SlantClipper(),
      child: Container(
        color: UniColors.primary,
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        child: child,
      ),
    );
  }
}

class _SlantClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 50);
    path.lineTo(size.width, size.height);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
