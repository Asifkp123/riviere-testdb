import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Constants/myColors.dart';

class AddButton_Widget extends StatelessWidget {

  final VoidCallback onPressed;

  const AddButton_Widget({super.key,

    required this.onPressed,

  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed:
      onPressed,

      style: ElevatedButton.styleFrom(
        backgroundColor: blue3F9D,
        shape: const CircleBorder(),
        fixedSize: const Size(65,65),
      ),
      child:
          const Icon(CupertinoIcons.plus,color: Colors.white,)
    );
  }
}
