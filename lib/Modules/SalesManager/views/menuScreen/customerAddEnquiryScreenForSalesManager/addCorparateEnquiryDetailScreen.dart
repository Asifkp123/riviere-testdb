import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/calendarTextfield_Widget.dart';
import 'package:riviere/Widgets/locationTextfield_Widget.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/customizedFormField2.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Widgets/custom_autocomplete_search.dart';

class Addcorparateenquirydetailscreen extends StatefulWidget {
  Addcorparateenquirydetailscreen({super.key});

  @override
  State<Addcorparateenquirydetailscreen> createState() =>
      _AddcorparateenquirydetailscreenState();
}

class _AddcorparateenquirydetailscreenState
    extends State<Addcorparateenquirydetailscreen> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(
                height: 22,
              ),
              TextFormField_Widget(
                title: "Company Name",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Consumer<MainProvider>(
                  //   builder: (context, value, child) {
                  //     return Row(
                  //       children: [
                  //         Transform.scale(
                  //           scale: 0.9,
                  //           child: Checkbox(
                  //             value: value.isBachelor,
                  //             onChanged: (bool? value1) {
                  //               value.toggleBachelor(value1!);
                  //             },
                  //             shape: RoundedRectangleBorder(
                  //               borderRadius: BorderRadius.circular(
                  //                   4.0), // Optional, for rounded edges
                  //             ),
                  //             activeColor: blue3F9D, // Color when selected
                  //             checkColor: Colors.white, // Color of the checkmark
                  //             side: BorderSide(
                  //                 color: grey9F9F), // Border color when unselected
                  //           ),
                  //         ),
                  //         Text('Bachelor',
                  //             style: GoogleFonts.poppins(
                  //                 textStyle: TextStyle(
                  //               color: black0000,
                  //               fontWeight: wt500,
                  //               fontSize: font12,
                  //             ))),
                  //       ],
                  //     );
                  //   },
                  // ),
                  Consumer<MainProvider>(
                    builder: (context, value, child) {
                      return Row(
                        children: [
                          Transform.scale(
                            scale: 0.9,
                            child: Checkbox(
                              value: value.isExistingCustomer,
                              onChanged: (bool? value1) {
                                value.existingCustomer(value1!);
                              },
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    4.0), // Optional, for rounded edges
                              ),
                              activeColor: blue3F9D, // Color when selected
                              checkColor:
                                  Colors.white, // Color of the checkmark
                              side: BorderSide(
                                  color:
                                      grey9F9F), // Border color when unselected
                            ),
                          ),
                          Text('Existing Customer',
                              style: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                color: black0000,
                                fontWeight: wt500,
                                fontSize: font12,
                              ))),
                        ],
                      );
                    },
                  ),
                ],
              ),
              TextFormField_Widget(
                title: "Company Mobile Number",
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(10),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your phone number';
                  } else if (value.length != 10) {
                    return 'Phone number must be 10 digits long';
                  }
                  return null;
                },
              ),

              Consumer<MainProvider>(
                builder: (context, value, child) {
                  return Row(
                    children: [
                      Transform.scale(
                        scale: 0.9,
                        child: Checkbox(
                          value: value.isSameAsMobile,
                          onChanged: (bool? value1) {
                            value.toggleSameAsMobile(value1!);
                          },
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                                4.0), // Optional, for rounded edges
                          ),
                          activeColor: blue3F9D, // Color when selected
                          checkColor: Colors.white, // Color of the checkmark
                          side: BorderSide(
                              color: grey9F9F), // Border color when unselected
                        ),
                      ),
                      Text('WhatsApp number same as above',
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                            color: black0000,
                            fontWeight: wt500,
                            fontSize: font12,
                          ))),
                    ],
                  );
                },
              ),
              Consumer<MainProvider>(builder: (context, value, child) {
                return TextFormField_Widget(
                  title: "WhatsApp Number",
                  keyboardType: TextInputType.phone,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(10),
                  ],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your phone number';
                    } else if (value.length != 10) {
                      return 'Phone number must be 10 digits long';
                    }
                    return null;
                  },
                );
              }),

              TextFormField_Widget(
                title: "Email",
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your email';
                  } else if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(
                height: 10,
              ),
              TextFormField_Widget(
                title: "Authority Name",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter authority name';
                  }
                  return null;
                },
              ),
              const SizedBox(
                height: 10,
              ),
              TextFormField_Widget(
                title: "Designation",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your designation';
                  }
                  return null;
                },
              ),
              const SizedBox(
                height: 10,
              ),
              TextFormField_Widget(
                title: "Mobile Number",
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(10),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your phone number';
                  } else if (value.length != 10) {
                    return 'Phone number must be 10 digits long';
                  }
                  return null;
                },
              ),
              const SizedBox(
                height: 10,
              ),
              Align(
                alignment: const Alignment(-0.88, 0),
                child: Text(
                  "Location",
                  style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                          color: grey5454,
                          fontSize: font13,
                          fontWeight: wt400)),
                ),
              ),
              const SizedBox(
                height: 2,
              ),
              Container(
                  padding: const EdgeInsets.only(left: 12, top: 2),
                  height: height / 18.7,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: whiteFFFF,
                  ),
                  child: const LocationTextfield_Widget()),

              TextFormField_Widget(
                title: "Street Name ",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your Street name';
                  }
                  return null;
                },
              ),
              TextFormField_Widget(
                title: "Main Road",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your Main Road name';
                  }
                  return null;
                },
              ),

              TextFormField_Widget(
                title: "Landmark",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your Landmark';
                  }
                  return null;
                },
              ),

              const SizedBox(
                height: 10,
              ),

              Align(
                alignment: const Alignment(-0.88, 0),
                child: Text(
                  "Building Name",
                  style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                          color: grey5454,
                          fontSize: font13,
                          fontWeight: wt400)),
                ),
              ),
              const SizedBox(
                height: 2,
              ),

              Container(
                // height: height / 18.7,
                width: width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: const DropDownButton_Widget(
                  items: ['building A', 'building B', 'building C'],
                  // hint:'Building Name' ,
                ),
              ),

              // TextFormField_Widget(
              //   title: "Building Name",
              //   validator: (value) {
              //     if (value == null || value.isEmpty) {
              //       return 'Please enter your Building name';
              //     }
              //     return null;
              //   },
              // ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                      child: Column(
                    children: [
                      sizedBoxHT10,
                      Align(
                        alignment: const Alignment(-0.88, 0),
                        child: Text(
                          "Region",
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  color: grey5454,
                                  fontSize: font13,
                                  fontWeight: wt400)),
                        ),
                      ),
                      SizedBox(
                        height: 1,
                      ),
                      Container(
                        height: 40,
                        padding: EdgeInsets.only(left: 10),
                        decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(13)),
                        child: const Center(
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text_Widget(
                              text: "Dubai",
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    ],
                  )),
                  sizedBoxWT10,
                  Expanded(
                    child: CustomAutocomplete(
                      height: 40,
                      title: "Rout",
                      hintText: "",
                      options: ['101', '102', '103', '104', '105', '106'],
                      onSelected: (String selection) {},
                      borderRadius: 14,
                    ),
                  ),
                  // TextFormField2_Widget(
                  //   title: "Route",
                  //   validator: (value) {
                  //     if (value == null || value.isEmpty) {
                  //       return 'Please enter your Route';
                  //     }
                  //     return null;
                  //   },
                  // ),
                ],
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextFormField2_Widget(
                    title: "Delivery Day",
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your Region';
                      }
                      return null;
                    },
                  ),
                  TextFormField2_Widget(
                    title: "Building Number",
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your Route';
                      }
                      return null;
                    },
                  ),
                ],
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextFormField2_Widget(
                    title: "Floor",
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your Region';
                      }
                      return null;
                    },
                  ),
                  // TextFormField2_Widget(
                  //   title: "Room Number",
                  //   validator: (value) {
                  //     if (value == null || value.isEmpty) {
                  //       return 'Please enter your Route';
                  //     }
                  //     return null;
                  //   },
                  // ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextFormField2_Widget(
                    title: "Required Bottles",
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter Bottle Count';
                      }
                      return null;
                    },
                  ),
                  TextFormField2_Widget(
                    title: "Bottle Prize",
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter Price';
                      }
                      return null;
                    },
                  ),
                ],
              ),

              TextFormField_Widget(
                title: "Credit Limit",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),
              const SizedBox(
                height: 10,
              ),
              Align(
                alignment: const Alignment(-0.88, 0),
                child: Text(
                  'Payment Term',
                  style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                          color: grey5454,
                          fontSize: font13,
                          fontWeight: wt400)),
                ),
              ),
              const SizedBox(
                height: 2,
              ),
              Container(
                //height: 40,
                width: width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: const DropDownButton_Widget(
                  items: ['Cash', 'UPI', 'Check'],
                  // hint:'Building Name' ,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              TextFormField_Widget(
                title: "Number of Dispenser ",
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(20),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your Route';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 10),

              const SizedBox(
                height: 10,
              ),
              Align(
                alignment: const Alignment(-0.88, 0),
                child: Text(
                  "Follow Up Date",
                  style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                          color: grey5454,
                          fontSize: font13,
                          fontWeight: wt400)),
                ),
              ),
              const SizedBox(
                height: 2,
              ),
              Container(
                  padding: const EdgeInsets.only(left: 12, top: 2),
                  height: height / 18.7,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: whiteFFFF,
                  ),
                  child: const CalendarTextfield_Widget()),

              TextFormField_Widget(
                title: "Remarks",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your Route';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        Container(
          padding: EdgeInsets.all(14),
          color: Color.fromARGB(255, 230, 247, 255),
          child: Column(
            children: [
              Align(
                alignment: const Alignment(-0.88, 0),
                child: Text(
                  "Current Supplier",
                  style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                          color: grey5454,
                          fontSize: font13,
                          fontWeight: wt400)),
                ),
              ),
              const SizedBox(
                height: 2,
              ),
              Container(
                //height: height / 18.7,
                width: width / 1,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: const DropDownButton_Widget(
                  items: ['Rainbow Water LLC', 'B', 'C'],
                  // hint:'Rainbow Water LLC' ,
                ),
              ),
              TextFormField_Widget(
                title: "Current Prize",
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(20),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter Prize';
                  }
                  return null;
                },
              ),
              TextFormField_Widget(
                title: "Current Weekly Consumption",
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(20),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your Route';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
        Container(
          padding: EdgeInsets.all(14),
          color: Color.fromARGB(255, 230, 247, 255),
          child: Column(
            children: [
              Align(
                alignment: const Alignment(-0.88, 0),
                child: Text(
                  "Current Supplier",
                  style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                          color: grey5454,
                          fontSize: font13,
                          fontWeight: wt400)),
                ),
              ),
              const SizedBox(
                height: 2,
              ),
              Container(
                //height: height / 18.7,
                width: width / 1,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: const DropDownButton_Widget(
                  items: ['Rainbow Water LLC', 'B', 'C'],
                  // hint:'Rainbow Water LLC' ,
                ),
              ),
              TextFormField_Widget(
                title: "Current Prize",
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(20),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter Prize';
                  }
                  return null;
                },
              ),
              TextFormField_Widget(
                title: "Current Weekly Consumption",
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(20),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your Route';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(14.0),
          child: Row(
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
                  text: 'Save as Enquiry',
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
