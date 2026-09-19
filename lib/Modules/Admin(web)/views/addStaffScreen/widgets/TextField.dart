import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
Widget buildTextFieldAddStaff(
    String label, String hint, TextEditingController controller,  {bool readOnly = false, bool isRequired = true,}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
 Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              if (isRequired)      TextSpan(
                text: '*',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.red,
                ),
              ),
            ],
          ),
        ),
      ),

      SizedBox(height: 1),
      Container(
        height: 59,
        width: 500,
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

Widget buildTextFieldAddStaffValidator(
    String label,
    String hint,
    TextEditingController controller,
    {bool readOnly = false, bool isInteger = false, bool allowAlphaNumeric = false}
    ) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              TextSpan(
                text: '*',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.red,
                ),
              ),
            ],
          ),
        ),
      ),
      SizedBox(height: 4),
      Container(
        margin: EdgeInsets.symmetric(horizontal: 4),
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: TextFormField(
          controller: controller,
          keyboardType: isInteger ? TextInputType.number : TextInputType.text, // Integer mode uses number keyboard
          decoration: InputDecoration(
            contentPadding: EdgeInsets.only(left: 0),
            hintText: hint,
            border: OutlineInputBorder(borderSide: BorderSide.none),
          ),
          readOnly: readOnly,
          autovalidateMode: AutovalidateMode.onUserInteraction, // Validate while typing
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Field is required';
            }

            if (isInteger) {
              // Integer mode - Only allow numbers
              if (!RegExp(r'^\d+$').hasMatch(value.trim())) {
                return 'Only numbers are allowed';
              }
            } else if (!allowAlphaNumeric) {
              // String mode - Show error if any number is typed
              if (RegExp(r'\d').hasMatch(value.trim())) {
                return 'Numbers are not allowed';
              }
            }
            return null;
          },
        ),
      ),
    ],
  );
}
Widget buildTextFieldAddStaffNoValidation(
    String label,
    String hint,
    TextEditingController controller, {
      bool readOnly = false,
      bool isInteger = false,
      bool isRequired = true, // add this
    }) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
              if (isRequired) // show * only if required
                TextSpan(
                  text: '*',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.red,
                  ),
                ),
            ],
          ),
        ),
      ),
      SizedBox(height: 4),
      Container(
        margin: EdgeInsets.symmetric(horizontal: 4),
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: TextFormField(
          controller: controller,
          readOnly: readOnly,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.only(left: 0),
            hintText: hint,
            border: OutlineInputBorder(
              borderSide: BorderSide.none,
            ),
          ),
          validator: (value) {
            if (isRequired &&
                (value == null || value.trim().isEmpty)) {
              return 'Field is required';
            }
            return null;
          },
        ),
      ),
    ],
  );
}
