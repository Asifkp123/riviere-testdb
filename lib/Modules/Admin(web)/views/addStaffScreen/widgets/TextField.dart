import 'package:flutter/material.dart';
Widget buildTextFieldAddStaff(
    String label, String hint, TextEditingController controller, {bool readOnly = false}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
      ),
      SizedBox(height: 1),
      Container(
        margin: EdgeInsets.symmetric(horizontal: 4),
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: TextFormField(
          controller: controller,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.only(left: 0),
            hintText: hint,
            border: OutlineInputBorder(borderSide: BorderSide.none),
          ),
          readOnly: readOnly,  // Set the readOnly property
          onChanged: (text) {
            print('Input: $text');
          },
        ),
      ),
    ],
  );
}
