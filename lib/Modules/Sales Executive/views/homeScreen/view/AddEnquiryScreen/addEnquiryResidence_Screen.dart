import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Sales/New%20Customer/CustomAutoComplete_GM.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveHomeScreenProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/salesDetailsScreen_AddEnquirySE.dart';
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
import '../../../../../../GoogleMapLocation/locationPicker.dart';
import '../../../../controller/salesExecutiveAddEnquiryScreencontroller.dart';

class AddEnquiryResidence_Screen extends StatelessWidget {
  AddEnquiryResidence_Screen({super.key});

  bool isSameAsMobile = false;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Column(
          children: [
            const SizedBox(
              height: 22,
            ),
            Consumer<SalesExecutiveAddEnquiryScreenProvider>(
              builder: (context12,homeProvider,child) {
                return TextFormField_Widget(
                  controller:homeProvider.enquiryCustomerNameCt,
                  showMandatoryIcon: true,
                  title: "Residence Customer Name",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your name';
                    }
                    return null;
                  },
                );
              }
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Consumer<SalesExecutiveAddEnquiryScreenProvider>(
                  builder: (context45, value, child) {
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
                            checkColor: Colors.white, // Color of the checkmark
                            side: const BorderSide(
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
                Consumer<SalesExecutiveAddEnquiryScreenProvider>(
                  builder: (context7, value, child) {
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
                            checkColor: Colors.white, // Color of the checkmark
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
            Consumer<SalesExecutiveAddEnquiryScreenProvider>(
                builder: (context12,homeProvider,child) {
                return TextFormField_Widget(
                  controller:homeProvider.enquiryCustomerPhoneCt,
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
                );
              }
            ),

            Consumer<SalesExecutiveAddEnquiryScreenProvider>(
              builder: (context12, value, child) {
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
            Consumer<SalesExecutiveAddEnquiryScreenProvider>(
                builder: (context58, value, child) {
              return TextFormField_Widget(
                controller:value.enquiryCustomerWhatsappCt,
                title: "WhatsApp Number",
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
              );
            }),

            Consumer<SalesExecutiveAddEnquiryScreenProvider>(
                builder: (context12,homeProvider,child) {
                return TextFormField_Widget(
                  controller: homeProvider.enquiryCustomerEmailCt,
                  showMandatoryIcon: true,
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
                );
              }
            ),
            const SizedBox(
              height: 5,
            ),
            TextFormField_Widget(
              onPressed: (){
                showCustomBottomSheet(context);
              },
              readOnly: true,
              showMandatoryIcon: true,
              title: "Location",
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your email';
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
            const SizedBox(
              height: 10,
            ),
            Consumer<SalesExecutiveAddEnquiryScreenProvider>(
                builder: (context15,homeProvider,child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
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
                        padding: const EdgeInsets.only(left: 20.0,),
                        child: PopupMenuButton<String>(
                          position: PopupMenuPosition.under,
                          color: Colors.white,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.white),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  homeProvider.selectedDay,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontFamily: "Poppins",
                                    color: Colors.black,
                                  ),
                                ),
                                const Icon(Icons.keyboard_arrow_down), // Dropdown icon
                              ],
                            ),
                          ),
                          // Called when a menu item is selected
                          onSelected: (String newValue) {
                      homeProvider.pickWeek(newValue);

                          },
                          // Build the menu items
                          itemBuilder: (BuildContext context) {
                            return homeProvider.daysOfWeek.map<PopupMenuEntry<String>>((String value) {
                              return PopupMenuItem<String>(
                                value: value,
                                child: Text(
                                  value,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontFamily: "Poppins",
                                    color: Colors.black,
                                  ),
                                ),
                              );
                            }).toList();
                          },
                        ),
                        // child: Column(
                        //   crossAxisAlignment: CrossAxisAlignment.start,
                        //   children: [
                        //     Text(
                        //       "Delivery Day",
                        //       style: GoogleFonts.poppins(
                        //           textStyle: TextStyle(
                        //               color: grey5454,
                        //               fontSize: font13,
                        //               fontWeight: wt400)),
                        //     ),
                        //     sizedBoxHT10,
                        //     Text(
                        //       'Monday',
                        //       style: GoogleFonts.poppins(
                        //           textStyle: TextStyle(
                        //               color: black0000,
                        //               fontSize: font13,
                        //               fontWeight: wt400)),
                        //     ),
                        //   ],
                        // ),
                      ),
                    ),
                  ],
                );
              }
            ),

            Consumer<SalesExecutiveAddEnquiryScreenProvider>(
                builder: (context14,value3,child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: TextFormField2_Widget(
                        controller:value3.enquiryCustomerFloorCt,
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
                        controller: value3.enquiryCustomerRoomNumberCt,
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
                );
              }
            ),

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
            Consumer<SalesExecutiveAddEnquiryScreenProvider>(
                builder: (context12,homeProvider,child) {
                return Container(
                    padding: const EdgeInsets.only(left: 12, top: 2),
                    height: height / 18.7,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child:  LocationTextfield_Widget(
                      controller: homeProvider.enquiryCustomerBuildingLocationCt,
                      readOnly: true,
                      onPressed:() {
                        print("ddddddddddddd");
                        callNext(   DetailedMapScreen (
                          onLocationPicked: (LatLng location, String address) {
                            homeProvider.pickLocationLatAndLong(location,address);
                            print('Picked Location: $address');
                            print('Coordinates: ${location.latitude}, ${location.longitude}');
                            Navigator.pop(context);
                          },
                        ), context);

                      } ,
                    ));
              }
            ),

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
              title: "Main Road",
              showMandatoryIcon: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your Main Road name';
                }
                return null;
              },
            ),

            TextFormField_Widget(
              title: "Landmark",
              showMandatoryIcon: true,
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
              child:   Consumer<SalesExecutiveAddEnquiryScreenProvider>(
                  builder: (context12,homeProvider,child) {
                  return Row(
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
                      EnableSwitch_Widget(onSwitchChanged: (value){
                        homeProvider.setDndStatus(value);

                      },),
                    ],
                  );
                }
              ),
            ),

            const SizedBox(
              height: 10,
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
                  callNext(SalesDetailsScreen_AddEnquirySE(), context);
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}


