import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Manager/views/Store%20Operators/store_operators.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/TextFormField_Widget.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../../Widgets/textWidget/dropDownButton_Widget.dart';


class AddStoreOperators extends StatelessWidget {
  String from;
   AddStoreOperators({super.key,required this.from});
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: from == 'Edit' ? 'Edit Store Operator' : 'Add Store Operator',
        height: height / 13,
        showBackButton: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      Center(
                        child: Column(
                          children: [
                            Container(
                              height: 100,
                              width: 100,
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: const Icon(
                                Icons.person,
                                color: greyEAED,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text_Widget(
                              text: 'Add Photo',
                              fontSize: font12,
                              color: grey5454,
                              fontweight: FontWeight.w400,
                            )
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Align(
                        alignment: const Alignment(-0.88, 0),
                        child: Text_Widget(
                          text: 'Employee ID',
                          fontSize: font12,
                          color: grey5454,
                          fontweight: FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: whiteFFFF,
                        ),
                        child: const DropDownButton_Widget(
                          items: ["1030", "1031", "1032", "1033"],
                        ),
                      ),
                      const SizedBox(height: 10),
                      TextFormField_Widget(
                        title: "Sales Executive Name ",
                        titleColor: grey5454,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter Sales Executive Name';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 10),
                      TextFormField_Widget(
                        titleColor: grey5454,
                        title: "Mobile Number",
                        keyboardType: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your Phone Number';
                          } else if (value.length != 10) {
                            return 'Company Phone Number must be 10 digits long';
                          }
                          return null;
                        },
                      ),
                      Consumer<MainProvider>(
                        builder: (context, value, child) {
                          return Row(
                            children: [
                              const SizedBox(width: 15),
                              Transform.scale(
                                scale: 0.9,
                                child: Radio(
                                  value: true,
                                  fillColor: WidgetStateProperty.resolveWith(
                                        (states) {
                                      if (states.contains(WidgetState.selected)) {
                                        return blue3F9D;
                                      }
                                      return grey9F9F;
                                    },
                                  ),
                                  groupValue: value.isSameAsMobile,
                                  onChanged: (bool? value1) {
                                    value.toggleSameAsMobile(value1!);
                                  },
                                ),
                              ),
                              Text(
                                'Same As a WhatsApp Number',
                                style: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                    color: black0000,
                                    fontWeight: wt500,
                                    fontSize: font10,
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      TextFormField_Widget(
                        titleColor: grey5454,
                        title: "WhatsApp Number",
                        keyboardType: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                        ],
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your WhatsApp Number';
                          } else if (value.length != 10) {
                            return 'Company Phone Number must be 10 digits long';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 10),
                      TextFormField_Widget(
                        title: "Emirates ID",
                        titleColor: grey5454,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter Emirates ID';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: SecondaryButton_Widget(
                        text: 'Cancel',
                        fontSize: font14,
                        onPressed: () {},
                      ),
                    ),
                    const SizedBox(width: 5),
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: 'Send Request',
                        fontSize: font14,
                        onPressed: () {
                          // Validate the form before sending request
                          if (_formKey.currentState?.validate() ?? false) {
                           callNext(StoreOperators(), context);
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

