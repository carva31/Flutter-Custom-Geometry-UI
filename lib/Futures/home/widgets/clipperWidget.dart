import 'dart:ui';

import 'package:flutter/material.dart';

class ClipperWidget extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final double radiusValue = 50;
    final path = Path();

    // Inicio del dibujo desde el borde superior izquierdo con radio
    path.moveTo(radiusValue, 0);

    // Línea superior y curva escalonada hacia el centro-derecha
    path.lineTo(size.width - (radiusValue * 3), 0);
    path.arcToPoint(
      Offset(size.width - (radiusValue * 2), radiusValue),
      radius: const Radius.circular(50),
      clockwise: true,
    );

    path.arcToPoint(
      Offset(size.width - (radiusValue), radiusValue * 2),
      radius: const Radius.circular(50),
      clockwise: false,
    );

    // Curva que define la esquina superior derecha distintiva
    path.arcToPoint(
      Offset(size.width, radiusValue * 3),
      radius: const Radius.circular(50),
      clockwise: true,
    );
    path.lineTo(size.width, radiusValue * 3);

    // Bajada lateral derecha
    path.lineTo(size.width, size.height - radiusValue);

    // Curva inferior derecha
    path.arcToPoint(
      Offset(size.width - radiusValue, size.height),
      radius: const Radius.circular(50),
      clockwise: true,
    );

    // Línea inferior hacia el centro para crear la muesca
    path.lineTo(size.width / 2 + radiusValue, size.height);

    // Muesca central característica del diseño
    path.arcToPoint(
      Offset(size.width / 2, size.height - radiusValue),
      radius: const Radius.circular(50),
      clockwise: true,
    );

    path.arcToPoint(
      Offset(size.width / 2 - radiusValue, size.height - radiusValue * 2),
      radius: const Radius.circular(50),
      clockwise: false,
    );

    // Línea hacia la izquierda
    path.lineTo(radiusValue, size.height - radiusValue * 2);

    // Curva inferior izquierda
    path.arcToPoint(
      Offset(0, size.height - radiusValue * 3),
      radius: const Radius.circular(50),
      clockwise: true,
    );

    // Subida lateral izquierda y cierre
    path.lineTo(0, radiusValue);

    path.arcToPoint(
      Offset(radiusValue, 0),
      radius: const Radius.circular(50),
      clockwise: true,
    );

    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return true;
  }
}
