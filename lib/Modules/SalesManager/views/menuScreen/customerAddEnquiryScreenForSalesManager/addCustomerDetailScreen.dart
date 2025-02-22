import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/calendarTextfield_Widget.dart';
import 'package:riviere/Widgets/enableSwitch_Widget.dart';
import 'package:riviere/Widgets/locationTextfield_Widget.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/customizedFormField2.dart';

import '../../../../../Widgets/showBottomSheerCustom.dart';
import '../../../../Admin(web)/controllers/databaseFuctionsController.dart';
import '../../../../Admin(web)/models/adminModels.dart';
import '../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../Widgets/custom_autocomplete_search.dart';
import '../../../Widgets/showBottomSheet/showBottomSheetSalesManager.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';

class Addcustomerdetailscreen extends StatelessWidget {
  Addcustomerdetailscreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<AdminProvider>(builder: (context2, admin, child) {
      return Consumer<DatabaseFunctionProvider>(
          builder: (context1, provider, child) {
        final Set<String> uniqueRouteNumbers = {};
        final List<RouteDetails> uniqueRoutes = [];

        for (var route in provider.routeDetailsList) {
          if (uniqueRouteNumbers.add(route.routeNo)) {
            uniqueRoutes.add(route);
          }
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14.0),
              child: Column(
                children: [

                  // Routes dropDown.............
                  sizedBoxHT25,
                  Align(
                    alignment: const Alignment(-0.88, 0),
                    child: Text(
                      "Routes",
                      style: GoogleFonts.poppins(
                          textStyle: TextStyle(
                              color: grey5454,
                              fontSize: font13,
                              fontWeight: wt400)),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: Colors.white,
                    ),
                    child: DropdownButtonHideUnderline(
                      child: ButtonTheme(
                        alignedDropdown: true,
                        child: DropdownButton<String>(
                          isExpanded: true,
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          hint: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Select Route',
                              style: TextStyle(
                                color: grey5454,
                                fontSize: 13,
                                fontWeight: wt400,
                              ),
                            ),
                          ),
                          value: provider.selectedRoute.isEmpty
                              ? null
                              : uniqueRouteNumbers
                                      .contains(provider.selectedRoute)
                                  ? provider.selectedRoute
                                  : null,
                          items: uniqueRoutes
                              .map<DropdownMenuItem<String>>((route) {
                            return DropdownMenuItem<String>(
                              value: route.routeNo,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 6),
                                child: Text(
                                  route.routeNo,
                                  style: TextStyle(
                                      color: grey5454,
                                      fontSize: font13,
                                      fontWeight: wt400),
                                ),
                              ),
                            );
                          }).toList(),
                          onTap: () {
                            provider.getRouteDetails();
                          },
                          onChanged: (String? newValue) {
                            if (newValue != null) {
                              provider.updateSelectedRoute(newValue);
                            }
                          },
                          dropdownColor: Colors.white,
                          borderRadius: BorderRadius.circular(23),
                          alignment: Alignment.bottomLeft,
                        ),
                      ),
                    ),
                  ),

                  // Building name..........
                  Consumer<SalesManagerMainProvider>(
                    builder: (context, provider, child) {
                      return TextFormField_Widget(
                        controller: provider.buildingNameController,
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


                  const SizedBox(
                    height: 15,
                  ),
                  TextFormField_Widget(
                    title: "Residence Customer Name",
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
                                  value: value.isBachelor,
                                  onChanged: (bool? value1) {
                                    value.toggleBachelor(value1!);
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
                              Text('Bachelor',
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
                      child: LocationTextfield_Widget()),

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
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: Colors.white,
                    ),
                    child: DropdownButtonHideUnderline(
                      child: ButtonTheme(
                        alignedDropdown: true,
                        child: DropdownButton<String>(
                          isExpanded: true,
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          hint: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Select Building',
                              style: TextStyle(
                                color: grey5454,
                                fontSize: 13,
                                fontWeight: wt400,
                              ),
                            ),
                          ),
                          value: admin.buildingId,
                          items: admin.buldingDetailsList
                              .map<DropdownMenuItem<String>>((building) {
                            return DropdownMenuItem<String>(
                              value: building.buildingId,
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 6),
                                child: Text(
                                  building.buildingName,
                                  style: TextStyle(
                                    color: grey5454,
                                    fontSize: font13,
                                    fontWeight: wt400,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            if (newValue != null) {
                              admin.buildingId = newValue;
                              admin.notifyListeners();
                            }
                          },
                          dropdownColor: Colors.white,
                          borderRadius: BorderRadius.circular(23),
                          alignment: Alignment.bottomLeft,
                        ),
                      ),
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
                      TextFormField2_Widget(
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
                            Text_Widget(
                                text: 'Do Not Disturb', fontSize: font12)
                          ],
                        ),
                        const Spacer(),
                        EnableSwitch_Widget(),
                      ],
                    ),
                  ),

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
                      padding: const EdgeInsets.only(
                        left: 12,
                      ),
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
      });
    });
  }
}
