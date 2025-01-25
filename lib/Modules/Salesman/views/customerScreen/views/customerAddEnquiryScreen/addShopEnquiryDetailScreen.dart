import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Modules/SalesManager/views/menuScreen/customerAddEnquiryScreenForSalesManager/salesDetailsScreen_salesman.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/salesDetailsScreen_salesman.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/calendarWidgets/rightCalendarTextfield_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/customizedFormField2.dart';
import 'package:riviere/Widgets/locationTextfield_Widget.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';

import '../../../../controllers/customerStatusScreenController.dart';

class Addshopenquirydetailscreen extends StatelessWidget {
  const Addshopenquirydetailscreen({super.key});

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
              title: "Shop Name",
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
                Consumer<CustomerStatusScreenController>(
                  builder: (context, value, child) {
                    return Row(
                      children: [
                        Transform.scale(
                          scale: 0.9,
                          child: Checkbox(
                            value: value.isSaleExistingCustomer,
                            onChanged: (bool? value1) {
                              value.toggleSaleExistingCustomer(value1!);
                              print("existing customer checkbox pressed");
                            },
                            // shape: RoundedRectangleBorder(
                            //   borderRadius: BorderRadius.circular(
                            //       4.0), // Optional, for rounded edges
                            // ),
                            shape: CircleBorder(),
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
              title: "Shop Mobile Number",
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
                        value: value.isSaleSameAsMobile,
                        onChanged: (bool? value1) {
                          value.toggleSaleSameAsMobile(value1!);
                        },
                        // shape: RoundedRectangleBorder(
                        //   borderRadius: BorderRadius.circular(
                        //       4.0), // Optional, for rounded edges
                        // ),
                        shape: CircleBorder(),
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
            const SizedBox(
              height: 10,
            ),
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
                  return 'Please enter your name';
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
                  return 'Please enter your name';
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
                'Building Name',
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
                          alignment: const Alignment(-0.75, 0),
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
                    title: "  Rout",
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

            // Container(
            //   padding: const EdgeInsets.only(
            //     left: 16.0,
            //   ),
            //   height: height / 18.7,
            //   width: width / 1,
            //   decoration: BoxDecoration(
            //     borderRadius: BorderRadius.circular(14),
            //     color: whiteFFFF,
            //   ),
            //   child: Row(
            //     //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            //     children: [
            //       Row(
            //         children: [
            //           Icon(
            //             Icons.do_not_disturb_on,
            //             color: Colors.red,
            //             size: width / 25,
            //           ),
            //           const SizedBox(width: 5),
            //           Text_Widget(text: 'Do Not Disturb', fontSize: font12)
            //         ],
            //       ),
            //       const Spacer(),
            //       EnableSwitch_Widget(),
            //     ],
            //   ),
            // ),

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
            Consumer<CustomerStatusScreenController>(
              builder: (context, cValue, child) {
                return Container(
                  padding: const EdgeInsets.only(
                    left: 12,
                  ),
                  height: height / 18.7,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: whiteFFFF,
                  ),
                  child: Center(
                    child: TextField(
                      onTap: () {
                        cValue.pickshopDate(context); // Call pickEnquiryDate when tapped
                      },
                      keyboardType: const TextInputType.numberWithOptions(),
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: font14,
                          color: black0000,
                        ),
                      ),
                      controller: cValue.shopTextEditingController,
                      readOnly: true,
                      decoration: InputDecoration(
                        hintText: cValue.shopSelectedDate.isEmpty
                            ? ""
                            : cValue.shopSelectedDate, // Show selected date or label if empty
                        focusedBorder: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        suffixIcon: IconButton(
                          icon: Icon(
                            Icons.calendar_month_outlined,
                            color: blue3F9D,
                          ),
                          onPressed: () {
                            cValue.pickshopDate(context); // Open the date picker
                          },
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            // Container(
            //     padding: const EdgeInsets.only(left: 12, top: 2),
            //     height: height / 18.7,
            //     width: double.infinity,
            //     decoration: BoxDecoration(
            //       borderRadius: BorderRadius.circular(14),
            //       color: whiteFFFF,
            //     ),
            //     child: const CalendarTextfield_Widget()),

            TextFormField_Widget(
              title: "Remarks",
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Route';
                }
                return null;
              },
            ),

            SizedBox(height: 10),
          ],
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
        sizedBoxHT10,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
                child: SecondaryButton_Widget(
                    text: 'Save as Enquiry',
                    onPressed: () {
                      Navigator.pop(context);
                    })),
            sizedBoxWT10,
            Expanded(
              child: PrimaryButton_Widget(
                text: 'Continue',
                onPressed: () {

                  callNext( SalesDetailsScreen_salesman(), context);
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}

///old code
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
//
// import 'package:riviere/Constants/fontSize.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerAddEnquiryScreen/salesDetailsScreen_salesman.dart';
// import 'package:riviere/Providers/MainProvider.dart';
// import 'package:riviere/Widgets/calendarTextfield_Widget.dart';
// import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';
// import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
// import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
//
// import 'package:riviere/Widgets/textformfieldWidgets/customizedFormField2.dart';
//
// import 'package:riviere/Widgets/locationTextfield_Widget.dart';
// import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
//
// class Addshopenquirydetailscreen extends StatefulWidget {
//   Addshopenquirydetailscreen({super.key});
//
//   @override
//   State<Addshopenquirydetailscreen> createState() =>
//       _AddshopenquirydetailscreenState();
// }
//
// class _AddshopenquirydetailscreenState
//     extends State<Addshopenquirydetailscreen> {
//   bool isSameAsMobile = false;
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         const SizedBox(
//           height: 22,
//         ),
//         TextFormField_Widget(
//           title: "Shop Name",
//           validator: (value) {
//             if (value == null || value.isEmpty) {
//               return 'Please enter your name';
//             }
//             return null;
//           },
//         ),
//
//         TextFormField_Widget(
//           title: "Shop Phone Number",
//           keyboardType: TextInputType.phone,
//           inputFormatters: [
//             FilteringTextInputFormatter.digitsOnly,
//             LengthLimitingTextInputFormatter(10),
//           ],
//           validator: (value) {
//             if (value == null || value.isEmpty) {
//               return 'Please enter your phone number';
//             } else if (value.length != 10) {
//               return 'Phone number must be 10 digits long';
//             }
//             return null;
//           },
//         ),
//
//         Consumer<MainProvider>(
//           builder: (context, value, child) {
//             return Row(
//               children: [
//                 Transform.scale(
//                   scale: 0.9,
//                   child: Radio(
//                     value: true,
//                     fillColor: WidgetStateProperty.resolveWith(
//                       (states) {
//                         if (states.contains(WidgetState.selected)) {
//                           return blue3F9D;
//                         }
//                         return grey9F9F;
//                       },
//                     ),
//                     groupValue: value.isSameAsMobile,
//                     onChanged: (bool? value1) {
//                       value.toggleSameAsMobile(value1!);
//                     },
//                   ),
//                 ),
//                 Text('WhatsApp number same as above',
//                     style: GoogleFonts.poppins(
//                         textStyle: TextStyle(
//                       color: black0000,
//                       fontWeight: wt500,
//                       fontSize: font10,
//                     ))),
//               ],
//             );
//           },
//         ),
//         Consumer<MainProvider>(builder: (context, value, child) {
//           return TextFormField_Widget(
//             title: "WhatsApp Number",
//             keyboardType: TextInputType.phone,
//             inputFormatters: [
//               FilteringTextInputFormatter.digitsOnly,
//               LengthLimitingTextInputFormatter(10),
//             ],
//             validator: (value) {
//               if (value == null || value.isEmpty) {
//                 return 'Please enter your phone number';
//               } else if (value.length != 10) {
//                 return 'Phone number must be 10 digits long';
//               }
//               return null;
//             },
//           );
//         }),
//         const SizedBox(
//           height: 10,
//         ),
//         TextFormField_Widget(
//           title: "Email",
//           keyboardType: TextInputType.emailAddress,
//           validator: (value) {
//             if (value == null || value.isEmpty) {
//               return 'Please enter your email';
//             } else if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
//               return 'Please enter a valid email';
//             }
//             return null;
//           },
//         ),
//         const SizedBox(
//           height: 10,
//         ),
//         TextFormField_Widget(
//           title: "Authority Name",
//           validator: (value) {
//             if (value == null || value.isEmpty) {
//               return 'Please enter your name';
//             }
//             return null;
//           },
//         ),
//         const SizedBox(
//           height: 10,
//         ),
//         TextFormField_Widget(
//           title: "Designation",
//           validator: (value) {
//             if (value == null || value.isEmpty) {
//               return 'Please enter your name';
//             }
//             return null;
//           },
//         ),
//         const SizedBox(
//           height: 10,
//         ),
//         TextFormField_Widget(
//           title: "Mobile Number",
//           keyboardType: TextInputType.phone,
//           inputFormatters: [
//             FilteringTextInputFormatter.digitsOnly,
//             LengthLimitingTextInputFormatter(10),
//           ],
//           validator: (value) {
//             if (value == null || value.isEmpty) {
//               return 'Please enter your phone number';
//             } else if (value.length != 10) {
//               return 'Phone number must be 10 digits long';
//             }
//             return null;
//           },
//         ),
//         const SizedBox(
//           height: 10,
//         ),
//         Align(
//           alignment: const Alignment(-0.88, 0),
//           child: Text(
//             "Location",
//             style: GoogleFonts.poppins(
//                 textStyle: TextStyle(
//                     color: grey5454, fontSize: font13, fontWeight: wt400)),
//           ),
//         ),
//         const SizedBox(
//           height: 2,
//         ),
//         Container(
//             padding: const EdgeInsets.only(left: 12, top: 2),
//             height: height / 18.7,
//             width: double.infinity,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(14),
//               color: whiteFFFF,
//             ),
//             child: const LocationTextfield_Widget()),
//
//         TextFormField_Widget(
//           title: "Street Name ",
//           validator: (value) {
//             if (value == null || value.isEmpty) {
//               return 'Please enter your Street name';
//             }
//             return null;
//           },
//         ),
//
//         TextFormField_Widget(
//           title: "Main Road",
//           validator: (value) {
//             if (value == null || value.isEmpty) {
//               return 'Please enter your Main Road name';
//             }
//             return null;
//           },
//         ),
//
//         TextFormField_Widget(
//           title: "Landmark",
//           validator: (value) {
//             if (value == null || value.isEmpty) {
//               return 'Please enter your Landmark';
//             }
//             return null;
//           },
//         ),
//
//         const SizedBox(
//           height: 10,
//         ),
//
//         Align(
//           alignment: const Alignment(-0.88, 0),
//           child: Text(
//             'Building Name',
//             style: GoogleFonts.poppins(
//                 textStyle: TextStyle(
//                     color: grey5454, fontSize: font13, fontWeight: wt400)),
//           ),
//         ),
//         const SizedBox(
//           height: 2,
//         ),
//
//         Container(
//           //height: height / 18.7,
//           width: width,
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(14),
//             color: whiteFFFF,
//           ),
//           child: const DropDownButton_Widget(
//             items: ['building A', 'building B', 'building C'],
//             // hint:'Building Name' ,
//           ),
//         ),
//
//         // TextFormField_Widget(
//         //   title: "Building Name",
//         //   validator: (value) {
//         //     if (value == null || value.isEmpty) {
//         //       return 'Please enter your Building name';
//         //     }
//         //     return null;
//         //   },
//         // ),
//
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             TextFormField2_Widget(
//               title: "Region",
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Please enter your Region';
//                 }
//                 return null;
//               },
//             ),
//             TextFormField2_Widget(
//               title: "Route",
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Please enter your Route';
//                 }
//                 return null;
//               },
//             ),
//           ],
//         ),
//
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             TextFormField2_Widget(
//               title: "Delivery Day",
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Please enter your Region';
//                 }
//                 return null;
//               },
//             ),
//             TextFormField2_Widget(
//               title: "Building Number",
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Please enter your Route';
//                 }
//                 return null;
//               },
//             ),
//           ],
//         ),
//
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             TextFormField2_Widget(
//               title: "Floor",
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Please enter your Region';
//                 }
//                 return null;
//               },
//             ),
//             TextFormField2_Widget(
//               title: "Room Number",
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Please enter your Route';
//                 }
//                 return null;
//               },
//             ),
//           ],
//         ),
//
//         const SizedBox(
//           height: 34,
//         ),
//         Align(
//           alignment: const Alignment(-0.88, 0),
//           child: Text(
//             "Current Supplier",
//             style: GoogleFonts.poppins(
//                 textStyle: TextStyle(
//                     color: grey5454, fontSize: font13, fontWeight: wt400)),
//           ),
//         ),
//         const SizedBox(
//           height: 2,
//         ),
//
//         Container(
//           // height: height / 18.7,
//           width: width / 1,
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(14),
//             color: whiteFFFF,
//           ),
//           child: const DropDownButton_Widget(
//             items: ['Rainbow Water LLC', 'B', 'C'],
//             // hint:'Rainbow Water LLC' ,
//           ),
//         ),
//
//         TextFormField_Widget(
//           title: "Current Weekly Consumption",
//           keyboardType: TextInputType.phone,
//           inputFormatters: [
//             FilteringTextInputFormatter.digitsOnly,
//             LengthLimitingTextInputFormatter(20),
//           ],
//           validator: (value) {
//             if (value == null || value.isEmpty) {
//               return 'Please enter your Route';
//             }
//             return null;
//           },
//         ),
//
//         const SizedBox(
//           height: 24,
//         ),
//
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             TextFormField2_Widget(
//               title: "Weekly Consumption ",
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Please enter your Region';
//                 }
//                 return null;
//               },
//             ),
//             TextFormField2_Widget(
//               title: "Bottle Prize",
//               validator: (value) {
//                 if (value == null || value.isEmpty) {
//                   return 'Please enter your Route';
//                 }
//                 return null;
//               },
//             ),
//           ],
//         ),
//
//         TextFormField_Widget(
//           title: "Number of Dispenser ",
//           keyboardType: TextInputType.phone,
//           inputFormatters: [
//             FilteringTextInputFormatter.digitsOnly,
//             LengthLimitingTextInputFormatter(20),
//           ],
//           validator: (value) {
//             if (value == null || value.isEmpty) {
//               return 'Please enter your Route';
//             }
//             return null;
//           },
//         ),
//
//         const SizedBox(height: 10),
//
//         // Container(
//         //   padding: const EdgeInsets.only(
//         //     left: 16.0,
//         //   ),
//         //   height: height / 18.7,
//         //   width: width / 1,
//         //   decoration: BoxDecoration(
//         //     borderRadius: BorderRadius.circular(14),
//         //     color: whiteFFFF,
//         //   ),
//         //   child: Row(
//         //     //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         //     children: [
//         //       Row(
//         //         children: [
//         //           Icon(
//         //             Icons.do_not_disturb_on,
//         //             color: Colors.red,
//         //             size: width / 25,
//         //           ),
//         //           const SizedBox(width: 5),
//         //           Text_Widget(text: 'Do Not Disturb', fontSize: font12)
//         //         ],
//         //       ),
//         //       const Spacer(),
//         //       EnableSwitch_Widget(),
//         //     ],
//         //   ),
//         // ),
//
//         const SizedBox(
//           height: 10,
//         ),
//         Align(
//           alignment: const Alignment(-0.88, 0),
//           child: Text(
//             "Follow Up Date",
//             style: GoogleFonts.poppins(
//                 textStyle: TextStyle(
//                     color: grey5454, fontSize: font13, fontWeight: wt400)),
//           ),
//         ),
//         const SizedBox(
//           height: 2,
//         ),
//         Container(
//             padding: const EdgeInsets.only(left: 12, top: 2),
//             height: height / 18.7,
//             width: double.infinity,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(14),
//               color: whiteFFFF,
//             ),
//             child: const CalendarTextfield_Widget()),
//
//         TextFormField_Widget(
//           title: "Remarks",
//           validator: (value) {
//             if (value == null || value.isEmpty) {
//               return 'Please enter your Route';
//             }
//             return null;
//           },
//         ),
//
//         SizedBox(
//           height: height / 25,
//         ),
//
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Expanded(
//                 child: SecondaryButton_Widget(
//                     text: 'Save as Enquiry',
//                     onPressed: () {
//                       Navigator.pop(context);
//                     })),
//             sizedBoxWT10,
//             Expanded(
//               child: PrimaryButton_Widget(
//                 text: 'Next',
//                 onPressed: () {
//                   Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (context) => SalesDetailsScreen_salesman(),
//                       ));
//                 },
//               ),
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }
