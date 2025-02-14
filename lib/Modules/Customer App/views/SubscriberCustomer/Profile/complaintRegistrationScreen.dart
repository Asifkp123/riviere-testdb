import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer Controller/CustomerApp Controller.dart';
import '../../../widget/containerWidget.dart';
import '../PreviousComplaints/PreviousComplaintPage.dart';

class ComplaintRegistrationScreen extends StatelessWidget {
  const ComplaintRegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: whiteFFFF,

        body: SafeArea(
          child: Column(
            children: [
              AppBar(
                scrolledUnderElevation: 0,
                leading: IconButton(
                  onPressed: () {
                    back(context);
                  },
                  icon: Icon(
                    Icons.arrow_back_ios,
                    size: 18,
                  ),
                ),
                centerTitle: true,
                title: Text(
                  'Complaint Registration',
                  style: GoogleFonts.poppins(
                    color: Colors.black,
                    fontWeight: wt500,
                    fontSize: width / 22.83,
                  ),
                ),
                backgroundColor:Colors.grey.withOpacity(0.10),
              ),
              Expanded(
                child: SingleChildScrollView(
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
                        InkWell(
                          onTap: () {
                            callNext(PreviousComplaintPage(), context);
                          },
                          child: Container(
                            height: height / 16,
                            width: width / 2.2,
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
                        ),
                        sizedBoxHT10,
                        Container(
                          height: height / 15,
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
                              text:
                                  "Click on Previous History to view previously \nregistered complaints.",
                              fontSize: 12,
                              fontweight: FontWeight.w400,
                              color: black1111,
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                        sizedBoxHT16,
                        InkWell(
                          onTap: () {},
                          child: Container(
                            height: height / 7,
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
                        ),
                        sizedBoxHT35,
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
              ),
            ],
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
                    onPressed: () {
                      back(context);
                    },
                  ),
                ),
                SizedBox(width: 10), // Add space between buttons
                // Submit Button
                Expanded(
                  child: RoundedBlueButton(
                    width: MediaQuery.of(context).size.width / 2.1,
                    text: "Submit",
                    onPressed: () {
                      callNext(PreviousComplaintPage(), context);
                    },
                  ),
                ),
              ],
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
        border: Border.all(color: whiteF5F5),
        boxShadow: [
          BoxShadow(
            color: whiteF5F5,
            blurRadius: 6,
            spreadRadius: -0.25,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 8.0),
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
      ),
    );
  }
}

class RadioButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment:
          MainAxisAlignment.spaceAround, // Ensures proper spacing
      children: [
        // First container with radio button
        Consumer<CustomerProvider>(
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
        Consumer<CustomerProvider>(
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
        Consumer<CustomerProvider>(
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
            fillColor:
                MaterialStateProperty.resolveWith<Color>((states) => blue3F9D),
          ),
        ],
      ),
    );
  }
}
