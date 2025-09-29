// ignore_for_file: prefer_typing_uninitialized_variables

import 'package:flutter/material.dart';

class CustomGestureDetector extends StatelessWidget {
  const CustomGestureDetector({super.key, required this.child});

  final child;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapUp: (details) {
        dismissKeyboard(context);
      },
      onTapCancel: () {
        dismissKeyboard(context);
      },
      onTapDown: (details) {
        dismissKeyboard(context);
      },
      onTap: () {
        dismissKeyboard(context);
      },
      onVerticalDragUpdate: (details) {
        dismissKeyboard(context);
      },
      onHorizontalDragUpdate: (details) {
        dismissKeyboard(context);
      },
      child: child,
    );
  }

  void dismissKeyboard(BuildContext context) {
    FocusScope.of(context).unfocus(); // Dismiss the keyboard
  }
}
