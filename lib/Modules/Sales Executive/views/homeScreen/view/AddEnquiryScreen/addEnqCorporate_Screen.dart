import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/New%20Customer/CustomAutoComplete_GM.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveHomeScreenProvider.dart';
import 'package:riviere/Widgets/enableSwitch_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/customizedFormField2.dart';
import 'package:riviere/Widgets/locationTextfield_Widget.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../../Widgets/calendarTextfield_Widget.dart';
import '../../../../../SalesManager/Widgets/custom_autocomplete_search.dart';

class AddEnquiryCorporate_Screen extends StatelessWidget {
  const AddEnquiryCorporate_Screen({super.key});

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
            const SizedBox(
              height: 22,
            ),
            TextFormField_Widget(
              showMandatoryIcon: true,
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
                Consumer<SalesExecutiveHomeScreenProvider>(
                  builder: (context, value, child) {
                    return Row(
                      children: [
                        Transform.scale(
                          scale: 0.9,
                          child: Checkbox(
                            value: value.isCorporateExistingCustomer,
                            onChanged: (bool? value1) {
                              value.cororateExistingCustomer(value1!);
                            },
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                  4.0), // Optional, for rounded edges
                            ),
                            activeColor: blue3F9D, // Color when selected
                            checkColor: Colors.white,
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
              showMandatoryIcon: true,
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
            Consumer<SalesExecutiveHomeScreenProvider>(
              builder: (context, value, child) {
                return Row(
                  children: [
                    Transform.scale(
                      scale: 0.9,
                      child: Checkbox(
                        value: value.isSameAsCorporateMobile,
                        onChanged: (bool? value1) {
                          value.toggleCorporateSameAsMobile(value1!);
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
                showMandatoryIcon: true,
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
              showMandatoryIcon: true,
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
              showMandatoryIcon: true,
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
              showMandatoryIcon: true,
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
              showMandatoryIcon: true,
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
            Padding(
              padding: const EdgeInsets.only(left: 16.0),
              child: Row(
                children: [
                  Text(
                    "Location",
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            color: grey5454,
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
              showMandatoryIcon: true,
              title: "Street Name ",
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Street name';
                }
                return null;
              },
            ),
            TextFormField_Widget(
              showMandatoryIcon: true,
              title: "Main Road",
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Main Road name';
                }
                return null;
              },
            ),

            TextFormField_Widget(
              showMandatoryIcon: true,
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

            Padding(
              padding: const EdgeInsets.only(left: 16.0),
              child: Row(
                children: [
                  Text(
                    "Building Name",
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            color: grey5454,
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
            CustomAutocomplete_GM(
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

            // TextFormField_Widget(
            //   title: "Building Name",
            //   validator: (value) {
            //     if (value == null || value.isEmpty) {
            //       return 'Please enter your Building name';
            //     }
            //     return null;
            //   },
            // ),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //   children: [
            //     Expanded(
            //         child: Column(
            //       children: [
            //         TextFormField2_Widget(
            //           title: "Region",
            //           controller: TextEditingController(
            //               text: "Dubai"), // set a predefined value
            //           enabled: false, // makes the TextFormField non-editable
            //           validator: (value) {
            //             // Optionally, if you still want a validator, but it will not be used since it's read-only
            //             if (value == null || value.isEmpty) {
            //               return 'Please enter your Region';
            //             }
            //             return null;
            //           },
            //         ),
            //       ],
            //     )),
            //     sizedBoxWT10,
            //     Expanded(
            //       child: TextFormField2_Widget(
            //         title: "Route",
            //         controller: TextEditingController(
            //             text: "44"), // set a predefined value
            //         enabled: false, // makes the TextFormField non-editable
            //         validator: (value) {
            //           // Optionally, if you still want a validator, but it will not be used since it's read-only
            //           if (value == null || value.isEmpty) {
            //             return 'Please enter your Region';
            //           }
            //           return null;
            //         },
            //       ),
            //     ),
            //     // TextFormField2_Widget(
            //     //   title: "Route",
            //     //   validator: (value) {
            //     //     if (value == null || value.isEmpty) {
            //     //       return 'Please enter your Route';
            //     //     }
            //     //     return null;
            //     //   },
            //     // ),
            //   ],
            // ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: TextFormField2_Widget(
                    showMandatoryIcon: true,
                    title: "Building Number",
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your Route';
                      }
                      return null;
                    },
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Delivery Day",
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  color: grey5454,
                                  fontSize: font13,
                                  fontWeight: wt400)),
                        ),
                        sizedBoxHT10,
                        Text(
                          'Monday',
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  color: black0000,
                                  fontSize: font13,
                                  fontWeight: wt400)),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: TextFormField2_Widget(
                    showMandatoryIcon: true,
                    title: "Floor",
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your Region';
                      }
                      return null;
                    },
                  ),
                ),
                Expanded(
                  child: TextFormField2_Widget(
                    showMandatoryIcon: true,
                    title: "Room Number",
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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: TextFormField2_Widget(
                    showMandatoryIcon: true,
                    title: "Required Bottles",
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter Bottle Count';
                      }
                      return null;
                    },
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Bottle Prize",
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  color: grey5454,
                                  fontSize: font13,
                                  fontWeight: wt400)),
                        ),
                        sizedBoxHT10,
                        Text(
                          '6.5 AED',
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  color: black0000,
                                  fontSize: font13,
                                  fontWeight: wt400)),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),

            TextFormField_Widget(
              showMandatoryIcon: true,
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
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 16.0),
                        child: Row(
                          children: [
                            Text(
                              "Payment Mode",
                              style: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                      color: grey5454,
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
                    ],
                  ),
                ),
                sizedBoxWT10,
                Expanded(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 16.0),
                        child: Row(
                          children: [
                            Text(
                              "Payment Term",
                              style: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                      color: grey5454,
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
                      Container(
                        //height: 40,
                        width: width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: whiteFFFF,
                        ),
                        child: const DropDownButton_Widget(
                          items: ['6 month', '7 month', '8 month'],
                          // hint:'Building Name' ,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 10,
            ),
            TextFormField_Widget(
              showMandatoryIcon: true,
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

            const SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 16.0),
              child: Row(
                children: [
                  Text(
                    "Follow Up Date",
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            color: grey5454,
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
            Container(
                padding: const EdgeInsets.only(left: 12, top: 2),
                height: height / 18.7,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: const CalendarTextfield_Widget()),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.only(
                left: 16.0,
              ),
              height: height / 18.7,
              width: width / 1,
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
                        Icons.do_not_disturb_on,
                        color: Colors.red,
                        size: width / 24,
                      ),
                      const SizedBox(width: 5),
                      Text_Widget(text: 'Do Not Disturb', fontSize: font12)
                    ],
                  ),
                  const Spacer(),
                  EnableSwitch_Widget(),
                ],
              ),
            ),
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
              CustomAutocomplete_GM(
                showTitle: false,
                borderRadius: 15,
                title: '',
                hintTextSize: 14,
                hintText: 'Current Supplier',
                options: [
                  "Ahlan Pure Drinking Water Company LLC",
                  "Al Ain Mineral Water Bottling Factory",
                  "Al Amtar Fresh Water LLC",
                  "Al Fajer Pure Drinking Water",
                  "Al Fajer Pure Drinking Water",
                  "Dubai Water Filling Station",
                  "Emirates Natural Drinking Water",
                ],
                onSelected: (String value) {},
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
        sizedBoxHT10,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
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
      ],
    );
  }
}
