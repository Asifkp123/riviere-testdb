import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';

import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/calendarWidgets/rightCalendarTextfield_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/customizedFormField2.dart';
import 'package:riviere/Widgets/enableSwitch_Widget.dart';
import 'package:riviere/Widgets/locationTextfield_Widget.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Providers/MainProvider.dart';

// residence
class EditEnquiryResidence_Screen_SalseMen extends StatelessWidget {
  EditEnquiryResidence_Screen_SalseMen({super.key});

  final TextEditingController residenceCustomerNameController =
  TextEditingController(text: 'John Doe');
  final TextEditingController mobileNumberController =
  TextEditingController(text: '1234567890');
  final TextEditingController whatsappNumberController =
  TextEditingController(text: '0987654321');
  final TextEditingController emailController =
  TextEditingController(text: 'example@gmail.com');
  final TextEditingController streetNameController =
  TextEditingController(text: 'Main Street');
  final TextEditingController mainRoadController =
  TextEditingController(text: 'Main Road');
  final TextEditingController landmarkController =
  TextEditingController(text: 'Near Park');
  final TextEditingController buildingNameController =
  TextEditingController(text: 'Building A');
  final TextEditingController deliveryDayController =
  TextEditingController(text: 'Monday');
  final TextEditingController buildingNumberController =
  TextEditingController(text: '10');
  final TextEditingController floorController =
  TextEditingController(text: '1');
  final TextEditingController roomNumberController =
  TextEditingController(text: '101');
  final TextEditingController requiredBottlesController =
  TextEditingController(text: '5');
  final TextEditingController numberOfDispenserController =
  TextEditingController(text: '2');
  final TextEditingController remarksController =
  TextEditingController(text: 'No remarks');

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Column(
          children: [
            const SizedBox(height: 22),
            TextFormField_Widget(
              title: "Residence Customer Name",
              controller: residenceCustomerNameController,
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
                Consumer<MainProvider>(builder: (context, value, child) {
                  return Row(
                    children: [
                      Transform.scale(
                        scale: 0.9,
                        child: Checkbox(
                          value: value.isBachelor,
                          onChanged: (bool? value1) {
                            value.toggleBachelor(value1!);
                          },
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4.0),
                          ),
                          activeColor: blue3F9D,
                          checkColor: Colors.white,
                          side: BorderSide(color: grey9F9F),
                        ),
                      ),
                      Text('Bachelor',
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                color: black0000,
                                fontWeight: wt500,
                                fontSize: font12,
                              ))),
                    ],
                  );
                }),
                Consumer<MainProvider>(builder: (context, value, child) {
                  return Row(
                    children: [
                      Transform.scale(
                        scale: 0.9,
                        child: Checkbox(
                          value: value.isExistingCustomerSalesMen,
                          onChanged: (bool? value1) {
                            value.existingCustomerSalseMen(value1!);
                          },
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4.0),
                          ),
                          activeColor: blue3F9D,
                          checkColor: Colors.white,
                          side: BorderSide(color: grey9F9F),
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
                }),
              ],
            ),
            TextFormField_Widget(
              title: "Mobile Number",
              controller: mobileNumberController,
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
            Consumer<MainProvider>(builder: (context, value, child) {
              return Row(
                children: [
                  Transform.scale(
                    scale: 0.9,
                    child: Checkbox(
                      value: value.isSameAsMobileSalesMen,
                      onChanged: (bool? value1) {
                        value.toggleSameAsMobileSalesMen(value1!);
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4.0),
                      ),
                      activeColor: blue3F9D,
                      checkColor: Colors.white,
                      side: BorderSide(color: grey9F9F),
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
            }),
            Consumer<MainProvider>(builder: (context, value, child) {
              return TextFormField_Widget(
                title: "WhatsApp Number",
                controller: whatsappNumberController,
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
              controller: emailController,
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
            const SizedBox(height: 10),
            Align(
              alignment: const Alignment(-0.88, 0),
              child: Text(
                "Location",
                style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                        color: grey5454, fontSize: font13, fontWeight: wt400)),
              ),
            ),
            const SizedBox(height: 2),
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
              controller: streetNameController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Street name';
                }
                return null;
              },
            ),
            TextFormField_Widget(
              title: "Main Road",
              controller: mainRoadController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Main Road name';
                }
                return null;
              },
            ),
            TextFormField_Widget(
              title: "Landmark",
              controller: landmarkController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Landmark';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            Align(
              alignment: const Alignment(-0.88, 0),
              child: Text(
                "Building Name",
                style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                        color: grey5454, fontSize: font13, fontWeight: wt400)),
              ),
            ),
            const SizedBox(height: 2),
            Container(
              width: width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: whiteFFFF,
              ),
              child: const DropDownButton_Widget(
                items: ['Building A', 'Building B', 'Building C'],
              ),
            ),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     Expanded(
            //         child: Column(
            //           children: [
            //             TextFormField2_Widget(
            //               title: "Region",
            //               controller: TextEditingController(text: "Dubai"),
            //               enabled: false,
            //               validator: (value) {
            //                 if (value == null || value.isEmpty) {
            //                   return 'Please enter your Region';
            //                 }
            //                 return null;
            //               },
            //             ),
            //           ],
            //         )),
            //     sizedBoxWT10,
            //     Expanded(
            //       child: TextFormField2_Widget(
            //         title: "Route",
            //         controller: TextEditingController(text: "44"),
            //         enabled: false,
            //         validator: (value) {
            //           if (value == null || value.isEmpty) {
            //             return 'Please enter your Route';
            //           }
            //           return null;
            //         },
            //       ),
            //     ),
            //   ],
            // ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                TextFormField2_Widget(
                  title: "Building Number",
                  controller: buildingNumberController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Building Number';
                    }
                    return null;
                  },
                ),
                TextFormField2_Widget(
                  title: "Delivery Day",
                  controller: deliveryDayController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Delivery Day';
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
                  controller: floorController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Floor';
                    }
                    return null;
                  },
                ),
                TextFormField2_Widget(
                  title: "Room Number",
                  controller: roomNumberController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Room Number';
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
                  title: "Required Bottles",
                  controller: requiredBottlesController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Bottle Count';
                    }
                    return null;
                  },
                ),
                TextFormField2_Widget(
                  title: "Bottle Price",
                  controller: TextEditingController(text: "12 AED"),
                  enabled: false,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Bottle Price';
                    }
                    return null;
                  },
                ),
              ],
            ),
            TextFormField_Widget(
              title: "Number of Dispenser ",
              controller: numberOfDispenserController,
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(20),
              ],
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter Number of Dispenser';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            Align(
              alignment: const Alignment(-0.88, 0),
              child: Text(
                "Follow Up Date",
                style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                        color: grey5454, fontSize: font13, fontWeight: wt400)),
              ),
            ),
            const SizedBox(height: 2),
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
              controller: remarksController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Remarks';
                }
                return null;
              },
            ),
          ],
        ),
        const SizedBox(height: 10),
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
              const SizedBox(height: 2),
              Container(
                width: width / 1,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: const DropDownButton_Widget(
                  items: ['Rainbow Water LLC', 'B', 'C'],
                ),
              ),
              TextFormField_Widget(
                title: "Current Price",
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(20),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter Price';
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
                    return 'Please enter your Weekly Consumption';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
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
                  // Show alert dialog
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        backgroundColor: whiteFFFF,
                        title: Text("Confirmation"),
                        content: Text("Do you want to save the changes?"),
                        actions: [
                          Row(
                            children: [
                              Expanded(
                                child: SecondaryButton_Widget(
                                    text: 'Cancel',
                                    onPressed: () {
                                      Navigator.pop(context);
                                    }),
                              ),
                              sizedBoxWT10,
                              Expanded(
                                child: PrimaryButton_Widget(
                                  text: 'Save',
                                  onPressed: () {
                                    // Add your save logic here
                                    Navigator.of(context)
                                        .pop(); // Close the dialog
                                    // Optionally show a success message
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                          content: Text(
                                              "Changes saved successfully!")),
                                    );
                                    back(context);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}


//watchman
class EditEnquiryWatchman_Screen_SalseMen extends StatelessWidget {
  EditEnquiryWatchman_Screen_SalseMen({super.key});

  final TextEditingController watchmanNameController =
  TextEditingController(text: "John Doe");
  final TextEditingController mobileNumberController =
  TextEditingController(text: "1234567890");
  final TextEditingController whatsappNumberController =
  TextEditingController(text: "0987654321");
  final TextEditingController emailController =
  TextEditingController(text: "example@domain.com");
  final TextEditingController streetNameController =
  TextEditingController(text: "Main Street");
  final TextEditingController mainRoadController =
  TextEditingController(text: "Main Road");
  final TextEditingController landmarkController =
  TextEditingController(text: "Near Park");
  final TextEditingController buildingNameController =
  TextEditingController(text: "Building A");
  final TextEditingController deliveryDayController =
  TextEditingController(text: "Monday");
  final TextEditingController buildingNumberController =
  TextEditingController(text: "10");
  final TextEditingController requiredBottlesController =
  TextEditingController(text: "5");
  final TextEditingController numberOfDispenserController =
  TextEditingController(text: "2");
  final TextEditingController remarksController =
  TextEditingController(text: "No remarks");

  @override
  Widget build(BuildContext context) {
    bool? isSelected;

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Column(
          children: [
            const SizedBox(height: 22),
            TextFormField_Widget(
              title: "Watchman Name",
              controller: watchmanNameController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your name';
                }
                return null;
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Consumer<MainProvider>(builder: (context, value, child) {
                  return Row(
                    children: [
                      // Transform.scale(
                      //   scale: 0.9,
                      //   child: Checkbox(
                      //     value: value.isBachelorSalesMen,
                      //     onChanged: (bool? value1) {
                      //       value.toggleBachelorSalesMen(value1!);
                      //     },
                      //     shape: RoundedRectangleBorder(
                      //       borderRadius: BorderRadius.circular(4.0),
                      //     ),
                      //     activeColor: blue3F9D,
                      //     checkColor: Colors.white,
                      //     side: BorderSide(color: grey9F9F),
                      //   ),
                      // ),
                      // Text('Bachelor',
                      //     style: GoogleFonts.poppins(
                      //         textStyle: TextStyle(
                      //           color: black0000,
                      //           fontWeight: wt500,
                      //           fontSize: font12,
                      //         ))),
                    ],
                  );
                }),
                Consumer<MainProvider>(builder: (context, value, child) {
                  return Row(
                    children: [
                      Transform.scale(
                        scale: 0.9,
                        child: Checkbox(
                          value: value.isExistingCustomerSalesMen,
                          onChanged: (bool? value1) {
                            value.existingCustomerSalseMen(value1!);
                          },
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4.0),
                          ),
                          activeColor: blue3F9D,
                          checkColor: Colors.white,
                          side: BorderSide(color: grey9F9F),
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
                }),
              ],
            ),
            TextFormField_Widget(
              title: "Mobile Number",
              controller: mobileNumberController,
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
            Consumer<MainProvider>(builder: (context, value, child) {
              return Row(
                children: [
                  Transform.scale(
                    scale: 0.9,
                    child: Checkbox(
                      value: value.isSameAsMobileSalesMen,
                      onChanged: (bool? value1) {
                        value.toggleSameAsMobileSalesMen(value1!);
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4.0),
                      ),
                      activeColor: blue3F9D,
                      checkColor: Colors.white,
                      side: BorderSide(color: grey9F9F),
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
            }),
            Consumer<MainProvider>(builder: (context, value, child) {
              return TextFormField_Widget(
                title: "WhatsApp Number",
                controller: whatsappNumberController,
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
              controller: emailController,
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
            const SizedBox(height: 10),
            Align(
              alignment: const Alignment(-0.88, 0),
              child: Text(
                "Location",
                style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                        color: grey5454, fontSize: font13, fontWeight: wt400)),
              ),
            ),
            const SizedBox(height: 2),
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
              controller: streetNameController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Street name';
                }
                return null;
              },
            ),
            TextFormField_Widget(
              title: "Main Road",
              controller: mainRoadController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Main Road name';
                }
                return null;
              },
            ),
            TextFormField_Widget(
              title: "Landmark",
              controller: landmarkController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Landmark';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            Align(
              alignment: const Alignment(-0.88, 0),
              child: Text(
                "Building Name",
                style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                        color: grey5454, fontSize: font13, fontWeight: wt400)),
              ),
            ),
            const SizedBox(height: 2),
            Container(
              width: width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: whiteFFFF,
              ),
              child: const DropDownButton_Widget(
                items: ['Building A', 'Building B', 'Building C'],
              ),
            ),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     Expanded(
            //         child: Column(
            //           children: [
            //             TextFormField2_Widget(
            //               title: "Region",
            //               controller: TextEditingController(text: "Dubai"),
            //               enabled: false,
            //               validator: (value) {
            //                 if (value == null || value.isEmpty) {
            //                   return 'Please enter your Region';
            //                 }
            //                 return null;
            //               },
            //             ),
            //           ],
            //         )),
            //     sizedBoxWT10,
            //     Expanded(
            //       child: TextFormField2_Widget(
            //         title: "Route",
            //         controller: TextEditingController(text: "44"),
            //         enabled: false,
            //         validator: (value) {
            //           if (value == null || value.isEmpty) {
            //             return 'Please enter your Route';
            //           }
            //           return null;
            //         },
            //       ),
            //     ),
            //   ],
            // ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                TextFormField2_Widget(
                  title: "Building Number",
                  controller: buildingNumberController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Building Number';
                    }
                    return null;
                  },
                ),
                TextFormField2_Widget(
                  title: "Delivery Day",
                  controller: deliveryDayController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Delivery Day';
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
                      return 'Please enter your Floor';
                    }
                    return null;
                  },
                ),
                TextFormField2_Widget(
                  title: "Room Number",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Room Number';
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
                  title: "Required Bottles",
                  controller: requiredBottlesController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Bottle Count';
                    }
                    return null;
                  },
                ),
                TextFormField2_Widget(
                  title: "Bottle Price",
                  controller: TextEditingController(text: "12 AED"),
                  enabled: false,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Bottle Price';
                    }
                    return null;
                  },
                ),
              ],
            ),
            TextFormField_Widget(
              title: "Number of Dispenser ",
              controller: numberOfDispenserController,
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(20),
              ],
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter Number of Dispenser';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            Align(
              alignment: const Alignment(-0.88, 0),
              child: Text(
                "Follow Up Date",
                style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                        color: grey5454, fontSize: font13, fontWeight: wt400)),
              ),
            ),
            const SizedBox(height: 2),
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
              controller: remarksController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Remarks';
                }
                return null;
              },
            ),
          ],
        ),
        const SizedBox(height: 10),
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
              const SizedBox(height: 2),
              Container(
                width: width / 1,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: const DropDownButton_Widget(
                  items: ['Rainbow Water LLC', 'B', 'C'],
                ),
              ),
              TextFormField_Widget(
                title: "Current Price",
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(20),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter Price';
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
                    return 'Please enter your Weekly Consumption';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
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
                  // Show alert dialog
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        backgroundColor: whiteFFFF,
                        title: Text("Confirmation"),
                        content: Text("Do you want to save the changes?"),
                        actions: [
                          Row(
                            children: [
                              Expanded(
                                child: SecondaryButton_Widget(
                                    text: 'Cancel',
                                    onPressed: () {
                                      Navigator.pop(context);
                                    }),
                              ),
                              sizedBoxWT10,
                              Expanded(
                                child: PrimaryButton_Widget(
                                  text: 'Save',
                                  onPressed: () {
                                    // Add your save logic here
                                    Navigator.of(context)
                                        .pop(); // Close the dialog
                                    // Optionally show a success message
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                          content: Text(
                                              "Changes saved successfully!")),
                                    );
                                    back(context);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}


// corporate
class EditEnquiryCorporate_Screen_SalseMen extends StatelessWidget {
  EditEnquiryCorporate_Screen_SalseMen({super.key});

  final TextEditingController companyNameController =
  TextEditingController(text: "Sample Company");
  final TextEditingController companyMobileNumberController =
  TextEditingController(text: "1234567890");
  final TextEditingController whatsappNumberController =
  TextEditingController(text: "0987654321");
  final TextEditingController emailController =
  TextEditingController(text: "example@company.com");
  final TextEditingController authorityNameController =
  TextEditingController(text: "John Doe");
  final TextEditingController designationController =
  TextEditingController(text: "Manager");
  final TextEditingController streetNameController =
  TextEditingController(text: "Main Street");
  final TextEditingController mainRoadController =
  TextEditingController(text: "Main Road");
  final TextEditingController landmarkController =
  TextEditingController(text: "Near Park");
  final TextEditingController buildingNameController =
  TextEditingController(text: "Building A");
  final TextEditingController deliveryDayController =
  TextEditingController(text: "Monday");
  final TextEditingController buildingNumberController =
  TextEditingController(text: "10");
  final TextEditingController requiredBottlesController =
  TextEditingController(text: "5");
  final TextEditingController numberOfDispenserController =
  TextEditingController(text: "2");
  final TextEditingController remarksController =
  TextEditingController(text: "No remarks");

  @override
  Widget build(BuildContext context) {
    bool? isSelected;

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 22),
            TextFormField_Widget(
              title: "Company Name",
              controller: companyNameController,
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
                Consumer<MainProvider>(
                  builder: (context, value, child) {
                    return Row(
                      children: [
                        Transform.scale(
                          scale: 0.9,
                          child: Checkbox(
                            value: value.isExistingCustomerSalesMen,
                            onChanged: (bool? value1) {
                              value.existingCustomerSalseMen(value1!);
                            },
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4.0),
                            ),
                            activeColor: blue3F9D,
                            checkColor: Colors.white,
                            side: BorderSide(color: grey9F9F),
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
              controller: companyMobileNumberController,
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
                        value: value.isSameAsMobileSalesMen,
                        onChanged: (bool? value1) {
                          value.toggleSameAsMobileSalesMen(value1!);
                        },
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.0),
                        ),
                        activeColor: blue3F9D,
                        checkColor: Colors.white,
                        side: BorderSide(color: grey9F9F),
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
                controller: whatsappNumberController,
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
              controller: emailController,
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
            const SizedBox(height: 10),
            TextFormField_Widget(
              title: "Authority Name",
              controller: authorityNameController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter authority name';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            TextFormField_Widget(
              title: "Designation",
              controller: designationController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your designation';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            TextFormField_Widget(
              title: "Mobile Number",
              controller: companyMobileNumberController,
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
            const SizedBox(height: 10),
            Align(
              alignment: const Alignment(-0.88, 0),
              child: Text(
                "Location",
                style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                        color: grey5454, fontSize: font13, fontWeight: wt400)),
              ),
            ),
            const SizedBox(height: 2),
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
              controller: streetNameController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Street name';
                }
                return null;
              },
            ),
            TextFormField_Widget(
              title: "Main Road",
              controller: mainRoadController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Main Road name';
                }
                return null;
              },
            ),
            TextFormField_Widget(
              title: "Landmark",
              controller: landmarkController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Landmark';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            Align(
              alignment: const Alignment(-0.88, 0),
              child: Text(
                "Building Name",
                style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                        color: grey5454, fontSize: font13, fontWeight: wt400)),
              ),
            ),
            const SizedBox(height: 2),
            Container(
              width: width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: whiteFFFF,
              ),
              child: const DropDownButton_Widget(
                items: ['Building A', 'Building B', 'Building C'],
              ),
            ),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     Expanded(
            //         child: Column(
            //           children: [
            //             TextFormField2_Widget(
            //               title: "Region",
            //               controller: TextEditingController(text: "Dubai"),
            //               validator: (value) {
            //                 if (value == null || value.isEmpty) {
            //                   return 'Please enter your Region';
            //                 }
            //                 return null;
            //               },
            //             ),
            //           ],
            //         )),
            //     sizedBoxWT10,
            //     Expanded(
            //       child: TextFormField2_Widget(
            //         title: "Route",
            //         controller: TextEditingController(text: "44"),
            //         validator: (value) {
            //           if (value == null || value.isEmpty) {
            //             return 'Please enter your Route';
            //           }
            //           return null;
            //         },
            //       ),
            //     ),
            //   ],
            // ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                TextFormField2_Widget(
                  title: "Building Number",
                  controller: buildingNumberController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Building Number';
                    }
                    return null;
                  },
                ),
                TextFormField2_Widget(
                  title: "Delivery Day",
                  controller: deliveryDayController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Delivery Day';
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
                      return 'Please enter your Floor';
                    }
                    return null;
                  },
                ),
                TextFormField2_Widget(
                  title: "Room Number",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Room Number';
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
                  title: "Required Bottles",
                  controller: requiredBottlesController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Bottle Count';
                    }
                    return null;
                  },
                ),
                TextFormField2_Widget(
                  title: "Bottle Price",
                  controller: TextEditingController(text: "12 AED"),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Bottle Price';
                    }
                    return null;
                  },
                ),
              ],
            ),
            TextFormField_Widget(
              title: "Credit Limit",
              controller: TextEditingController(text: "1000 AED"),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Credit Limit';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            Align(
              alignment: const Alignment(-0.88, 0),
              child: Text(
                'Payment Mode',
                style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                        color: grey5454, fontSize: font13, fontWeight: wt400)),
              ),
            ),
            const SizedBox(height: 2),
            Container(
              width: width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: whiteFFFF,
              ),
              child: const DropDownButton_Widget(
                items: ['Cash', 'UPI', 'Check'],
              ),
            ),
            const SizedBox(height: 10),
            Align(
              alignment: const Alignment(-0.88, 0),
              child: Text(
                'Payment Term',
                style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                        color: grey5454, fontSize: font13, fontWeight: wt400)),
              ),
            ),
            const SizedBox(height: 2),
            Container(
              width: width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: whiteFFFF,
              ),
              child: const DropDownButton_Widget(
                items: ['6 month', '7 month', '8 month'],
              ),
            ),
            const SizedBox(height: 10),
            TextFormField_Widget(
              title: "Number of Dispenser ",
              controller: numberOfDispenserController,
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(20),
              ],
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter Number of Dispenser';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            const SizedBox(height: 10),
            Align(
              alignment: const Alignment(-0.88, 0),
              child: Text(
                "Follow Up Date",
                style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                        color: grey5454, fontSize: font13, fontWeight: wt400)),
              ),
            ),
            const SizedBox(height: 2),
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
              controller: remarksController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Remarks';
                }
                return null;
              },
            ),
          ],
        ),
        const SizedBox(height: 10),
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
              const SizedBox(height: 2),
              Container(
                width: width / 1,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: const DropDownButton_Widget(
                  items: ['Rainbow Water LLC', 'B', 'C'],
                ),
              ),
              TextFormField_Widget(
                title: "Current Price",
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(20),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter Price';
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
                    return 'Please enter your Weekly Consumption';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
        sizedBoxHT10,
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
                  // Show alert dialog
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        backgroundColor: whiteFFFF,
                        title: Text("Confirmation"),
                        content: Text("Do you want to save the changes?"),
                        actions: [
                          Row(
                            children: [
                              Expanded(
                                child: SecondaryButton_Widget(
                                    text: 'Cancel',
                                    onPressed: () {
                                      Navigator.pop(context);
                                    }),
                              ),
                              sizedBoxWT10,
                              Expanded(
                                child: PrimaryButton_Widget(
                                  text: 'Save',
                                  onPressed: () {
                                    // Add your save logic here
                                    Navigator.of(context).pop();
                                    // Close the dialog
                                    // Optionally show a success message
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                          content: Text(
                                              "Changes saved successfully!")),
                                    );
                                    back(context);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}


// shop
class EditEnquiryShop_Screen_SalseMen extends StatelessWidget {
  EditEnquiryShop_Screen_SalseMen({super.key});

  final TextEditingController shopNameController =
  TextEditingController(text: "Sample Shop");
  final TextEditingController shopMobileNumberController =
  TextEditingController(text: "1234567890");
  final TextEditingController whatsappNumberController =
  TextEditingController(text: "0987654321");
  final TextEditingController emailController =
  TextEditingController(text: "example@shop.com");
  final TextEditingController authorityNameController =
  TextEditingController(text: "John Doe");
  final TextEditingController designationController =
  TextEditingController(text: "Manager");
  final TextEditingController streetNameController =
  TextEditingController(text: "Main Street");
  final TextEditingController mainRoadController =
  TextEditingController(text: "Main Road");
  final TextEditingController landmarkController =
  TextEditingController(text: "Near Park");
  final TextEditingController buildingNameController =
  TextEditingController(text: "Building A");
  final TextEditingController deliveryDayController =
  TextEditingController(text: "Monday");
  final TextEditingController buildingNumberController =
  TextEditingController(text: "10");
  final TextEditingController requiredBottlesController =
  TextEditingController(text: "5");
  final TextEditingController numberOfDispenserController =
  TextEditingController(text: "2");
  final TextEditingController remarksController =
  TextEditingController(text: "No remarks");

  @override
  Widget build(BuildContext context) {
    bool? isSelected;

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 22),
            TextFormField_Widget(
              title: "Shop Name",
              controller: shopNameController,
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
                Consumer<MainProvider>(builder: (context, value, child) {
                  return Row(
                    children: [
                      Transform.scale(
                        scale: 0.9,
                        child: Checkbox(
                          value: value.isExistingCustomerSalesMen,
                          onChanged: (bool? value1) {
                            value.existingCustomerSalseMen(value1!);
                          },
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4.0),
                          ),
                          activeColor: blue3F9D,
                          checkColor: Colors.white,
                          side: BorderSide(color: grey9F9F),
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
                }),
              ],
            ),
            TextFormField_Widget(
              title: "Shop Mobile Number",
              controller: shopMobileNumberController,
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
            Consumer<MainProvider>(builder: (context, value, child) {
              return Row(
                children: [
                  Transform.scale(
                    scale: 0.9,
                    child: Checkbox(
                      value: value.isSameAsMobileSalesMen,
                      onChanged: (bool? value1) {
                        value.toggleSameAsMobileSalesMen(value1!);
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4.0),
                      ),
                      activeColor: blue3F9D,
                      checkColor: Colors.white,
                      side: BorderSide(color: grey9F9F),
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
            }),
            Consumer<MainProvider>(builder: (context, value, child) {
              return TextFormField_Widget(
                title: "WhatsApp Number",
                controller: whatsappNumberController,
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
              controller: emailController,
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
            const SizedBox(height: 10),
            TextFormField_Widget(
              title: "Authority Name",
              controller: authorityNameController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter authority name';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            TextFormField_Widget(
              title: "Designation",
              controller: designationController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your designation';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            TextFormField_Widget(
              title: "Mobile Number",
              controller: numberOfDispenserController,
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
            const SizedBox(height: 10),
            Align(
              alignment: const Alignment(-0.88, 0),
              child: Text(
                "Location",
                style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                        color: grey5454, fontSize: font13, fontWeight: wt400)),
              ),
            ),
            const SizedBox(height: 2),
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
              controller: streetNameController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Street name';
                }
                return null;
              },
            ),
            TextFormField_Widget(
              title: "Main Road",
              controller: mainRoadController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Main Road name';
                }
                return null;
              },
            ),
            TextFormField_Widget(
              title: "Landmark",
              controller: landmarkController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Landmark';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            Align(
              alignment: const Alignment(-0.88, 0),
              child: Text(
                "Building Name",
                style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                        color: grey5454, fontSize: font13, fontWeight: wt400)),
              ),
            ),
            const SizedBox(height: 2),
            Container(
              width: width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: whiteFFFF,
              ),
              child: const DropDownButton_Widget(
                items: ['Building A', 'Building B', 'Building C'],
              ),
            ),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     Expanded(
            //         child: Column(
            //           children: [
            //             TextFormField2_Widget(
            //               title: "Region",
            //               controller: TextEditingController(text: "Dubai"),
            //               enabled: false,
            //               validator: (value) {
            //                 if (value == null || value.isEmpty) {
            //                   return 'Please enter your Region';
            //                 }
            //                 return null;
            //               },
            //             ),
            //           ],
            //         )),
            //     sizedBoxWT10,
            //     Expanded(
            //       child: TextFormField2_Widget(
            //         title: "Route",
            //         controller: TextEditingController(text: "44"),
            //         enabled: false,
            //         validator: (value) {
            //           if (value == null || value.isEmpty) {
            //             return 'Please enter your Route';
            //           }
            //           return null;
            //         },
            //       ),
            //     ),
            //   ],
            // ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                TextFormField2_Widget(
                  title: "Building Number",
                  controller: buildingNumberController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Building Number';
                    }
                    return null;
                  },
                ),
                TextFormField2_Widget(
                  title: "Delivery Day",
                  controller: deliveryDayController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Delivery Day';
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
                      return 'Please enter your Floor';
                    }
                    return null;
                  },
                ),
                // Uncomment if you want to add Room Number
                TextFormField2_Widget(
                  title: "Room Number",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Room Number';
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
                  title: "Required Bottles",
                  controller: requiredBottlesController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Bottle Count';
                    }
                    return null;
                  },
                ),
                TextFormField2_Widget(
                  title: "Bottle Price",
                  controller: TextEditingController(text: "12 AED"),
                  enabled: false,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Bottle Price';
                    }
                    return null;
                  },
                ),
              ],
            ),
            TextFormField_Widget(
              title: "Number of Dispenser ",
              controller: numberOfDispenserController,
              keyboardType: TextInputType.phone,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                LengthLimitingTextInputFormatter(20),
              ],
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter Number of Dispenser';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            Align(
              alignment: const Alignment(-0.88, 0),
              child: Text(
                "Follow Up Date",
                style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                        color: grey5454, fontSize: font13, fontWeight: wt400)),
              ),
            ),
            const SizedBox(height: 2),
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
              controller: remarksController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Remarks';
                }
                return null;
              },
            ),
          ],
        ),
        const SizedBox(height: 10),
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
              const SizedBox(height: 2),
              Container(
                width: width / 1,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: const DropDownButton_Widget(
                  items: ['Rainbow Water LLC', 'B', 'C'],
                ),
              ),
              TextFormField_Widget(
                title: "Current Price",
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(20),
                ],
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter Price';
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
                    return 'Please enter your Weekly Consumption';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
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
                  // Show alert dialog
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        backgroundColor: whiteFFFF,
                        title: Text("Confirmation"),
                        content: Text("Do you want to save the changes?"),
                        actions: [
                          Row(
                            children: [
                              Expanded(
                                child: SecondaryButton_Widget(
                                    text: 'Cancel',
                                    onPressed: () {
                                      Navigator.pop(context);
                                    }),
                              ),
                              sizedBoxWT10,
                              Expanded(
                                child: PrimaryButton_Widget(
                                  text: 'Save',
                                  onPressed: () {
                                    // Add your save logic here
                                    Navigator.of(context)
                                        .pop(); // Close the dialog
                                    // Optionally show a success message
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                          content: Text(
                                              "Changes saved successfully!")),
                                    );
                                    back(context);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}


