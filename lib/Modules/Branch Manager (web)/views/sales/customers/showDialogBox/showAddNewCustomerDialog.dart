import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/TextFormField_Widget.dart';
import '../../../../../../Widgets/calendarTextfield_Widget.dart';
import '../../../../../../Widgets/enableSwitch_Widget.dart';
import '../../../../../../Widgets/locationTextfield_Widget.dart';
import '../../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../Widgets/textformfieldWidgets/customizedFormField2.dart';
import '../../../../../Sales Executive/controller/salesExecutiveHomeScreenProvider.dart';

void showAddNewCustomerDialog(BuildContext context) {
  final countProvider = Provider.of<SalesExecutiveHomeScreenProvider>(context);
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          backgroundColor: whiteF4F4,
          child: Container(
            width: width,
            padding:
                const EdgeInsets.only(right: 24, left: 24, top: 40, bottom: 20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Text_Widget(
                    text: 'Add New Customer',
                    fontSize: font14,
                    fontweight: wt600,
                    color: black1111,
                  ),
                  sizedBoxHT10,
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            TextFormField_Widget(
                              title: "Customer Name",
                              length: width / 2.3,
                              fieldHeight: height / 24,
                              borderColor: whiteFFFF,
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
                                            activeColor:
                                                blue3F9D, // Color when selected
                                            checkColor: Colors
                                                .white, // Color of the checkmark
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
                                            activeColor:
                                                blue3F9D, // Color when selected
                                            checkColor: Colors
                                                .white, // Color of the checkmark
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
                              length: width / 2.3,
                              fieldHeight: height / 25,
                              borderColor: whiteFFFF,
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
                                        activeColor:
                                            blue3F9D, // Color when selected
                                        checkColor: Colors
                                            .white, // Color of the checkmark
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
                            Consumer<MainProvider>(
                                builder: (context, value, child) {
                              return TextFormField_Widget(
                                title: "WhatsApp Number",
                                length: width / 2.3,
                                fieldHeight: height / 25,
                                borderColor: whiteFFFF,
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
                              length: width / 2.3,
                              fieldHeight: height / 24,
                              borderColor: whiteFFFF,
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
                            Align(
                              alignment: const Alignment(-0.88, 0),
                              child: Text_Widget(
                                text: "Location",
                                fontSize: font12,
                                color: grey9B9B,
                              ),
                            ),
                            const SizedBox(
                              height: 2,
                            ),
                            Container(
                                padding: const EdgeInsets.only(top: 2),
                                height: height / 25,
                                width: width / 2.3,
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
                              title: "Street Name ",
                              length: width / 2.3,
                              fieldHeight: height / 24,
                              borderColor: whiteFFFF,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your Street name';
                                }
                                return null;
                              },
                            ),
                            TextFormField_Widget(
                              length: width / 2.3,
                              fieldHeight: height / 24,
                              borderColor: whiteFFFF,
                              title: "Main Road",
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your Main Road name';
                                }
                                return null;
                              },
                            ),
                            TextFormField_Widget(
                              length: width / 2.3,
                              fieldHeight: height / 24,
                              borderColor: whiteFFFF,
                              title: "Landmark",
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your Landmark';
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children: [
                            TextFormField_Widget(
                              title: "Building Name",
                              length: width / 2.3,
                              fieldHeight: height / 24,
                              borderColor: whiteFFFF,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter your name';
                                }
                                return null;
                              },
                            ),
                            SizedBox(
                              height: height / 25,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                TextFormField_Widget(
                                  title: "Building Number",
                                  length: width / 10,
                                  fieldHeight: height / 25,
                                  borderColor: whiteFFFF,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your name';
                                    }
                                    return null;
                                  },
                                ),
                                TextFormField_Widget(
                                  title: "Floor",
                                  length: width / 10,
                                  fieldHeight: height / 25,
                                  borderColor: whiteFFFF,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your name';
                                    }
                                    return null;
                                  },
                                ),
                                TextFormField_Widget(
                                  title: "Room Number",
                                  length: width / 10,
                                  fieldHeight: height / 25,
                                  borderColor: whiteFFFF,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your name';
                                    }
                                    return null;
                                  },
                                ),
                              ],
                            ),
                            SizedBox(
                              height: height / 25,
                            ),
                            Align(
                              alignment: const Alignment(-0.88, 0),
                              child: Text_Widget(
                                text: "Current Supplier",
                                fontSize: font12,
                                color: grey9B9B,
                              ),
                            ),
                            const SizedBox(
                              height: 2,
                            ),
                            Container(
                              width: width / 2.3,
                              height: height / 25,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: whiteFFFF,
                              ),
                              child: DropDownButton_Widget(
                                height: height / 25,
                                items: const ['Rainbow Water LLC', 'B', 'C'],
                              ),
                            ),
                            TextFormField_Widget(
                              title: "Current Weekly Consumption",
                              length: width / 2.3,
                              fieldHeight: height / 24,
                              borderColor: whiteFFFF,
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
                            Row(
                              children: [
                                TextFormField_Widget(
                                  title: "Current Weekly Consumption",
                                  length: width / 6,
                                  fieldHeight: height / 24,
                                  borderColor: whiteFFFF,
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
                                TextFormField_Widget(
                                  title: "Bottle Prize",
                                  length: width / 6,
                                  fieldHeight: height / 24,
                                  borderColor: whiteFFFF,
                                  controller: TextEditingController(
                                      text: "45 AED"), // set a predefined value
                                  validator: (value) {
                                    // Optionally, if you still want a validator, but it will not be used since it's read-only
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your Region';
                                    }
                                    return null;
                                  },
                                ),
                              ],
                            ),
                            TextFormField_Widget(
                              title: "Number of Dispenser ",
                              length: width / 2.3,
                              fieldHeight: height / 24,
                              borderColor: whiteFFFF,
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
                            SizedBox(
                              height: height / 25,
                            ),
                            Container(
                              padding: const EdgeInsets.only(
                                left: 16.0,
                              ),
                              height: height / 25,
                              width: width / 2.3,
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
                                        size: width / 60,
                                      ),
                                      const SizedBox(width: 5),
                                      Text_Widget(
                                          text: 'Do Not Disturb',
                                          fontSize: font12)
                                    ],
                                  ),
                                  const Spacer(),
                                  EnableSwitch_Widget(),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: height / 25,
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  TextFormField_Widget(
                    fieldHeight: height / 24,
                    borderColor: whiteFFFF,
                    title: "Remarks",
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your Route';
                      }
                      return null;
                    },
                  ),
                  SizedBox(
                    height: height / 25,
                  ),
                  Container(
                    height: height / 25,
                    width: width / 1,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: Center(
                        child: Text_Widget(
                      text: 'Order',
                      fontSize: font14,
                      fontweight: wt600,
                    )),
                  ),
                  SizedBox(
                    height: height / 50,
                  ),
                  Align(
                    alignment: const Alignment(-0.88, 0),
                    child: Text_Widget(
                      text: "Order date",
                      fontSize: font12,
                      color: grey9B9B,
                    ),
                  ),
                  const SizedBox(
                    height: 2,
                  ),
                  Container(
                      padding: const EdgeInsets.only(
                        left: 12,
                      ),
                      height: height / 22,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: const CalendarTextfield_Widget()),
                  Container(
                    // margin: const EdgeInsets.only(right: 16, left: 16, top: 16),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 13),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      children: [
                        sizedBoxHT10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: 'Water Dispenser',
                              fontSize: font16,
                              fontweight: wt500,
                              color: blue3F9D,
                            ),
                            Text_Widget(
                              text: '50 AED',
                              fontSize: font16,
                              fontweight: wt500,
                              color: blue3F9D,
                            ),
                          ],
                        ),
                        sizedBoxHT20,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: width / 3.7,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Icon(
                                    CupertinoIcons.tag,
                                    size: 24,
                                    color: black0000,
                                  ),
                                  Text_Widget(
                                    text: 'Sales',
                                    fontSize: font16,
                                    fontweight: wt600,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              width: width / 3.4,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      countProvider.decrementSale();
                                    },
                                    child: const CircleAvatar(
                                      radius: 15,
                                      backgroundColor: blueF3FF,
                                      child: Icon(
                                        CupertinoIcons.minus,
                                        color: blue3F9D,
                                        size: 18,
                                      ),
                                    ),
                                  ),
                                  Text_Widget(
                                    text: countProvider.saleCount.toString(),
                                    fontSize: font22,
                                    fontweight: wt500,
                                  ),
                                  InkWell(
                                    onTap: () {
                                      countProvider.incrementSale();
                                    },
                                    child: const CircleAvatar(
                                      radius: 15,
                                      backgroundColor: blueF3FF,
                                      child: Icon(
                                        CupertinoIcons.plus,
                                        color: blue3F9D,
                                        size: 18,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT20,
                        const Divider(
                          color: grey9B9B,
                          thickness: 1,
                        ),
                        Consumer<MainProvider>(
                            builder: (context, value, child) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: <Widget>[
                              Transform.scale(
                                scale: 1.3,
                                child: Radio<String>(
                                  value: 'Sale',
                                  activeColor: blue3F9D,
                                  groupValue: value.selectedValue,
                                  onChanged: value.setSelectedValue,
                                ),
                              ),
                              Text_Widget(
                                text: 'Sale',
                                fontSize: font14,
                                fontweight: wt600,
                              ),
                              Transform.scale(
                                scale: 1.3,
                                child: Radio<String>(
                                  value: 'Facility',
                                  activeColor: blue3F9D,
                                  groupValue: value.selectedValue,
                                  onChanged: value.setSelectedValue,
                                ),
                              ),
                              Text_Widget(
                                text: 'Facility',
                                fontSize: font14,
                                fontweight: wt600,
                              ),
                            ],
                          );
                        }),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      });
}
