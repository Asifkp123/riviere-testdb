import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';


Widget buildCopyIcon({
  required String textToCopy,
  Color backgroundColor = const Color(0xFFF3F3FF), // replace with `blueF3FF`
  Color iconColor = const Color(0xFF3F9DFF),       // replace with `blue3F9D`
  double radius = 10,
  double iconSize = 12,
  VoidCallback? onCopied,
  BuildContext? context,
}) {
  return GestureDetector(
    onTap: () async {
      await Clipboard.setData(ClipboardData(text: textToCopy));
      if (context != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Copied to clipboard'),),
        );

        // Fluttertoast.showToast(
        //   msg: "Copied to clipboard",
        // );

      }
      if (onCopied != null) onCopied();
    },
    child: CircleAvatar(
      backgroundColor: backgroundColor,
      radius: radius,
      child: Icon(
        Icons.copy,
        color: iconColor,
        size: iconSize,
      ),
    ),
  );
}

