import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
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
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Admin(web)/controllers/admin_controllers.dart';
import '../../../../Admin(web)/controllers/databaseFuctionsController.dart';
import '../../../Widgets/custom_autocomplete_search.dart';
import '../../../Widgets/showBottomSheet/showBottomSheetSalesManager.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../homeScreen.dart/BuildingLocationMapScreen/BuildingMapScreen.dart';

class AddCorparateenquirydetailscreenSalesManager extends StatefulWidget {
  AddCorparateenquirydetailscreenSalesManager({super.key});


  @override
  State<AddCorparateenquirydetailscreenSalesManager> createState() =>
      _AddCorparateenquirydetailscreenSalesManagerState();
}
final _formKey = GlobalKey<FormState>();

class _AddCorparateenquirydetailscreenSalesManagerState
    extends State<AddCorparateenquirydetailscreenSalesManager> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<DatabaseFunctionProvider>(
        builder: (context1, provider, child) {
          return Consumer<AdminProvider>(
              builder:  (context2, admin, child) {
                return Consumer<SalesManagerMainProvider>(
                    builder:(context3, salesVal, child) {
                      return Form (
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 14.0),
                              child: Column(
                                children: [
                                  // Routes dropDown.............
                                  sizedBoxHT25,
                                  // Route name..........
                                  Consumer<SalesManagerMainProvider>(
                                    builder: (context, provider, child) {
                                      return TextFormField_Widget(
                                        controller: provider.customerRouteController,
                                        onPressed: () {
                                          showRoutesNameBottomSheetSalesManager(context);
                                        },
                                        readOnly: true,
                                        showMandatoryIcon: true,
                                        title: "Route",
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return 'Please select your Route';
                                          }
                                          return null;
                                        },
                                      );
                                    },
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  TextFormField_Widget(
                                    title: "Company Name",
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Please enter your name';
                                      }
                                      return null;
                                    },
                                    showMandatoryIcon: true,
                                    controller: salesVal.customerName,
                                  ),

                                  sizedBoxWT10,
                                  Consumer<SalesManagerMainProvider>(
                                    builder: (context, value, child) {
                                      return Row(
                                        children: [
                                          Transform.scale(
                                            scale: 1,
                                            child: Checkbox(
                                              value: value.isExistingCustomer,
                                              onChanged: (bool? value1) {
                                                value.existingCustomer(value1!);
                                              },
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(
                                                    12.0), // Optional, for rounded edges
                                              ),
                                              activeColor:
                                              blue3F9D, // Color when selected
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
                                  TextFormField_Widget(
                                    title: "Company Phone Number",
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
                                    showMandatoryIcon: true,
                                    controller: salesVal.customerCompanyPhoneNumber,
                                  ),

                                  Consumer<MainProvider>(
                                    builder: (context, value, child) {
                                      return Row(
                                        children: [
                                          Transform.scale(
                                            scale: 1,
                                            child: Checkbox(
                                              value: salesVal.isSameAsMobileTwo,
                                              onChanged: (bool? value1) {
                                                salesVal.toggleSameAsMobileTwo(value1!);
                                                if (value1) {
                                                  salesVal.customerWhatsappController.text =
                                                      salesVal
                                                          .customerCompanyPhoneNumber.text;
                                                } else {
                                                  salesVal.customerWhatsappController.clear();
                                                }
                                              },
                                              shape: RoundedRectangleBorder(
                                                borderRadius: BorderRadius.circular(
                                                    12.0), // Optional, for rounded edges
                                              ),
                                              activeColor: blue3F9D, // Color when selected
                                              checkColor:
                                              Colors.white, // Color of the checkmark
                                              side: BorderSide(
                                                  color:
                                                  grey9F9F), // Border color when unselected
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
                                      controller: salesVal.customerWhatsappController,
                                    );
                                  }),

                                  TextFormField_Widget(
                                    title: "Email",
                                    keyboardType: TextInputType.emailAddress,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Please enter your email';
                                      } else if (!RegExp(r'^[^@]+@[^@]+\.[^@]+')
                                          .hasMatch(value)) {
                                        return 'Please enter a valid email';
                                      }
                                      return null;
                                    },
                                    controller: salesVal.customerEmail,
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  TextFormField_Widget(
                                    title: "Authority Name ",
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Please enter your name';
                                      }
                                      return null;
                                    },
                                    showMandatoryIcon: true,
                                    controller: salesVal.customerAuthorityName,
                                  ),
                                  sizedBoxHT10,
                                  TextFormField_Widget(
                                    title: "Designation ",
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Please enter your Designations';
                                      }
                                      return null;
                                    },
                                    showMandatoryIcon: true,
                                    controller: salesVal.customerDesignation,
                                  ),
                                  sizedBoxHT10,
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
                                    showMandatoryIcon: true,
                                    controller: salesVal.customerMobileNumber,
                                  ),


                                  // Location Name..........
                                  Consumer<SalesManagerMainProvider>(
                                    builder: (context, provider, child) {
                                      return TextFormField_Widget(
                                        controller: provider.customerLocationController,
                                        onPressed: () {
                                          admin.getLocationsForAdmin();
                                          showLocationNameBottomSheetSalesManager(context);
                                        },
                                        readOnly: true,
                                        showMandatoryIcon: true,
                                        title: "Location ",
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return 'Please select your Location Name';
                                          }
                                          return null;
                                        },
                                      );
                                    },
                                  ),

                                  // Building name..........
                                  Consumer<SalesManagerMainProvider>(
                                    builder: (context, provider, child) {
                                      return TextFormField_Widget(
                                        controller: provider.customerBuildingNameController,
                                        onPressed: () {
                                          showBuildingNameBottomSheetSalesManager(context);
                                        },
                                        readOnly: true,
                                        showMandatoryIcon: true,
                                        title: "Building Name",
                                        validator: (value) {
                                          if (value == null || value.isEmpty) {
                                            return 'Please select your Building Name';
                                          }
                                          return null;
                                        },
                                      );
                                    },
                                  ),

                                  // 4 row section...........

                                  Consumer<SalesManagerMainProvider>(
                                      builder: (context15, provider, child) {
                                        return Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment: CrossAxisAlignment.end,
                                          children: [
                                            Expanded(
                                              child: TextFormField2_Widget(
                                                controller:
                                                provider.customerBuildingNumber,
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

                                            // day DropDown........
                                            Expanded(
                                              child: Consumer<SalesManagerMainProvider>(
                                                builder: (context, provider, child) {
                                                  return Padding(
                                                    padding: const EdgeInsets.only(left: 15),
                                                    child: TextFormField_Widget(
                                                      controller: provider
                                                          .customerDeliveryDayNameController,
                                                      onPressed: () {
                                                        showDayBottomSheetSalesManager(context);
                                                      },
                                                      readOnly: true,
                                                      showMandatoryIcon: true,
                                                      title: "Delivery Day",
                                                      validator: (value) {
                                                        if (value == null || value.isEmpty) {
                                                          return 'Please select your Delivery Day';
                                                        }
                                                        return null;
                                                      },
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                          ],
                                        );
                                      }),

                                  Consumer<SalesManagerMainProvider>(
                                      builder: (context14, value3, child) {
                                        return Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: TextFormField2_Widget(
                                                controller: value3.customerFloor,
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
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                  left: 20.0,
                                                ),
                                                child: TextFormField2_Widget(
                                                  controller: value3.customerRoomNumber,
                                                  showMandatoryIcon: true,
                                                  title: "Room Number",
                                                  validator: (value) {
                                                    if (value == null || value.isEmpty) {
                                                      return 'Please enter your Room Number';
                                                    }
                                                    return null;
                                                  },
                                                ),
                                              ),
                                            ),
                                          ],
                                        );
                                      }),

                                  // Building location selection....
                                  Padding(
                                    padding: const EdgeInsets.only(left: 16.0),
                                    child: Row(
                                      children: [
                                        Text(
                                          "Building Location",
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
                                  Consumer<SalesManagerMainProvider>(
                                      builder: (context12, provider, child) {
                                        return Container(
                                            padding: const EdgeInsets.only(left: 12, top: 2),
                                            height: height / 18.7,
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(14),
                                              color: whiteFFFF,
                                            ),
                                            child: LocationTextfield_Widget(
                                              controller:
                                              provider.customerBuildingLocationController,
                                              readOnly: true,
                                              validator: (value) {
                                                if (value == null || value.isEmpty) {
                                                  return 'Please select Building Location';
                                                }
                                                return null;
                                              },
                                              onPressed: () {
                                                callNext(DetailedMapScreenSalesManager(
                                                  onLocationPicked:
                                                      (LatLng location, String address) {
                                                    provider.pickLocationLatAndLongSalesManager(
                                                        location, address);
                                                    print('Picked Location: $address');
                                                    print(
                                                        'Coordinates: ${location.latitude}, ${location.longitude}');
                                                    Navigator.pop(context);
                                                  },
                                                ), context);
                                              },
                                            ));
                                      }),

                                  TextFormField_Widget(
                                    title: "Street Name ",
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Please enter your Street name';
                                      }
                                      return null;
                                    },
                                    showMandatoryIcon: true,
                                    controller: salesVal.customerStreetName,
                                  ),

                                  TextFormField_Widget(
                                    title: "Main Road",
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Please enter your Main Road name';
                                      }
                                      return null;
                                    },
                                    showMandatoryIcon: true,
                                    controller: salesVal.customerMainRoad,
                                  ),

                                  TextFormField_Widget(
                                    title: "Landmark",
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return 'Please enter your Landmark';
                                      }
                                      return null;
                                    },
                                    showMandatoryIcon: true,
                                    controller: salesVal.customerLandmark,
                                  ),

                                  const SizedBox(
                                    height: 10,
                                  ),

                                  //
                                  // Row(
                                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  //   children: [
                                  //     Expanded(
                                  //         child: Column(
                                  //       children: [
                                  //         sizedBoxHT10,
                                  //         Align(
                                  //           alignment: const Alignment(-0.88, 0),
                                  //           child: Text(
                                  //             "Region",
                                  //             style: GoogleFonts.poppins(
                                  //                 textStyle: TextStyle(
                                  //                     color: grey5454,
                                  //                     fontSize: font13,
                                  //                     fontWeight: wt400)),
                                  //           ),
                                  //         ),
                                  //         SizedBox(
                                  //           height: 1,
                                  //         ),
                                  //         Container(
                                  //           height: 40,
                                  //           padding: EdgeInsets.only(left: 10),
                                  //           decoration: BoxDecoration(
                                  //               color: whiteFFFF,
                                  //               borderRadius: BorderRadius.circular(13)),
                                  //           child: const Center(
                                  //             child: Align(
                                  //               alignment: Alignment.centerLeft,
                                  //               child: Text_Widget(
                                  //                 text: "Dubai",
                                  //                 fontSize: 12,
                                  //               ),
                                  //             ),
                                  //           ),
                                  //         ),
                                  //       ],
                                  //     )),
                                  //     sizedBoxWT10,
                                  //     Expanded(
                                  //       child: CustomAutocomplete(
                                  //         height: 40,
                                  //         title: "Rout",
                                  //         hintText: "",
                                  //         options: ['101', '102', '103', '104', '105', '106'],
                                  //         onSelected: (String selection) {},
                                  //         borderRadius: 14,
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
                                  //
                                  // Row(
                                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  //   children: [
                                  //     TextFormField2_Widget(
                                  //       title: "Delivery Day",
                                  //       validator: (value) {
                                  //         if (value == null || value.isEmpty) {
                                  //           return 'Please enter your Region';
                                  //         }
                                  //         return null;
                                  //       },
                                  //     ),
                                  //     TextFormField2_Widget(
                                  //       title: "Building Number",
                                  //       validator: (value) {
                                  //         if (value == null || value.isEmpty) {
                                  //           return 'Please enter your Route';
                                  //         }
                                  //         return null;
                                  //       },
                                  //     ),
                                  //   ],
                                  // ),
                                  //
                                  // Row(
                                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  //   children: [
                                  //     TextFormField2_Widget(
                                  //       title: "Floor",
                                  //       validator: (value) {
                                  //         if (value == null || value.isEmpty) {
                                  //           return 'Please enter your Region';
                                  //         }
                                  //         return null;
                                  //       },
                                  //     ),
                                  //     TextFormField2_Widget(
                                  //       title: "Room Number",
                                  //       validator: (value) {
                                  //         if (value == null || value.isEmpty) {
                                  //           return 'Please enter your Route';
                                  //         }
                                  //         return null;
                                  //       },
                                  //     ),
                                  //   ],
                                  // ),
                                  // Row(
                                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  //   children: [
                                  //     TextFormField2_Widget(
                                  //       title: "Required Bottles",
                                  //       validator: (value) {
                                  //         if (value == null || value.isEmpty) {
                                  //           return 'Please enter Bottle Count';
                                  //         }
                                  //         return null;
                                  //       },
                                  //     ),
                                  //     TextFormField2_Widget(
                                  //       title: "Bottle Prize",
                                  //       validator: (value) {
                                  //         if (value == null || value.isEmpty) {
                                  //           return 'Please enter Price';
                                  //         }
                                  //         return null;
                                  //       },
                                  //     ),
                                  //   ],
                                  // ),

                                  // TextFormField_Widget(
                                  //   title: "Number of Dispenser ",
                                  //   keyboardType: TextInputType.phone,
                                  //   inputFormatters: [
                                  //     FilteringTextInputFormatter.digitsOnly,
                                  //     LengthLimitingTextInputFormatter(20),
                                  //   ],
                                  //   validator: (value) {
                                  //     if (value == null || value.isEmpty) {
                                  //       return 'Please enter your Route';
                                  //     }
                                  //     return null;
                                  //   },
                                  // ),
                                  //
                                  // const SizedBox(height: 10),
                                  //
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
                                  //             size: width / 24,
                                  //           ),
                                  //           const SizedBox(width: 5),
                                  //           Text_Widget(
                                  //               text: 'Do Not Disturb', fontSize: font12)
                                  //         ],
                                  //       ),
                                  //       const Spacer(),
                                  //       EnableSwitch_Widget(),
                                  //     ],
                                  //   ),
                                  // ),
                                  //
                                  // const SizedBox(
                                  //   height: 10,
                                  // ),
                                  // Align(
                                  //   alignment: const Alignment(-0.88, 0),
                                  //   child: Text(
                                  //     "Follow Up Date",
                                  //     style: GoogleFonts.poppins(
                                  //         textStyle: TextStyle(
                                  //             color: grey5454,
                                  //             fontSize: font13,
                                  //             fontWeight: wt400)),
                                  //   ),
                                  // ),
                                  // const SizedBox(
                                  //   height: 2,
                                  // ),
                                  // Container(
                                  //     padding: const EdgeInsets.only(
                                  //       left: 12,
                                  //     ),
                                  //     height: height / 18.7,
                                  //     width: double.infinity,
                                  //     decoration: BoxDecoration(
                                  //       borderRadius: BorderRadius.circular(14),
                                  //       color: whiteFFFF,
                                  //     ),
                                  //     child: const CalendarTextfield_Widget()),
                                  //
                                  // TextFormField_Widget(
                                  //   title: "Remarks",
                                  //   validator: (value) {
                                  //     if (value == null || value.isEmpty) {
                                  //       return 'Please enter your Route';
                                  //     }
                                  //     return null;
                                  //   },
                                  // ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            // Container(
                            //   padding: EdgeInsets.all(14),
                            //   color: Color.fromARGB(255, 230, 247, 255),
                            //   child: Column(
                            //     children: [
                            //       Align(
                            //         alignment: const Alignment(-0.88, 0),
                            //         child: Text(
                            //           "Current Supplier",
                            //           style: GoogleFonts.poppins(
                            //               textStyle: TextStyle(
                            //                   color: grey5454,
                            //                   fontSize: font13,
                            //                   fontWeight: wt400)),
                            //         ),
                            //       ),
                            //       const SizedBox(
                            //         height: 2,
                            //       ),
                            //       Container(
                            //         //height: height / 18.7,
                            //         width: width / 1,
                            //         decoration: BoxDecoration(
                            //           borderRadius: BorderRadius.circular(14),
                            //           color: whiteFFFF,
                            //         ),
                            //         child: const DropDownButton_Widget(
                            //           items: ['Rainbow Water LLC', 'B', 'C'],
                            //           // hint:'Rainbow Water LLC' ,
                            //         ),
                            //       ),
                            //       TextFormField_Widget(
                            //         title: "Current Prize",
                            //         keyboardType: TextInputType.phone,
                            //         inputFormatters: [
                            //           FilteringTextInputFormatter.digitsOnly,
                            //           LengthLimitingTextInputFormatter(20),
                            //         ],
                            //         validator: (value) {
                            //           if (value == null || value.isEmpty) {
                            //             return 'Please enter Prize';
                            //           }
                            //           return null;
                            //         },
                            //       ),
                            //       TextFormField_Widget(
                            //         title: "Current Weekly Consumption",
                            //         keyboardType: TextInputType.phone,
                            //         inputFormatters: [
                            //           FilteringTextInputFormatter.digitsOnly,
                            //           LengthLimitingTextInputFormatter(20),
                            //         ],
                            //         validator: (value) {
                            //           if (value == null || value.isEmpty) {
                            //             return 'Please enter your Route';
                            //           }
                            //           return null;
                            //         },
                            //       ),
                            //     ],
                            //   ),
                            // ),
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
                                      text: 'Save',
                                        onPressed: () async {
                                          salesVal.validateAndSave(context);
                                          // Then proceed with form validation
                                          if (_formKey.currentState!.validate()) {
                                            await salesVal.addCustomersBySalesManager();
                                            salesVal.clearAllCustomerData();
                                            back(context);
                                          }
                                        }
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                );
              }
          );
        }
    );
  }
}