void showCustomBottomSheet(BuildContext context) {
  TextEditingController searchController = TextEditingController();
  final List<String> locations = [
    "Airport - 07",
    "Airport - 09",
    "Airport Terminal - 2",
    "Abu Dhabi Airport",
    "Airport Rd - 06",
    "Airport Rd - 16",
    "Airport - 16",
    "Airport Rd",
    "Airport Rd - 08"
  ];
  List<String> filteredLocations = [];
  filteredLocations = List.from(locations);
  int? selectedIndex;
  showBottomSheet(
    context: context,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return StatefulBuilder(builder: (context, setState) {
        return FractionallySizedBox(
          heightFactor: 0.8, // 80% of screen height
          child: Padding(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
              top: 16,
              // bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios,size: 18,),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 3),
                    const Text(
                      "Select or Add Location",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(width: 48), // To balance the back button
                  ],
                ),
                SizedBox(height: 10),
                TextFormField(
                  controller: searchController,
                  onChanged: (value) {
                    setState(() {
                      filteredLocations = locations.where((location) => location.toLowerCase().contains(value.toLowerCase())).toList();
                    });
                  },
                  decoration: InputDecoration(
                    hintText: "Search location",
                    prefixIcon: Icon(Icons.search),
                    suffixIcon: searchController.text.isNotEmpty
                        ? IconButton(
                      icon: Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.grey)),
                          child: const Icon(Icons.close,size: 17,)),
                      onPressed: () {
                        searchController.clear();
                        setState(() {
                          filteredLocations = List.from(locations);
                        });
                      },
                    ) : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: ListView.separated(
                    itemCount: filteredLocations.length,
                    separatorBuilder: (context78, index) => const Divider(height: 1),
                    itemBuilder: (context47, index) {
                      bool isSelected = selectedIndex == index;
                      return InkWell(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                          print("Selected: ${filteredLocations[index]}");
                        },
                        child: Container(
                          color:isSelected?blueDBF3:Colors.transparent,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
                            child: Text(
                              filteredLocations[index],
                              style: const TextStyle(fontSize: 16),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 40),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50),side: const BorderSide(color: violet3F9D)),
                        ),
                        child: const Text("Back",style: TextStyle(color: violet3F9D,fontSize: 14,fontWeight: FontWeight.w600),),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          print("Continue pressed");
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 35),
                          backgroundColor:violet3F9D,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                        ),
                        child: const Text("Continue",style:  TextStyle(color: Colors.white,fontSize: 14,fontWeight: FontWeight.w600),),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      });
    },
  );
}
