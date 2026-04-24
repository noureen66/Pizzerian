//Resources"
//(mainAxisSize)
//https://docs.flutter.dev/ui/layout
import 'package:flutter/material.dart';

Widget buildFooterButton(
  IconData icon,
  String label,
  VoidCallback onPressed,
  Color color,
) {
  return Column(
    //vertical
    mainAxisSize: MainAxisSize.min,
    children: [
      TextButton(
        onPressed: onPressed,
        // instead of TextButton.styleFrom()
        style:
        ButtonStyle(
          overlayColor: WidgetStateProperty.all(Colors.red),
        ),
        child: Column(
          children: [
            Icon(icon, color: color),
            SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(color: color, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    ],
  );
}
