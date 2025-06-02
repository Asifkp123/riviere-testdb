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
import '../../General Manager(Web)/Views/Sales/New Customer/CustomAutoComplete_GM.dart';
import 'package:riviere/Modules/Salesman/controllers/customerDetailScreenController.dart';

// residence
class EditCustomerResidence_Screen_SalseMen extends StatelessWidget {
  EditCustomerResidence_Screen_SalseMen({super.key});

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
              star: true,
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
              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Consumer<CustomerDetailsProvider>(
                    builder: (context, value, child) {
                  return Row(
                    children: [
                      Transform.scale(
                        scale: 1.1,
                        child: Checkbox(
                          value: value.isBachelor,
                          onChanged: (bool? value1) {
                            value.toggleBachelor(value1!);
                          },
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(13),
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
                SizedBox(
                  width: 34.56,
                ),
                Consumer<CustomerDetailsProvider>(
                    builder: (context, value, child) {
                  return Row(
                    children: [
                      Transform.scale(
                        scale: 1.1,
                        child: Checkbox(
                          value: value.isExistingCustomerSalesMen,
                          onChanged: (bool? value1) {
                            value.existingCustomerSalseMen(value1!);
                          },
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(13),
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
            Consumer<CustomerDetailsProvider>(
                builder: (context, value, child) {
              return Row(
                children: [
                  Transform.scale(
                    scale: 1.1,
                    child: Checkbox(
                      value: value.isSameAsMobileSalesMen,
                      onChanged: (bool? value1) {
                        value.toggleSameAsMobileSalesMen(value1!);
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13),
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
                star: true,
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Text(
                    "Location",
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            color: grey9B9B,
                            fontSize: font13,
                            fontWeight: wt400)),
                  ),
                  Text(
                    "    *",
                    style: TextStyle(color: Colors.red, fontSize: 16),
                  )
                ],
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
                child:  LocationTextfield_Widget( validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select Building Location';
                  }
                  return null;
                },)),
            TextFormField_Widget(
              star: true,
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
              star: true,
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
              star: true,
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
            Padding(
              padding: const EdgeInsets.only(left: 16.0),
              child: Row(
                children: [
                  Text(
                    "Building Name",
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            color: grey9B9B,
                            fontSize: font13,
                            fontWeight: wt400)),
                  ),
                  sizedBoxWT3,
                  Text(
                    ' *',
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            color: red04700,
                            fontSize: font13,
                            fontWeight: wt400)),
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 2,
            ),
            CustomAutocomplete_Customer(
              showTitle: false,
              borderRadius: 15,
              title: '',
              hintTextSize: 14,
              hintText: 'Select a Building',
              options: [
                'Burj Khalifa',
                'Burj Al Arab',
                'Sheikh Zayed Grand Mosque',
                'Emirates Palace',
                'Museum of the Future',
                'Dubai Mall',
                'Jumeirah Emirates Towers',
                'Cayan Tower',
                'Dubai Opera'
              ],
              onSelected: (String value) {},
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextFormField2_Widget(
                  star: true,
                  readOnly: true,
                  title: "Building Number",
                  controller: buildingNumberController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Building Number';
                    }
                    return null;
                  },
                ),
                TextFormField2_WidgetTransPar(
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
                  star: true,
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
                  star: true,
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
                  star: true,
                  title: "Required Bottles",
                  controller: requiredBottlesController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Bottle Count';
                    }
                    return null;
                  },
                ),
                TextFormField2_WidgetTransPar(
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
              star: true,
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
                        color: grey9B9B, fontSize: font13, fontWeight: wt400)),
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

            // do not Button..............
            sizedBoxHT15,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 2),
              child: Container(
                padding: EdgeInsets.only(
                  left: 16.0,
                ),
                height: height / 18.7,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: Row(
                  //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.do_disturb_on_rounded,
                          color: Colors.red,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Text_Widget(
                          text: 'Do not disturb',
                          fontSize: font12,
                        )
                      ],
                    ),
                    const Spacer(),
                    EnableSwitch_Widget1(),
                  ],
                ),
              ),
            ),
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
          width: width,
          padding: EdgeInsets.all(14),
          color: Color.fromARGB(255, 230, 247, 255),
          child: Column(
            children: [
              const SizedBox(height: 2),
              Padding(
                padding: const EdgeInsets.only(left: 16.0),
                child: Row(
                  children: [
                    Text(
                      "Current Supplaier",
                      style: GoogleFonts.poppins(
                          textStyle: TextStyle(
                              color: grey9B9B,
                              fontSize: font13,
                              fontWeight: wt400)),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 2,
              ),
              CustomAutocomplete_Customer(
                showTitle: false,
                borderRadius: 15,
                title: '',
                hintTextSize: 14,
                hintText: 'Select a Supplier ',
                options: [
                  'Burj Khalifa',
                  'Burj Al Arab',
                  'Sheikh Zayed Grand Mosque',
                  'Emirates Palace',
                  'Museum of the Future',
                  'Dubai Mall',
                  'Jumeirah Emirates Towers',
                  'Cayan Tower',
                  'Dubai Opera'
                ],
                onSelected: (String value) {},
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
        sizedBoxHT20,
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
class EditCustomerWatchman_Screen_SalseMen extends StatelessWidget {
  EditCustomerWatchman_Screen_SalseMen({super.key});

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
              star: true,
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
                Consumer<CustomerDetailsProvider>(
                    builder: (context, value, child) {
                  return Row(
                    children: [
                      Transform.scale(
                        scale: 1.1,
                        child: Checkbox(
                          value: value.isExistingCustomerSalesMen,
                          onChanged: (bool? value1) {
                            value.existingCustomerSalseMen(value1!);
                          },
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(13.0),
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
              star: true,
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
            Consumer<CustomerDetailsProvider>(
                builder: (context, value, child) {
              return Row(
                children: [
                  Transform.scale(
                    scale: 1.1,
                    child: Checkbox(
                      value: value.isSameAsMobileSalesMen,
                      onChanged: (bool? value1) {
                        value.toggleSameAsMobileSalesMen(value1!);
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13.0),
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Text(
                    "Location",
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            color: grey9B9B,
                            fontSize: font13,
                            fontWeight: wt400)),
                  ),
                  Text(
                    "    *",
                    style: TextStyle(color: Colors.red, fontSize: 16),
                  )
                ],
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
                child:  LocationTextfield_Widget( validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select Building Location';
                  }
                  return null;
                },)),
            TextFormField_Widget(
              star: true,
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
              star: true,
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
              star: true,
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
            Padding(
              padding: const EdgeInsets.only(left: 16.0),
              child: Row(
                children: [
                  Text(
                    "Building Name",
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            color: grey9B9B,
                            fontSize: font13,
                            fontWeight: wt400)),
                  ),
                  sizedBoxWT3,
                  Text(
                    ' *',
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            color: red04700,
                            fontSize: font13,
                            fontWeight: wt400)),
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 2,
            ),
            CustomAutocomplete_Customer(
              showTitle: false,
              borderRadius: 15,
              title: '',
              hintTextSize: 14,
              hintText: 'Select a Building',
              options: [
                'Burj Khalifa',
                'Burj Al Arab',
                'Sheikh Zayed Grand Mosque',
                'Emirates Palace',
                'Museum of the Future',
                'Dubai Mall',
                'Jumeirah Emirates Towers',
                'Cayan Tower',
                'Dubai Opera'
              ],
              onSelected: (String value) {},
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
                  star: true,
                  readOnly: true,
                  title: "Building Number",
                  controller: buildingNumberController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Building Number';
                    }
                    return null;
                  },
                ),
                TextFormField2_WidgetTransPar(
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
                  star: true,
                  title: "Floor",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Floor';
                    }
                    return null;
                  },
                ),
                TextFormField2_Widget(
                  star: true,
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
                  star: true,
                  title: "Required Bottles",
                  controller: requiredBottlesController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Bottle Count';
                    }
                    return null;
                  },
                ),
                TextFormField2_WidgetTransPar(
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
              star: true,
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
                        color: grey9B9B, fontSize: font13, fontWeight: wt400)),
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

            // do not botton
            sizedBoxHT15,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 2),
              child: Container(
                padding: EdgeInsets.only(
                  left: 16.0,
                ),
                height: height / 18.7,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: Row(
                  //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.do_disturb_on_rounded,
                          color: Colors.red,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Text_Widget(
                          text: 'Do not disturb',
                          fontSize: font12,
                        )
                      ],
                    ),
                    const Spacer(),
                    EnableSwitch_Widget1(),
                  ],
                ),
              ),
            ),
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
          width: width,
          padding: EdgeInsets.all(14),
          color: Color.fromARGB(255, 230, 247, 255),
          child: Column(
            children: [
              const SizedBox(height: 2),
              Padding(
                padding: const EdgeInsets.only(left: 16.0),
                child: Row(
                  children: [
                    Text(
                      "Current Supplaier",
                      style: GoogleFonts.poppins(
                          textStyle: TextStyle(
                              color: grey9B9B,
                              fontSize: font13,
                              fontWeight: wt400)),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 2,
              ),
              CustomAutocomplete_Customer(
                showTitle: false,
                borderRadius: 15,
                title: '',
                hintTextSize: 14,
                hintText: 'Select a Supplier ',
                options: [
                  'Burj Khalifa',
                  'Burj Al Arab',
                  'Sheikh Zayed Grand Mosque',
                  'Emirates Palace',
                  'Museum of the Future',
                  'Dubai Mall',
                  'Jumeirah Emirates Towers',
                  'Cayan Tower',
                  'Dubai Opera'
                ],
                onSelected: (String value) {},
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
        sizedBoxHT20,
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
class EditCustomerCorporate_Screen_SalseMen extends StatelessWidget {
  EditCustomerCorporate_Screen_SalseMen({super.key});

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
              star: true,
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
                Consumer<CustomerDetailsProvider>(
                  builder: (context, value, child) {
                    return Row(
                      children: [
                        Transform.scale(
                          scale: 1.1,
                          child: Checkbox(
                            value: value.isExistingCustomerSalesMen,
                            onChanged: (bool? value1) {
                              value.existingCustomerSalseMen(value1!);
                            },
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(13.0),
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
              star: true,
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
            Consumer<CustomerDetailsProvider>(
              builder: (context, value, child) {
                return Row(
                  children: [
                    Transform.scale(
                      scale: 1.1,
                      child: Checkbox(
                        value: value.isSameAsMobileSalesMen,
                        onChanged: (bool? value1) {
                          value.toggleSameAsMobileSalesMen(value1!);
                        },
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(13.0),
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
            Row(
              children: [
                Text(
                  "Location",
                  style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                          color: grey9B9B,
                          fontSize: font13,
                          fontWeight: wt400)),
                ),
                Text(
                  "   *",
                  style: TextStyle(color: Colors.red, fontSize: 16),
                )
              ],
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
                child:  LocationTextfield_Widget( validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select Building Location';
                  }
                  return null;
                },)),
            TextFormField_Widget(
              star: true,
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
              star: true,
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
            Padding(
              padding: const EdgeInsets.only(left: 16.0),
              child: Row(
                children: [
                  Text(
                    "Building Name",
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            color: grey9B9B,
                            fontSize: font13,
                            fontWeight: wt400)),
                  ),
                  sizedBoxWT3,
                  Text(
                    ' *',
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            color: red04700,
                            fontSize: font13,
                            fontWeight: wt400)),
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 2,
            ),
            CustomAutocomplete_Customer(
              showTitle: false,
              borderRadius: 15,
              title: '',
              hintTextSize: 14,
              hintText: 'Select a Building',
              options: [
                'Burj Khalifa',
                'Burj Al Arab',
                'Sheikh Zayed Grand Mosque',
                'Emirates Palace',
                'Museum of the Future',
                'Dubai Mall',
                'Jumeirah Emirates Towers',
                'Cayan Tower',
                'Dubai Opera'
              ],
              onSelected: (String value) {},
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
                  star: true,
                  title: "Building Number",
                  readOnly: true,
                  controller: buildingNumberController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Building Number';
                    }
                    return null;
                  },
                ),
                TextFormField2_WidgetTransPar(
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
                  star: true,
                  title: "Floor",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Floor';
                    }
                    return null;
                  },
                ),
                TextFormField2_Widget(
                  star: true,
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
                  star: true,
                  title: "Required Bottles",
                  controller: requiredBottlesController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter Bottle Count';
                    }
                    return null;
                  },
                ),
                TextFormField2_WidgetTransPar(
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
                        color: grey9B9B, fontSize: font13, fontWeight: wt400)),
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
                        color: grey9B9B, fontSize: font13, fontWeight: wt400)),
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
              star: true,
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Text(
                    "Follow Up Date",
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            color: grey9B9B,
                            fontSize: font13,
                            fontWeight: wt400)),
                  ),
                  Text(
                    "   *",
                    style: TextStyle(color: Colors.red, fontSize: 16),
                  )
                ],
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

            sizedBoxHT15,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 2),
              child: Container(
                padding: EdgeInsets.only(
                  left: 16.0,
                ),
                height: height / 18.7,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: Row(
                  //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.do_disturb_on_rounded,
                          color: Colors.red,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Text_Widget(
                          text: 'Do not disturb',
                          fontSize: font12,
                        )
                      ],
                    ),
                    const Spacer(),
                    EnableSwitch_Widget1(),
                  ],
                ),
              ),
            ),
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
          width: width,
          padding: EdgeInsets.all(14),
          color: Color.fromARGB(255, 230, 247, 255),
          child: Column(
            children: [
              const SizedBox(height: 2),
              Padding(
                padding: const EdgeInsets.only(left: 16.0),
                child: Row(
                  children: [
                    Text(
                      "Current Supplaier",
                      style: GoogleFonts.poppins(
                          textStyle: TextStyle(
                              color: grey9B9B,
                              fontSize: font13,
                              fontWeight: wt400)),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 2,
              ),
              CustomAutocomplete_Customer(
                showTitle: false,
                borderRadius: 15,
                title: '',
                hintTextSize: 14,
                hintText: 'Select a Supplier ',
                options: [
                  'Burj Khalifa',
                  'Burj Al Arab',
                  'Sheikh Zayed Grand Mosque',
                  'Emirates Palace',
                  'Museum of the Future',
                  'Dubai Mall',
                  'Jumeirah Emirates Towers',
                  'Cayan Tower',
                  'Dubai Opera'
                ],
                onSelected: (String value) {},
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
        sizedBoxHT20,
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

// shop
class EditCustomerShop_Screen_SalseMen extends StatelessWidget {
  EditCustomerShop_Screen_SalseMen({super.key});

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
              star: true,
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
                Consumer<CustomerDetailsProvider>(
                    builder: (context, value, child) {
                  return Row(
                    children: [
                      Transform.scale(
                        scale: 1.1,
                        child: Checkbox(
                          value: value.isExistingCustomerSalesMen,
                          onChanged: (bool? value1) {
                            value.existingCustomerSalseMen(value1!);
                          },
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(13.0),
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
              star: true,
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
            Consumer<CustomerDetailsProvider>(
                builder: (context, value, child) {
              return Row(
                children: [
                  Transform.scale(
                    scale: 1.1,
                    child: Checkbox(
                      value: value.isSameAsMobileSalesMen,
                      onChanged: (bool? value1) {
                        value.toggleSameAsMobileSalesMen(value1!);
                      },
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(13.0),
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Text(
                    "Location",
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            color: grey9B9B,
                            fontSize: font13,
                            fontWeight: wt400)),
                  ),
                  Text(
                    "   *",
                    style: TextStyle(color: Colors.red, fontSize: 16),
                  )
                ],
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
                child:  LocationTextfield_Widget( validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select Building Location';
                  }
                  return null;
                },)),
            TextFormField_Widget(
              star: true,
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
              star: true,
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
              star: true,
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
            Padding(
              padding: const EdgeInsets.only(left: 16.0),
              child: Row(
                children: [
                  Text(
                    "Building Name",
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            color: grey9B9B,
                            fontSize: font13,
                            fontWeight: wt400)),
                  ),
                  sizedBoxWT3,
                  Text(
                    ' *',
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            color: red04700,
                            fontSize: font13,
                            fontWeight: wt400)),
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 2,
            ),
            CustomAutocomplete_Customer(
              showTitle: false,
              borderRadius: 15,
              title: '',
              hintTextSize: 14,
              hintText: 'Select a Building',
              options: [
                'Burj Khalifa',
                'Burj Al Arab',
                'Sheikh Zayed Grand Mosque',
                'Emirates Palace',
                'Museum of the Future',
                'Dubai Mall',
                'Jumeirah Emirates Towers',
                'Cayan Tower',
                'Dubai Opera'
              ],
              onSelected: (String value) {},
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
                  star: true,
                  title: "Building Number",
                  readOnly: true,
                  controller: buildingNumberController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Building Number';
                    }
                    return null;
                  },
                ),
                TextFormField2_WidgetTransPar(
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
                  star: true,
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
                  star: true,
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
                TextFormField2_WidgetTransPar(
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
              star: true,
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
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Text(
                    "Follow Up Date",
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            color: grey9B9B,
                            fontSize: font13,
                            fontWeight: wt400)),
                  ),
                  Text(
                    "  *",
                    style: TextStyle(color: Colors.red, fontSize: 16),
                  )
                ],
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

            sizedBoxHT15,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 2),
              child: Container(
                padding: EdgeInsets.only(
                  left: 16.0,
                ),
                height: height / 18.7,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: Row(
                  //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.do_disturb_on_rounded,
                          color: Colors.red,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Text_Widget(
                          text: 'Do not disturb',
                          fontSize: font12,
                        )
                      ],
                    ),
                    const Spacer(),
                    EnableSwitch_Widget1(),
                  ],
                ),
              ),
            ),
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
          width: width,
          padding: EdgeInsets.all(14),
          color: Color.fromARGB(255, 230, 247, 255),
          child: Column(
            children: [
              const SizedBox(height: 2),
              Padding(
                padding: const EdgeInsets.only(left: 16.0),
                child: Row(
                  children: [
                    Text(
                      "Current Supplaier",
                      style: GoogleFonts.poppins(
                          textStyle: TextStyle(
                              color: grey9B9B,
                              fontSize: font13,
                              fontWeight: wt400)),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 2,
              ),
              CustomAutocomplete_Customer(
                showTitle: false,
                borderRadius: 15,
                title: '',
                hintTextSize: 14,
                hintText: 'Select a Supplier ',
                options: [
                  'Burj Khalifa',
                  'Burj Al Arab',
                  'Sheikh Zayed Grand Mosque',
                  'Emirates Palace',
                  'Museum of the Future',
                  'Dubai Mall',
                  'Jumeirah Emirates Towers',
                  'Cayan Tower',
                  'Dubai Opera'
                ],
                onSelected: (String value) {},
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
        sizedBoxHT20,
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

class TextFormField_Widget extends StatelessWidget {
  final TextEditingController? controller;
  // final String hintText;
  final String? Function(String?) validator;
  final TextInputType? keyboardType;
  final double? length;
  final String? title;
  final String? hintText;
  final Color? titleColor;
  final double? fontSize;
  final bool star;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;

  const TextFormField_Widget({
    super.key,
    this.controller,
    // required this.hintText,
    required this.validator,
    this.keyboardType,
    this.length,
    this.title,
    this.inputFormatters,
    this.onChanged,
    this.titleColor,
    this.fontSize,
    this.hintText,
    this.star = false,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.symmetric(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          Row(
            children: [
              Align(
                alignment: const Alignment(-0.88, 0),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    title!,
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            color: Color(0xff9B9B9B),
                            fontSize: font13,
                            fontWeight: wt400)),
                  ),
                ),
              ),
              if (star)
                Text(
                  ' *',
                  style: TextStyle(color: Colors.red, fontSize: 16),
                ),
            ],
          ),
          const SizedBox(
            height: 2,
          ),
          Container(
            // height: height / 18.7,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: whiteFFFF,
            ),
            child: TextFormField(
              controller: controller,
              keyboardType: keyboardType ?? TextInputType.name,
              decoration: InputDecoration(
                contentPadding:
                    EdgeInsets.symmetric(vertical: 1, horizontal: 10),
                hintText: hintText,
                hintStyle: TextStyle(
                    fontSize: font12, fontWeight: wt400, color: grey9B9B),
                // hintText: hintText,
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
              inputFormatters: inputFormatters,
              validator: validator,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}

/////
class TextFormField2_Widget extends StatelessWidget {
  final TextEditingController? controller;
  // final String hintText;
  final String? Function(String?) validator;
  final TextInputType? keyboardType;
  final double? length;
  final String title;
  final bool? enabled;
  final bool star;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;
  final bool? readOnly;


  const TextFormField2_Widget({
    super.key,
    this.controller,
    // required this.hintText,
    required this.validator,
    this.keyboardType,
    this.length,
    required this.title,
    this.enabled,
    this.inputFormatters,
    this.onChanged,
    this.star = false,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        Row(
          children: [
            const SizedBox(
              width: 14,
            ),
            Row(
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                          color: grey9B9B,
                          fontSize: font13,
                          fontWeight: wt400)),
                ),
                if (star)
                  Text(
                    '   *',
                    style: TextStyle(color: Colors.red, fontSize: 16),
                  ),
              ],
            ),
          ],
        ),
        const SizedBox(
          height: 2,
        ),
        Container(
          height: height / 18.7,
          width: length ?? width / 2.25,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: whiteFFFF,
          ),
          child: TextFormField(
            controller: controller,
            keyboardType: keyboardType ?? TextInputType.name,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.only(bottom: 10, left: 10),
              // hintText: hintText,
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
            inputFormatters: inputFormatters,
            validator: validator,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

// transparant

class TextFormField2_WidgetTransPar extends StatelessWidget {
  final TextEditingController? controller;
  // final String hintText;
  final String? Function(String?) validator;
  final TextInputType? keyboardType;
  final double? length;
  final String title;
  final bool? enabled;
  final bool star;
  final List<TextInputFormatter>? inputFormatters;
  final ValueChanged<String>? onChanged;

  const TextFormField2_WidgetTransPar({
    super.key,
    this.controller,
    // required this.hintText,
    required this.validator,
    this.keyboardType,
    this.length,
    required this.title,
    this.enabled,
    this.inputFormatters,
    this.onChanged,
    this.star = false,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 10),
        Row(
          children: [
            const SizedBox(
              width: 14,
            ),
            Row(
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                          color: grey9B9B,
                          fontSize: font13,
                          fontWeight: wt400)),
                ),
                if (star)
                  Text(
                    '   *',
                    style: TextStyle(color: Colors.red, fontSize: 16),
                  ),
              ],
            ),
          ],
        ),
        const SizedBox(
          height: 2,
        ),
        Container(
          height: height / 18.7,
          width: length ?? width / 2.25,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: Colors.transparent,
          ),
          child: TextFormField(
            readOnly: true,
            controller: controller,
            keyboardType: keyboardType ?? TextInputType.name,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.only(bottom: 10, left: 16),
              // hintText: hintText,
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
            inputFormatters: inputFormatters,
            validator: validator,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

class EnableSwitch_Widget1 extends StatefulWidget {
  const EnableSwitch_Widget1({super.key});

  @override
  _EnableSwitch_Widget1State createState() => _EnableSwitch_Widget1State();
}

class _EnableSwitch_Widget1State extends State<EnableSwitch_Widget1> {
  bool isSwitched = false; // Manage state internally

  void toggleSwitch(bool value) {
    setState(() {
      isSwitched = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: 0.5,
      child: Switch(
        value: isSwitched,
        onChanged: toggleSwitch,
        activeColor: whiteFFFF,
        inactiveThumbColor: whiteFFFF,
        inactiveTrackColor: grey9F9F,
        trackColor: WidgetStateProperty.resolveWith<Color?>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return red30000; // Color of the track when on
            }
            return grey9F9F; // Color of the track when off
          },
        ),
      ),
    );
  }
}

// AutoComplete
class CustomAutocomplete_Customer extends StatelessWidget {
  final String title;
  final String hintText;
  final double? hintTextSize;
  final Color? hintTextColor;
  final FontWeight? hintTextWeight;
  final List<String> options;
  final void Function(String) onSelected;
  final TextStyle? titleStyle;
  final TextStyle? optionStyle;
  final double borderRadius;
  final double? width;
  final double? height;
  final Color? borderColor;
  final bool showTitle;
  final bool showShadow;
  final Color? backgroundColor;

  const CustomAutocomplete_Customer({
    super.key,
    required this.title,
    required this.hintText,
    required this.options,
    required this.onSelected,
    this.titleStyle,
    this.optionStyle,
    this.borderRadius = 8.0,
    this.height,
    this.borderColor,
    this.showTitle = true,
    this.width,
    this.showShadow = false,
    this.backgroundColor,
    this.hintTextSize,
    this.hintTextColor,
    this.hintTextWeight,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showTitle) const SizedBox(height: 10),
        if (showTitle)
          Align(
            alignment: const Alignment(-0.88, 0),
            child: Text(
              title,
              style: titleStyle ??
                  GoogleFonts.poppins(
                    textStyle: TextStyle(
                      color: grey5454,
                      fontSize: font13,
                      fontWeight: wt400,
                    ),
                  ),
            ),
          ),
        if (showTitle) const SizedBox(height: 1),
        Container(
          height: height,
          width: width,
          decoration: BoxDecoration(
            color: backgroundColor ?? whiteFFFF,
            borderRadius: BorderRadius.circular(borderRadius),
            border:
                Border.all(color: borderColor ?? greyEBEB.withOpacity(0.12)),
            boxShadow: showShadow
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      offset: const Offset(0, 4),
                      blurRadius: 8,
                      spreadRadius: -1,
                    ),
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      offset: const Offset(0, 4),
                      blurRadius: 10,
                      spreadRadius: -1,
                    ),
                  ]
                : [],
          ),
          child: Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              return options
                  .where((String option) => option
                      .toLowerCase()
                      .contains(textEditingValue.text.toLowerCase()))
                  .toList();
            },
            displayStringForOption: (String option) => option,
            fieldViewBuilder: (
              BuildContext context,
              TextEditingController fieldTextEditingController,
              FocusNode fieldFocusNode,
              VoidCallback onFieldSubmitted,
            ) {
              return TextField(
                textAlign: TextAlign.left,
                focusNode: fieldFocusNode,
                controller: fieldTextEditingController,
                decoration: InputDecoration(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    borderSide:
                        BorderSide(width: 0.5, color: Colors.transparent),
                  ),
                  focusedBorder: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    borderSide:
                        BorderSide(width: 0.5, color: Colors.transparent),
                  ),
                  enabledBorder: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    borderSide:
                        BorderSide(width: 0.5, color: Colors.transparent),
                  ),
                  hintText: hintText,
                  hintStyle: TextStyle(
                    color: hintTextColor ?? Color(0xFF545454),
                    fontSize: hintTextSize ?? width / 91.42,
                    fontFamily: 'Poppins',
                    fontWeight: hintTextWeight ?? FontWeight.w400,
                  ),
                  suffixIcon: GestureDetector(
                    onTap: () {
                      fieldFocusNode.requestFocus();
                    },
                    child: const Icon(Icons.keyboard_arrow_down,
                        color: Color(0xFF545454)),
                  ),
                ),
                style: const TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  color: Color(0xFF545454),
                ),
              );
            },
            onSelected: onSelected,
            optionsViewBuilder: (
              BuildContext context,
              AutocompleteOnSelected<String> onSelected,
              Iterable<String> options,
            ) {
              return Align(
                alignment: Alignment.topLeft,
                child: Material(
                  child: Container(
                    width: MediaQuery.of(context).size.width - 30,
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListView.builder(
                      padding: const EdgeInsets.all(10.0),
                      itemCount: options.length,
                      itemBuilder: (BuildContext context, int index) {
                        final String option = options.elementAt(index);
                        return GestureDetector(
                          onTap: () {
                            onSelected(option);
                          },
                          child: Container(
                            color: Colors.white,
                            // decoration: BoxDecoration(),
                            height: 50,
                            width: MediaQuery.of(context).size.width - 30,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(option,
                                    style: optionStyle ??
                                        TextStyle(
                                          fontWeight: wt500,
                                          color: const Color(0xFF545454),
                                        )),
                                const SizedBox(height: 10),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

//payment drop down
class DropDownButton_Widget extends StatefulWidget {
  final List<String> items;
  final double? fontSize;
  final String? label;
  final Color? textColor;
  final String? title;
  final FontWeight? fontWeight;
  final String? initialValue;
  final Function(String?)? onChanged;
  final Alignment? titleAlignment;
  final TextStyle? itemStyle;
  final bool showPrefixIcon;
  final double? width;
  final Color? borderColor;
  final double? borderRadius;
  final double? height;

  const DropDownButton_Widget({
    super.key,
    required this.items,
    this.fontSize,
    this.label,
    this.title,
    this.textColor,
    this.fontWeight,
    this.initialValue,
    this.onChanged,
    this.titleAlignment,
    this.itemStyle,
    this.showPrefixIcon = false,
    this.width,
    this.borderColor,
    this.borderRadius,
    this.height,
  });

  @override
  State<DropDownButton_Widget> createState() => _DropDownButton_WidgetState();
}

class _DropDownButton_WidgetState extends State<DropDownButton_Widget> {
  String? selectedBuilding;

  @override
  void initState() {
    super.initState();
    selectedBuilding = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title != null)
          Align(
            alignment: widget.titleAlignment ?? const Alignment(-0.88, 0),
            child: Text(
              widget.title!,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  color: grey5454,
                  fontSize: font13,
                  fontWeight: wt400,
                ),
              ),
            ),
          ),
        if (widget.title != null) const SizedBox(height: 1),
        Container(
          height: widget.height ?? 45,
          width: widget.width ?? 500,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 10),
            border: Border.all(color: widget.borderColor ?? Colors.transparent),
          ),
          child: DropdownButtonFormField<String>(
            decoration: InputDecoration(
              prefixIcon: widget.showPrefixIcon
                  ? Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Image.asset('assets/icons/coupan.png', scale: 4),
                    )
                  : null,
              isDense: true, // Reduce extra padding
              hintStyle: TextStyle(
                color: grey9B9B,
                fontSize: font14,
                fontWeight: FontWeight.w400,
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              enabledBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.transparent),
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 15),
              ),
            ),
            value: selectedBuilding,
            isExpanded: true, // Ensures text and icon have space in between
            icon: const Padding(
              padding:
                  EdgeInsets.only(right: 10), // Add space between text and icon
              child: Icon(
                Icons.keyboard_arrow_down_outlined,
                color: Colors.black,
              ),
            ),
            iconSize: 24,
            style: widget.itemStyle ??
                GoogleFonts.poppins(
                  textStyle: TextStyle(color: black0000, fontSize: font12),
                ),
            onChanged: (String? newValue) {
              setState(() {
                selectedBuilding = newValue;
              });
              if (widget.onChanged != null) {
                widget.onChanged!(newValue);
              }
            },
            items: widget.items.map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                alignment: AlignmentDirectional
                    .centerStart, // Ensure left-aligned text
                child: Text(
                  value,
                  style: TextStyle(fontSize: font12),
                ),
              );
            }).toList(),
            dropdownColor: whiteFFFF,
          ),
        ),
      ],
    );
  }
}
