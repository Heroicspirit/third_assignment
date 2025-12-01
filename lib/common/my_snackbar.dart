import 'package:flutter/material.dart';

showMySnackBar({
  required BuildContext context,
  required String message,
  Color ? color,
}) {
  ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                  backgroundColor: color ?? Colors.green,
                  content: Text(message),
                  duration: const Duration(seconds: 1),
                  behavior: SnackBarBehavior.floating,
                  ),
                  );
}