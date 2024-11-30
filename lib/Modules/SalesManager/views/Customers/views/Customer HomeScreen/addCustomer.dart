
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../../Widgets/calendarTextfield_Widget.dart';
import '../../../../../../Widgets/customizedFormField2.dart';

// ignore: must_be_immutable
class AddCustomer extends StatelessWidget {
  String from;
 AddCustomer({super.key,required this.from});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;


    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(title: from == "Edit"? "Edit Customer": "Add Customer", fontSize: 16, fontWeight: FontWeight.w500),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    TextFormField_Widget(
                      title: "Customer Name",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter Customer Name';
                        }
                        return null;
                      },
                    ),
                    sizedBoxHT10,
                    TextFormField_Widget(
                      keyboardType: TextInputType.phone,
                      title: "Mobile Number",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter Mobile Number';
                        }
                        return null;
                      },
                    ),
                    Row(
                      children: [
                        Consumer<MainProvider>(
                          builder: (context, value, child) {
                            return Radio<bool>(
                              toggleable: true,
                              activeColor: blue3F9D,
                              value: true,
                              groupValue: value.isWhatsAppSame,
                              onChanged: (newValue) {
                                value.setWhatsAppSame(newValue ?? false);
                              },
                            );
                          },
                        ),
                        Text_Widget(text: 'Same As a WhatsApp Number', fontSize: 10, fontweight: wt500),
                      ],
                    ),
                    TextFormField_Widget(
                      keyboardType: TextInputType.phone,
                      title: "WhatsApp Number",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter Mobile Number';
                        }
                        return null;
                      },
                    ),
                    sizedBoxHT10,
                    const DropDownButton_Widget(items: ['104', '105', '102', '103'], title: 'Route',textColor: grey5454,),
                    TextFormField_Widget(
                      title: "Building Name",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter Building Name';
                        }
                        return null;
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextFormField2_Widget(
                          titleColor: grey5454,
                          title: "Floor",
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your Region';
                            }
                            return null;
                          },
                        ),
                        TextFormField2_Widget(
                          titleColor: grey5454,
                          title: "Room Number",
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter your Route';
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    Align(
                      alignment: const Alignment(-0.88, 0),
                      child: Text(
                        "Follow Up Date",
                        style: GoogleFonts.poppins(
                          textStyle: TextStyle(color: grey5454, fontSize: font12, fontWeight: wt400),
                        ),
                      ),
                    ),
                    sizedBoxHT3,
                    Container(
                      padding: const EdgeInsets.only(left: 12),
                      height: height / 18.7,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: const CalendarTextfield_Widget(),
                    ),
                    TextFormField_Widget(
                      title: "Bottle Prize",
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter Bottle Prize';
                        }
                        return null;
                      },
                    ),

                  ],
                ),
              ),
            ),
            // Fixed bottom buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                    child: SecondaryButton_Widget(
                        text: 'Cancel',
                        onPressed: () {
                          Navigator.pop(context);
                        })),
                sizedBoxWT10,
                Expanded(
                  child: PrimaryButton_Widget(
                    text: 'Save',
                    onPressed: () {
                      back(context);
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

