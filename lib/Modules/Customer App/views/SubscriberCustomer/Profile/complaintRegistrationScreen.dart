import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Controller/CustomerApp Controller.dart';
import '../../../widget/containerWidget.dart';


class ComplaintRegistrationScreen extends StatelessWidget {
  const ComplaintRegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return SafeArea(
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          backgroundColor: whiteFFFF,
          appBar: AppBar(
            title: Text_Widget(
              text: "Complaint Registration",
              fontSize: 18,
              fontweight: FontWeight.w500,
              color: black1111,
            ),
            centerTitle: true,
            backgroundColor: Color(0xFFF9F9F9),
            leading: const Icon(Icons.arrow_back_ios, color: black1111, size: 18),
            elevation: 0,
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  sizedBoxHT20,
                  Center(
                    child: Image.asset(
                      "assets/gif/complaintReg.gif",
                      scale: 7,
                    ),
                  ),
                  sizedBoxHT10,
                  Container(
                    height: height/16,
                    width: width/2.2,
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: whiteFFFF),
                      boxShadow: [
                        BoxShadow(
                          color: whiteEBEB,
                          blurRadius: 6,
                          spreadRadius: -0.25,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text_Widget(
                        text: "Previous Complaints",
                        fontSize: 12,
                        fontweight: FontWeight.w600,
                        color: blue3F9D,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  sizedBoxHT5,
                  Container(
                    height: height/15,
                    width: width,
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: whiteFFFF),
                      boxShadow: [
                        BoxShadow(
                          color: whiteEBEB,
                          blurRadius: 6,
                          spreadRadius: -0.25,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text_Widget(
                        text: "Click on Previous History to view previously \nregistered complaints.",
                        fontSize: 12,
                        fontweight: FontWeight.w400,
                        color: black1111,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  sizedBoxHT10,
                  Container(
                    height: height/7,
                    width: 120,
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: whiteFFFF),
                      boxShadow: [
                        BoxShadow(
                          color: whiteEBEB,
                          blurRadius: 6,
                          spreadRadius: -0.25,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/images/add_photo_alternate.png",
                          scale: 4,
                        ),
                        Text_Widget(
                          text: "Upload Photo",
                          fontSize: 14,
                          fontweight: FontWeight.w400,
                          color: black1111,
                        )
                      ],
                    ),
                  ),
                  sizedBoxHT20,
                  RadioButton(),
                  sizedBoxHT20,

                  CustomTextFormField_Widget(
                    title: 'Brief the Complaint',
                    keyboardType: TextInputType.name,
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: BottomAppBar(
            color: whiteFFFF,
            elevation: 8,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Cancel Button
                  Expanded(
                    child: RoundedWhiteButton(
                      width: MediaQuery.of(context).size.width / 2.4,
                      text: "Cancel",
                    ),
                  ),
                  SizedBox(width: 10), // Add space between buttons
                  // Submit Button
                  Expanded(
                    child: RoundedBlueButton(
                      width: MediaQuery.of(context).size.width / 2.1,
                      text: "Submit",
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
class CustomTextFormField_Widget extends StatelessWidget {
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final String? title;
  final String? hintText;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;

  const CustomTextFormField_Widget({
    super.key,
    this.controller,
    this.keyboardType,
    this.title,
    this.inputFormatters,
    this.onChanged,
    this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 10, bottom: 5),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: whiteF5F5,
            blurRadius: 6,
            spreadRadius: -0.25,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType ?? TextInputType.name,
        maxLines: null, // Allows the field to grow dynamically.
        minLines: 1, // Sets the initial number of lines.
        decoration: InputDecoration(
          label: Text_Widget(
            text: title!,
            fontSize: font18,
            color: Color(0xff545454),
          ),
          hintText: hintText,
          hintStyle: TextStyle(
            fontSize: font12,
            fontWeight: wt400,
            color: grey9B9B,
          ),
          labelStyle: GoogleFonts.poppins(
            textStyle: TextStyle(
              fontSize: font16,
              color: black0000,
            ),
          ),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          border: const OutlineInputBorder(
            borderSide: BorderSide.none,
          ),
        ),
        inputFormatters: inputFormatters,
        onChanged: onChanged,
      ),
    );
  }
}
// class CustomTextFormField_Widget extends StatelessWidget {
//   final TextEditingController? controller;
//   final TextInputType? keyboardType;
//   final String? title;
//   final String? hintText;
//   final List<TextInputFormatter>? inputFormatters;
//   final ValueChanged<String>? onChanged;
//
//   const CustomTextFormField_Widget({
//     super.key,
//     this.controller,
//     this.keyboardType,
//     this.title,
//     this.inputFormatters,
//     this.onChanged,
//     this.hintText,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10), // Reduced padding
//       decoration: BoxDecoration(
//         color: whiteFFFF,
//         borderRadius: BorderRadius.circular(10), // Reduced border radius
//         boxShadow: [
//           BoxShadow(
//             color: whiteF5F5,
//             blurRadius: 4, // Reduced shadow blur
//             spreadRadius: -0.5, // Reduced shadow spread
//             offset: const Offset(0, 2), // Reduced offset
//           ),
//         ],
//       ),
//       child: TextFormField(
//         controller: controller,
//         keyboardType: keyboardType ?? TextInputType.name,
//         maxLines: null, // Allows the field to grow dynamically
//         minLines: 1, // Sets the initial number of lines
//         decoration: InputDecoration(
//           label: title != null
//               ? Text_Widget(
//             text: title!,
//             fontSize: font16, // Reduced font size for the label
//             color: const Color(0xff545454),
//           )
//               : null,
//           hintText: hintText,
//           hintStyle: TextStyle(
//             fontSize: font12,
//             fontWeight: wt400,
//             color: grey9B9B,
//           ),
//           labelStyle: GoogleFonts.poppins(
//             textStyle: TextStyle(
//               fontSize: font14, // Reduced font size for floating label
//               color: black0000,
//             ),
//           ),
//           floatingLabelBehavior: FloatingLabelBehavior.always,
//           border: const OutlineInputBorder(
//             borderSide: BorderSide.none,
//           ),
//         ),
//         inputFormatters: inputFormatters,
//         onChanged: onChanged,
//       ),
//     );
//   }
// }

// class CustomTextFormField_Widget extends StatelessWidget {
//   final TextEditingController? controller;
//   final TextInputType? keyboardType;
//   final String? title;
//   final String? hintText;
//   final List<TextInputFormatter>? inputFormatters;
//   final ValueChanged<String>? onChanged;
//
//   const CustomTextFormField_Widget({
//     super.key,
//     this.controller,
//     this.keyboardType,
//     this.title,
//     this.inputFormatters,
//     this.onChanged,
//     this.hintText,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.only(top: 10, bottom: 5),
//       decoration: BoxDecoration(
//         color: whiteFFFF,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: whiteF5F5,
//             blurRadius: 6,
//             spreadRadius: -0.25,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: TextFormField(
//         controller: controller,
//         keyboardType: keyboardType ?? TextInputType.name,
//         maxLines: null, // Allows the field to grow dynamically.
//         minLines: 1, // Sets the initial number of lines.
//         decoration: InputDecoration(
//           label: Text_Widget(
//             text: title!,
//             fontSize: font18,
//             color: Color(0xff545454),
//           ),
//           hintText: hintText,
//           hintStyle: TextStyle(
//             fontSize: font12,
//             fontWeight: wt400,
//             color: grey9B9B,
//           ),
//           labelStyle: GoogleFonts.poppins(
//             textStyle: TextStyle(
//               fontSize: font16,
//               color: black0000,
//             ),
//           ),
//           floatingLabelBehavior: FloatingLabelBehavior.always,
//           border: const OutlineInputBorder(
//             borderSide: BorderSide.none,
//           ),
//         ),
//         inputFormatters: inputFormatters,
//         onChanged: onChanged,
//       ),
//     );
//   }
// }
class RadioButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround, // Ensures proper spacing
      children: [
        // First container with radio button
        Consumer<CustomerController>(
          builder: (context, radioButtonState, child) {
            return _buildRadioContainer(
              label: 'Quality',
              value: 0,
              groupValue: radioButtonState.selectedOption,
              onChanged: (value) {
                if (value != null) {
                  radioButtonState.updateSelectedOption(value);
                }
              },
            );
          },
        ),
        // Second container with radio button
        Consumer<CustomerController>(
          builder: (context, radioButtonState, child) {
            return _buildRadioContainer(
              label: 'Service',
              value: 1,
              groupValue: radioButtonState.selectedOption,
              onChanged: (value) {
                if (value != null) {
                  radioButtonState.updateSelectedOption(value);
                }
              },
            );
          },
        ),
        // Third container with radio button
        Consumer<CustomerController>(
          builder: (context, radioButtonState, child) {
            return _buildRadioContainer(
              label: 'Leaking',
              value: 2,
              groupValue: radioButtonState.selectedOption,
              onChanged: (value) {
                if (value != null) {
                  radioButtonState.updateSelectedOption(value);
                }
              },
            );
          },
        ),
      ],
    );
  }

  Widget _buildRadioContainer({
    required String label,
    required int value,
    required int groupValue,
    required ValueChanged<int?> onChanged,
  }) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Color(0xFFE8E8E8), // Shadow color
            blurRadius: 6,
            spreadRadius: -0.25,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Text_Widget(
              text: label,
              fontSize: 14,
              fontweight: FontWeight.w400,
              color: Colors.black,
            ),
          ),
          Radio<int>(
            value: value,
            groupValue: groupValue,
            onChanged: onChanged,
            fillColor: MaterialStateProperty.resolveWith<Color>(
                    (states) => blue3F9D),
          ),
        ],
      ),
    );
  }
}

