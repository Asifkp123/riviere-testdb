import 'package:flutter/cupertino.dart';

class RoomClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    double width = size.width;
    double height = size.height;
    double notchWidth = 25;
    double notchHeight = 18;

    Path path = Path();
    path.lineTo((width - notchWidth) / 2, 0);
    path.arcToPoint(
      Offset((width + notchWidth) / 2, 0),
      radius: Radius.circular(notchHeight),
      clockwise: false,
    );
    path.lineTo(width, 0);
    path.lineTo(width, height);
    path.lineTo(0, height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}


class BottomCenterCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();

    // Define the rectangular shape
    path.moveTo(0, 0);
    path.lineTo(0, size.height);

    // Define the bottom curve starting from left to center
    path.lineTo(size.width * 0.3, size.height);
    path.quadraticBezierTo(
      size.width * 0.5, size.height -4.5, // Control point for the curve
      size.width * 0.7, size.height,      // End point of the curve
    );

    // Draw the right side and complete the rectangle
    path.lineTo(size.width, size.height);
    path.lineTo(size.width, 0);
    path.close();

    return path;
  }


  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}