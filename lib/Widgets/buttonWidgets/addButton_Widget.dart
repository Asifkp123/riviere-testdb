import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontWeights.dart';

import '../../Constants/myColors.dart';

class AddButton_Widget extends StatelessWidget {

  final VoidCallback onPressed;

  AddButton_Widget({super.key,

    required this.onPressed,

  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed:
      onPressed,

      style: ElevatedButton.styleFrom(
        backgroundColor: blue3F9D,
        shape: CircleBorder(),
        fixedSize: Size(70,70),
      ),
      child:
      Text("+",style: GoogleFonts.poppins(
        textStyle: TextStyle(
            color:whiteFFFF,
            fontWeight: wt600,
            fontSize: 12),)
      ),
    );
  }
}
