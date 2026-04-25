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
      padding: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color:whiteF7F7,
        borderRadius: BorderRadius.circular(8),),

      child:  Row(

        children: [
          sizedBoxWT8,
           const Image(image: AssetImage('assets/icons/editMcq_Icon.png'),width: 20,),
          sizedBoxWT5,
          ConstrainedBox(
            constraints:  const BoxConstraints(maxWidth: 75,minHeight: 40,maxHeight: 40),
            child: Center(
              child: TextFormField(
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    hintText: '1000',
                    hintStyle: GoogleFonts.poppins(
                        textStyle:  const TextStyle(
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
          ),
        ],
      ),
    );
  }
}
class EditMcqFormfield_WidgetNew extends StatelessWidget {
  final String initialValue;
  final TextEditingController controller;

  const EditMcqFormfield_WidgetNew({
    super.key,
    required this.initialValue,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    controller.text = initialValue;

    return Container(
      decoration: BoxDecoration(
        color: whiteF7F7,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          sizedBoxWT8,
          const Image(
            image: AssetImage('assets/icons/editMcq_Icon.png'),
            width: 20,
          ),
          sizedBoxWT5,
          ConstrainedBox(
            constraints:
            const BoxConstraints(maxWidth: 75, minHeight: 40, maxHeight: 50),
            child: Center(
              child: TextFormField(
                controller: controller,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: '1000',
                  hintStyle: GoogleFonts.poppins(
                    textStyle: const TextStyle(
                      color: greyB2B2,
                    ),
                  ),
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
                    return 'Enter MOQ';
                  }
                  return null;
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
