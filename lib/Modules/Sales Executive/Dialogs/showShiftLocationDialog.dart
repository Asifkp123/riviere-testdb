import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Constants/fontSize.dart';
import '../../../Widgets/TextFormField_Widget.dart';
import '../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../Widgets/customizedFormField2.dart';
import '../../Salesman/widgets/TextFiledForRigionDropDown.dart';

void showShiftLocationDialog(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  final formKey = GlobalKey<FormState>();
  showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 15),
          backgroundColor: whiteF7F7,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Container(
            width: width,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
            decoration: BoxDecoration(
              color: whiteF7F7,
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: SingleChildScrollView(
              child: Form(
                key:formKey,
                child: Column(
                  children: [
                    Text_Widget(
                      text: 'Shift Location',
                      fontSize: font14,
                      fontweight: wt600,
                    ),
                    sizedBoxHT10,
                    TextFormField_Widget_for_RegionDropDown(
                      dropdownItems: const ["Dubai", "Abu Dhabi", "Al Ain", "Sharjah", "Ajman"],
                      title: "Region ",
                      titleColor: grey5454,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your Street name';
                        }
                        return null;
                      },
                    ),
                    TextFormField_WidgetCustomerDetails(
                      title: "Location Name",
                      titleColor: grey5454,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your Main Road name';
                        }
                        return null;
                      },
                    ),
                    TextFormField_WidgetCustomerDetails(
                      title: "Street Name",
                      titleColor: grey5454,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your Landmark';
                        }
                        return null;
                      },
                    ),
                    TextFormField_WidgetCustomerDetails(
                      title: "Road Name",
                      titleColor: grey5454,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your Landmark';
                        }
                        return null;
                      },
                    ),
                    TextFormField_WidgetCustomerDetails(
                      title: "Building Name",
                      titleColor: grey5454,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your Landmark';
                        }
                        return null;
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: TextFormField2_Widget(
                            title: "Route",
                            titleColor: grey5454,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter your Region';
                              }
                              return null;
                            },
                          ),
                        ),
                        sizedBoxWT10,
                        Expanded(
                          child: Expanded(
                            child: TextFormField2_Widget(
                              title: "Building Number",
                              titleColor: grey5454,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your Route';
                                }
                                return null;
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: TextFormField2_Widget(
                            title: "Floor",
                            titleColor: grey5454,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter Delivery Day';
                              }
                              return null;
                            },
                          ),
                        ),
                        sizedBoxWT10,
                        Expanded(
                          child: TextFormField2_Widget(
                            title: "Room Number",
                            titleColor: grey5454,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter Building Number';
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    TextFormField_Widget(
                      title: "Remarks",
                      titleColor: grey5454,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter Remarks';
                        }
                        return null;
                      },
                    ),
                    sizedBoxHT10,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: SecondaryButton_Widget(
                            text: 'Cancel',
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            width: width / 3.1,
                          ),
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          child: PrimaryButton_Widget(
                            text: 'Submit',
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            width: width / 3.1,
                          ),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        );
      });
}
