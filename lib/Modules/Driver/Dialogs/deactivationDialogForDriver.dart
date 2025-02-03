import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Modules/Salesman/widgets/TextFiledForRigionDropDown.dart';
import 'package:riviere/Widgets/buttonWidgets/containerButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/customizedFormField2.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';

void showDeactivateCustomersDialogForDriver(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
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
          width: 400,
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text_Widget(
                text: 'Deactivate Customer',
                fontSize: font14,
                fontweight: wt600,
                color: redB0004,
              ),
              sizedBoxHT20,
              Text_Widget(
                text:
                'Are You Sure You Want To Deactivate The Customer? If Deactivated, The Customer Will Not Receive Water Supply',
                fontSize: font11,
                fontweight: wt500,
                textAlign: TextAlign.justify,
              ),
              sizedBoxHT20,
              Row(
                children: [
                  const SizedBox(
                    width: 16,
                  ),
                  Text_Widget(
                    text: 'Cancellation Reason',
                    fontSize: font12,
                    color: grey9B9B,
                  ),
                ],
              ),
              const SizedBox(
                height: 2,
              ),
              Container(

                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: const DropDownButton_Widget(
                  items: [
                    'Another Brand',
                    'No Service Area',
                    'Price',
                    'Quality',
                    'Service Issue',
                    'Shifted',
                    'Taste',
                    'Vacated',
                    'Other Reasons'
                  ],
                  // hint:'Building Name' ,
                ),
              ),
              sizedBoxHT10,
              Container(
                height: height / 15,
                width: width / 1.1,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: TextFormField(
                  keyboardType: TextInputType.name,
                  decoration: InputDecoration(
                    hintText: 'Remarks',
                    hintStyle: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            color: grey9B9B,
                            fontSize: font12,
                            fontWeight: wt400)),
                    labelStyle: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: font14,
                        color: black0000,
                      ),
                    ),
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Remarks';
                    }
                    return null;
                  },
                ),
              ),
              sizedBoxHT20,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SecondaryButton_Widget(
                      text: 'Cancel',
                      fontSize: font12,
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  Expanded(
                    child: ContainerButton_Widget(
                      label: 'Deactivation Request',
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      );
    },
  );
}

void showServiceRequestDialogForDriver(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        insetPadding: EdgeInsets.symmetric(horizontal: 10),
        backgroundColor: whiteF7F7,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: Container(
          width: 400,
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text_Widget(
                  text: 'Service',
                  fontSize: font13,
                  fontweight: wt600,
                  color: black1111,
                ),
                sizedBoxHT10,
                Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(19),
                    image: DecorationImage(
                      image: AssetImage('assets/images/water.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                sizedBoxHT20,
                // Row(
                //   children: [
                //     const SizedBox(
                //       width: 16,
                //     ),
                //     Text_Widget(
                //       text: 'Product',
                //       fontSize: font11,
                //       color: grey5454,
                //       fontweight: wt400,
                //     ),
                //   ],
                // ),
                // const SizedBox(
                //   height: 2,
                // ),
                // Container(
                //   // height: height / 18.7,
                //   width: width / 1.2,
                //   decoration: BoxDecoration(
                //     borderRadius: BorderRadius.circular(14),
                //     color: whiteFFFF,
                //   ),
                //   child: const DropDownButton_Widget(
                //     label: 'Select Product',
                //     items: [
                //       'Hot & Cool Dispenser',
                //       'Bottle Rak',
                //       'Mini Water Dispenser',
                //       'Manual Pump',
                //
                //     ],
                //     // hint:'Building Name' ,
                //   ),
                // ),
                sizedBoxHT10,
                Row(
                  children: [
                    const SizedBox(
                      width: 16,
                    ),
                    Text_Widget(
                      text: 'Complaint',
                      fontSize: font11,
                      color: grey5454,
                      fontweight: wt400,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 2,
                ),
                Container(

                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: whiteFFFF,
                  ),
                  child: const DropDownButton_Widget(
                    label: 'Select Complaint',
                    items: [
                      'Overheating',
                      'Leakage',
                    ],
                    // hint:'Building Name' ,
                  ),
                ),
                sizedBoxHT10,
                Row(
                  children: [
                    const SizedBox(
                      width: 16,
                    ),
                    Text_Widget(
                      text: 'Brief the Complaint',
                      fontSize: font13,
                      color: grey5454,
                      fontweight: wt400,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 2,
                ),
                Container(
                  height: height / 15,
                  width: width / 1.1,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: whiteFFFF,
                  ),
                  child: TextFormField(
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      hintText: 'Remarks',
                      hintStyle: GoogleFonts.poppins(
                          textStyle: TextStyle(
                              color: grey9B9B,
                              fontSize: font12,
                              fontWeight: wt400)),
                      labelStyle: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: font14,
                          color: black0000,
                        ),
                      ),
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter Remarks';
                      }
                      return null;
                    },
                  ),
                ),
                sizedBoxHT20,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: SecondaryButton_Widget(
                        text: 'Cancel',
                        fontSize: font12,
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Expanded(
                      child: PrimaryButton_Widget(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        text: 'Submit',
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      );
    },
  );
}

void showShiftLocationForDriver(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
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
              child: Column(
                children: [
                  Text_Widget(
                    text: 'Shift Location',
                    fontSize: font14,
                    fontweight: wt600,
                  ),
                  sizedBoxHT10,
                  TextFormField_Widget_for_RegionDropDown(
                    dropdownItems: ["Dubai", "Abu Dhabi", "Al Ain", "Sharjah", "Ajman"],
                    title: "Region ",
                    titleColor: grey5454,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your Street name';
                      }
                      return null;
                    },
                    borderColor:Colors.transparent,
                  ),

                  TextFormField_Widget(
                    title: "Location Name",
                    titleColor: grey5454,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your Main Road name';
                      }
                      return null;
                    },
                  ),
                  TextFormField_Widget(
                    title: "Street Name",
                    titleColor: grey5454,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your Landmark';
                      }
                      return null;
                    },
                  ),
                  TextFormField_Widget(
                    title: "Road Name",
                    titleColor: grey5454,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your Landmark';
                      }
                      return null;
                    },
                  ),
                  TextFormField_Widget(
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
                      TextFormField2_Widget(
                        title: "Route",
                        titleColor: grey5454,
                        length: width / 3,

                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your Region';
                          }
                          return null;
                        },
                      ),
                      sizedBoxWT5,
                      Expanded(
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
                      sizedBoxWT5,
                      Expanded(
                        child: TextFormField2_Widget(
                          title: "Building Name",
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
        );
      });
}
