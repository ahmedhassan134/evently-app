import 'package:flutter/material.dart';

import '../utiles/app_colors.dart';

class ElevatedButtonWidget extends StatelessWidget {
  ElevatedButtonWidget({
    required this.onPressed,
    required this.child,
    required this.backGroundColor,
    required this.foregroundColor,
  });

  final Function()? onPressed;
  final Widget child;
  final Color backGroundColor;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backGroundColor,
        foregroundColor: foregroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16),
        ),
        minimumSize: const Size.fromHeight(56),
      ),
      child: child,
    );
  }
}
