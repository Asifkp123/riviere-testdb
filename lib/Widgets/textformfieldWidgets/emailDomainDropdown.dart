import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../Constants/myColors.dart';

class EmailDomainDropdown extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode? focusNode;

  const EmailDomainDropdown({
    super.key,
    required this.controller,
    this.focusNode,
  });

  static const List<String> emailDomains = [
    '@gmail.com',
    '@outlook.com',
    '@icloud.com',
    '@yahoo.com',
    '@zoho.com',
    '@hotmail.com',
    '@live.com',
  ];

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      color: Colors.white,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(),
      icon: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        margin: const EdgeInsets.only(right: 6),
        decoration: BoxDecoration(
          color: greyF4F5,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Select",
              style: GoogleFonts.poppins(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: grey5454,
              ),
            ),
            const SizedBox(width: 2),
            const Icon(
              Icons.arrow_drop_down,
              size: 18,
              color: grey5454,
            ),
          ],
        ),
      ),
      tooltip: "Select Email Domain",
      onSelected: (String domain) {
        String currentText = controller.text.trim();
        String prefix = '';
        if (currentText.contains('@')) {
          int atIndex = currentText.indexOf('@');
          prefix = currentText.substring(0, atIndex);
        } else {
          prefix = currentText;
        }
        controller.text = '$prefix$domain';
        int cursorOffset = prefix.length;
        controller.selection = TextSelection.fromPosition(
          TextPosition(offset: cursorOffset),
        );

        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (focusNode != null) {
            focusNode!.requestFocus();
          }
          SystemChannels.textInput.invokeMethod('TextInput.show');
          controller.selection = TextSelection.fromPosition(
            TextPosition(offset: cursorOffset),
          );
        });
      },
      itemBuilder: (BuildContext context) {
        return emailDomains.map((String domain) {
          return PopupMenuItem<String>(
            value: domain,
            child: Text(
              domain,
              style: GoogleFonts.poppins(
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: Colors.black,
              ),
            ),
          );
        }).toList();
      },
    );
  }
}
