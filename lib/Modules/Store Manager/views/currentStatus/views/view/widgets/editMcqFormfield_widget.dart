import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../Constants/fontSize.dart';
import '../../../../../../../Constants/myColors.dart';

class EditMcqFormfield_Widget extends StatelessWidget {
  const EditMcqFormfield_Widget({super.key});

  @override
  Widget build(BuildContext context) {
    return   Container(
      margin: const EdgeInsets.all(2),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color:whiteF7F7,
        borderRadius: BorderRadius.circular(8),),

      child:  Row(

        children: [
          Image(image: AssetImage('assets/icons/editMcq_Icon.png'),width: 20,),
          sizedBoxWT5,
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 60,minHeight: 28,maxHeight: 35),
            child: TextFormField(
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: '1000',
                  hintStyle: GoogleFonts.poppins(textStyle: TextStyle(
                    color: greyB2B2,
                  )),
                  labelStyle: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: font14,
                      color: black0000,
                    ),
                  ),
                  floatingLabelBehavior: FloatingLabelBehavior.always,

                  border: const OutlineInputBorder(
                    borderSide: BorderSide.none,
                  ),
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(20),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your Route';
                  }
                  return null;
                }
            ),
          ),
        ],
      ),
    );
  }
}
