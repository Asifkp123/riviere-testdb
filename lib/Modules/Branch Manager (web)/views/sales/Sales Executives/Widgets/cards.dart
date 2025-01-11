import 'package:flutter/material.dart';
import 'package:flutter/material.dart';

Widget buildColumn(
    String text,
    String imagePath,
    double width,
    BuildContext context,
    VoidCallback onTap,
    ) {
  return InkWell(
    onTap: onTap,
    child: Container(width:
      width,
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Color(0xFF008ED0),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(imagePath, scale: 5),
          SizedBox(width: 10),
          Flexible(
            child: Text(
              text,
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
              overflow: TextOverflow.ellipsis, // Handle overflow by truncating text
              maxLines: 1, // Restrict to a single line
            ),
          ),
        ],
      ),
    ),
  );
}


