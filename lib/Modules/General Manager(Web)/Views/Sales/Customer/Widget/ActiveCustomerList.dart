import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/customers/showDialogBox/showAddNewCustomerDialog.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/TextFormField_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../Widgets/calendarTextfield_Widget.dart';
import '../../../../../../Widgets/enableSwitch_Widget.dart';
import '../../../../../../Widgets/locationTextfield_Widget.dart';
import '../../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../../Sales Executive/controller/salesExecutiveHomeScreenProvider.dart';

class ActiveCustomersScreen_GM extends StatelessWidget {
  const ActiveCustomersScreen_GM({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    final countProvider =
        Provider.of<SalesExecutiveHomeScreenProvider>(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 37.5),
            child: Row(
              children: [
                Text_Widget(
                  text: 'Customers',
                  fontSize: font18,
                  fontweight: wt500,
                ),
                Spacer(),
                InkWell(
                  onTap: () {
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
                              width: 900,
                              padding: const EdgeInsets.only(
                                  right: 24, left: 24, top: 40, bottom: 20),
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
                                    sizedBoxHT20,
                                    Row(children: [
                                      sizedBoxWT10,
                                      Text_Widget(
                                        text: "Select Region",
                                        fontSize: font12,
                                        color: grey9B9B,
                                      ),
                                    ]),
                                    sizedBoxHT8,
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        LocationButton(locationName: 'Dubai'),
                                        LocationButton(
                                            locationName: 'Abu Dhabi'),
                                        LocationButton(locationName: 'Al Ain'),
                                        LocationButton(locationName: 'Sharjah'),
                                        LocationButton(locationName: 'Ajman'),
                                      ],
                                    ),
                                    SizedBox(height: 20),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: TextFormField_Widget(
                                            title: "Customer Name",
                                            length: width / 2.3,
                                            fieldHeight: height / 24,
                                            borderColor: whiteFFFF,
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return 'Please enter your name';
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                        sizedBoxWT20,
                                        Expanded(
                                          child: TextFormField_Widget(
                                            title: "Building Name",
                                            length: width / 2.3,
                                            fieldHeight: height / 24,
                                            borderColor: whiteFFFF,
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return 'Please enter your name';
                                              }
                                              return null;
                                            },
                                          ),
                                        )
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Consumer<MainProvider>(
                                          builder: (context, value, child) {
                                            return Row(
                                              children: [
                                                Transform.scale(
                                                  scale: 0.9,
                                                  child: Checkbox(
                                                    value: value.isNewBachelor,
                                                    onChanged: (bool? value1) {
                                                      value
                                                          .toggleNewCustomerBachelor(
                                                              value1!);
                                                    },
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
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
                                        sizedBoxWT20,
                                        Consumer<MainProvider>(
                                          builder: (context, value, child) {
                                            return Row(
                                              children: [
                                                Transform.scale(
                                                  scale: 0.9,
                                                  child: Checkbox(
                                                    value: value
                                                        .isExistingNewCustomer,
                                                    onChanged: (bool? value1) {
                                                      value
                                                          .toggleNewCustomerExisting(
                                                              value1!);
                                                    },
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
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
                                    Row(
                                      children: [
                                        TextFormField_Widget(
                                          title: "Mobile Number",
                                          length: width / 4.6,
                                          fieldHeight: height / 25,
                                          borderColor: whiteFFFF,
                                          keyboardType: TextInputType.phone,
                                          inputFormatters: [
                                            FilteringTextInputFormatter
                                                .digitsOnly,
                                            LengthLimitingTextInputFormatter(
                                                10),
                                          ],
                                          validator: (value) {
                                            if (value == null ||
                                                value.isEmpty) {
                                              return 'Please enter your phone number';
                                            } else if (value.length != 10) {
                                              return 'Phone number must be 10 digits long';
                                            }
                                            return null;
                                          },
                                        ),
                                        sizedBoxWT20,
                                        Expanded(
                                          child: TextFormField_Widget(
                                            title: "Building Number",
                                            length: width / 10,
                                            fieldHeight: height / 25,
                                            borderColor: whiteFFFF,
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return 'Please enter your name';
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                        sizedBoxWT20,
                                        Expanded(
                                          child: TextFormField_Widget(
                                            title: "Floor",
                                            length: width / 10,
                                            fieldHeight: height / 25,
                                            borderColor: whiteFFFF,
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return 'Please enter your name';
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                        sizedBoxWT20,
                                        Expanded(
                                          child: TextFormField_Widget(
                                            title: "Room Number",
                                            length: width / 10,
                                            fieldHeight: height / 25,
                                            borderColor: whiteFFFF,
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return 'Please enter your name';
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                      ],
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
                                                  value.toggleSameAsMobile(
                                                      value1!);
                                                },
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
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
                                            Text(
                                                'WhatsApp number same as above',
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
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Consumer<MainProvider>(
                                              builder: (context, value, child) {
                                            return TextFormField_Widget(
                                              title: "WhatsApp Number",
                                              length: width / 2.3,
                                              fieldHeight: height / 25,
                                              borderColor: whiteFFFF,
                                              keyboardType: TextInputType.phone,
                                              inputFormatters: [
                                                FilteringTextInputFormatter
                                                    .digitsOnly,
                                                LengthLimitingTextInputFormatter(
                                                    10),
                                              ],
                                              validator: (value) {
                                                if (value == null ||
                                                    value.isEmpty) {
                                                  return 'Please enter your phone number';
                                                } else if (value.length != 10) {
                                                  return 'Phone number must be 10 digits long';
                                                }
                                                return null;
                                              },
                                            );
                                          }),
                                        ),
                                        sizedBoxWT20,
                                        Expanded(
                                          child: Column(
                                            children: [
                                              Align(
                                                alignment:
                                                    const Alignment(-0.88, 0),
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
                                                  borderRadius:
                                                      BorderRadius.circular(14),
                                                  color: whiteFFFF,
                                                ),
                                                child: DropDownButton_Widget(
                                                  height: height / 25,
                                                  items: const [
                                                    'Rainbow Water LLC',
                                                    'B',
                                                    'C'
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: TextFormField_Widget(
                                            title: "Email",
                                            length: width / 2.3,
                                            fieldHeight: height / 24,
                                            borderColor: whiteFFFF,
                                            keyboardType:
                                                TextInputType.emailAddress,
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return 'Please enter your email';
                                              } else if (!RegExp(
                                                      r'^[^@]+@[^@]+\.[^@]+')
                                                  .hasMatch(value)) {
                                                return 'Please enter a valid email';
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                        sizedBoxWT20,
                                        Expanded(
                                          child: TextFormField_Widget(
                                            title: "Current Weekly Consumption",
                                            length: width / 2.3,
                                            fieldHeight: height / 24,
                                            borderColor: whiteFFFF,
                                            keyboardType: TextInputType.phone,
                                            inputFormatters: [
                                              FilteringTextInputFormatter
                                                  .digitsOnly,
                                              LengthLimitingTextInputFormatter(
                                                  20),
                                            ],
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return 'Please enter your Route';
                                              }
                                              return null;
                                            },
                                          ),
                                        )
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                sizedBoxWT10,
                                                Text_Widget(
                                                  text: "Location",
                                                  fontSize: font12,
                                                  color: grey9B9B,
                                                ),
                                              ],
                                            ),
                                            const SizedBox(
                                              height: 2,
                                            ),
                                            Consumer<MainProvider>(
                                                builder: (context, i, child) {
                                              return Container(
                                                padding: const EdgeInsets.only(
                                                    top: 2),
                                                height: height / 25,
                                                width: width / 4.6,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(14),
                                                  color: whiteFFFF,
                                                ),
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 16),
                                                  child: TextField(
                                                    keyboardType:
                                                        const TextInputType
                                                            .numberWithOptions(),
                                                    style: GoogleFonts.poppins(
                                                      textStyle: TextStyle(
                                                        fontSize: font14,
                                                        color: black0000,
                                                      ),
                                                    ),
                                                    decoration: InputDecoration(
                                                      focusedBorder:
                                                          InputBorder.none,
                                                      enabledBorder:
                                                          InputBorder.none,
                                                      errorBorder:
                                                          InputBorder.none,
                                                      disabledBorder:
                                                          InputBorder.none,
                                                      hintText:
                                                          i.selectedLocation,
                                                      suffixIcon: IconButton(
                                                        icon: Image.asset(
                                                            'assets/mapButton.png'),
                                                        onPressed: () {},
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            }),
                                          ],
                                        ),
                                        sizedBoxWT20,
                                        Expanded(
                                          child: TextFormField_Widget(
                                            title: "Current Weekly Consumption",
                                            length: width / 6,
                                            fieldHeight: height / 24,
                                            borderColor: whiteFFFF,
                                            keyboardType: TextInputType.phone,
                                            inputFormatters: [
                                              FilteringTextInputFormatter
                                                  .digitsOnly,
                                              LengthLimitingTextInputFormatter(
                                                  20),
                                            ],
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return 'Please enter your Route';
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                        sizedBoxWT20,
                                        Expanded(
                                          child: TextFormField_Widget(
                                            title: "Bottle Prize",
                                            length: width / 6,
                                            fieldHeight: height / 24,
                                            borderColor: whiteFFFF,
                                            controller: TextEditingController(
                                                text:
                                                    "45 AED"), // set a predefined value
                                            validator: (value) {
                                              // Optionally, if you still want a validator, but it will not be used since it's read-only
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return 'Please enter your Region';
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: TextFormField_Widget(
                                            title: "Street Name ",
                                            length: width / 2.3,
                                            fieldHeight: height / 24,
                                            borderColor: whiteFFFF,
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return 'Please enter your Street name';
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                        sizedBoxWT20,
                                        Expanded(
                                          child: TextFormField_Widget(
                                            title: "Number of Dispenser ",
                                            length: width / 2.3,
                                            fieldHeight: height / 24,
                                            borderColor: whiteFFFF,
                                            keyboardType: TextInputType.phone,
                                            inputFormatters: [
                                              FilteringTextInputFormatter
                                                  .digitsOnly,
                                              LengthLimitingTextInputFormatter(
                                                  20),
                                            ],
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return 'Please enter your Route';
                                              }
                                              return null;
                                            },
                                          ),
                                        )
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: TextFormField_Widget(
                                            length: width / 2.3,
                                            fieldHeight: height / 24,
                                            borderColor: whiteFFFF,
                                            title: "Main Road",
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return 'Please enter your Main Road name';
                                              }
                                              return null;
                                            },
                                          ),
                                        ),
                                        sizedBoxWT20,
                                        Expanded(
                                          child: Padding(
                                            padding:
                                                const EdgeInsets.only(top: 30),
                                            child: Container(
                                              padding: const EdgeInsets.only(
                                                left: 16.0,
                                              ),
                                              height: height / 25,
                                              width: width / 2.3,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(14),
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
                                                        size: width / 100,
                                                      ),
                                                      const SizedBox(width: 5),
                                                      Text_Widget(
                                                          text:
                                                              'Do Not Disturb',
                                                          fontSize: font12)
                                                    ],
                                                  ),
                                                  const Spacer(),
                                                  EnableSwitch_Widget(),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        TextFormField_Widget(
                                          length: width / 4.6,
                                          fieldHeight: height / 24,
                                          borderColor: whiteFFFF,
                                          title: "Landmark",
                                          validator: (value) {
                                            if (value == null ||
                                                value.isEmpty) {
                                              return 'Please enter your Landmark';
                                            }
                                            return null;
                                          },
                                        ),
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
                                      height: height / 30,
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
                                      height: height / 60,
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
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          color: whiteFFFF,
                                        ),
                                        child:
                                            const CalendarTextfield_Widget()),
                                    SizedBox(
                                      height: height / 50,
                                    ),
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
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text_Widget(
                                                text: 'Water Dispenser',
                                                fontSize: font16,
                                                fontweight: wt500,
                                                color: blue3F9D,
                                              ),
                                              Text_Widget(
                                                text: '50 AED/Bottle',
                                                fontSize: font16,
                                                fontweight: wt500,
                                                color: blue3F9D,
                                              ),
                                            ],
                                          ),
                                          sizedBoxHT20,
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              SizedBox(
                                                width: 90,
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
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
                                                width: 120,
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    InkWell(
                                                      onTap: () {
                                                        countProvider
                                                            .decrementSale();
                                                      },
                                                      child: const CircleAvatar(
                                                        radius: 15,
                                                        backgroundColor:
                                                            blueF3FF,
                                                        child: Icon(
                                                          CupertinoIcons.minus,
                                                          color: blue3F9D,
                                                          size: 18,
                                                        ),
                                                      ),
                                                    ),
                                                    Text_Widget(
                                                      text: countProvider
                                                          .saleCount
                                                          .toString(),
                                                      fontSize: font22,
                                                      fontweight: wt500,
                                                    ),
                                                    InkWell(
                                                      onTap: () {
                                                        countProvider
                                                            .incrementSale();
                                                      },
                                                      child: const CircleAvatar(
                                                        radius: 15,
                                                        backgroundColor:
                                                            blueF3FF,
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
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          top: 16, left: 16, right: 16),
                                      child: PrimaryButton_Widget(
                                          text: 'Add other product  +',
                                          backgroundColor: blueF3FF,
                                          textColor: blue3F9D,
                                          width: width / 1.1,
                                          fontweight: wt400,
                                          onPressed: () {}),
                                    ),
                                    sizedBoxHT10,
                                    Consumer<MainProvider>(
                                      builder: (context, value, child) {
                                        return Row(
                                          children: [
                                            Transform.scale(
                                              scale: 0.9,
                                              child: Checkbox(
                                                value: value.isVeryArgentOrder,
                                                onChanged: (bool? value1) {
                                                  value.toggleArgentOrder(
                                                      value1!);
                                                },
                                                shape: CircleBorder(),
                                                activeColor: CupertinoColors
                                                    .systemGreen, // Color when selected
                                                checkColor: Colors
                                                    .white, // Color of the checkmark
                                                side: BorderSide(
                                                    color:
                                                        grey9F9F), // Border color when unselected
                                              ),
                                            ),
                                            Text('Very Urgent order',
                                                style: GoogleFonts.poppins(
                                                    textStyle: TextStyle(
                                                  color: grey5454,
                                                  fontWeight: wt500,
                                                  fontSize: font14,
                                                ))),
                                          ],
                                        );
                                      },
                                    ),
                                    sizedBoxHT18,
                                    Row(
                                      children: [
                                        Text_Widget(
                                          text: 'Payment Type',
                                          fontSize: font13,
                                          fontweight: wt600,
                                          color: black0000,
                                        ),
                                      ],
                                    ),
                                    sizedBoxHT20,
                                    Consumer<MainProvider>(
                                        builder: (context, value, child) {
                                      return Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: <Widget>[
                                          Transform.scale(
                                            scale: 0.9,
                                            child: Radio<String>(
                                              value: 'Cash',
                                              activeColor: blue8ED0,
                                              groupValue: value.selectedValue,
                                              onChanged: value.setSelectedValue,
                                            ),
                                          ),
                                          Text_Widget(
                                            text: 'Cash',
                                            fontSize: font12,
                                            fontweight: wt400,
                                            color: grey5454,
                                          ),
                                          sizedBoxWT50,
                                          Transform.scale(
                                            scale: 0.9,
                                            child: Radio<String>(
                                              value: 'Card',
                                              activeColor: blue8ED0,
                                              groupValue: value.selectedValue,
                                              onChanged: value.setSelectedValue,
                                            ),
                                          ),
                                          Text_Widget(
                                            text: 'Card',
                                            fontSize: font12,
                                            fontweight: wt400,
                                            color: grey5454,
                                          ),
                                          sizedBoxWT50,
                                          Transform.scale(
                                            scale: 0.9,
                                            child: Radio<String>(
                                              value: 'Coupen',
                                              activeColor: blue8ED0,
                                              groupValue: value.selectedValue,
                                              onChanged: value.setSelectedValue,
                                            ),
                                          ),
                                          Text_Widget(
                                            text: 'Coupen',
                                            fontSize: font12,
                                            fontweight: wt400,
                                            color: grey5454,
                                          ),
                                          sizedBoxWT50,
                                          Transform.scale(
                                            scale: 0.9,
                                            child: Radio<String>(
                                              value: 'Bank Transfer',
                                              activeColor: blue8ED0,
                                              groupValue: value.selectedValue,
                                              onChanged: value.setSelectedValue,
                                            ),
                                          ),
                                          Text_Widget(
                                            text: 'Bank Transfer',
                                            fontSize: font12,
                                            fontweight: wt400,
                                            color: grey5454,
                                          ),
                                        ],
                                      );
                                    }),
                                    sizedBoxHT16,
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: Text_Widget(
                                        text: "Assign to",
                                        fontSize: font12,
                                        color: grey9B9B,
                                      ),
                                    ),
                                    sizedBoxHT10,
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Consumer<MainProvider>(
                                          builder: (context, value, child) {
                                            return Row(
                                              children: [
                                                Transform.scale(
                                                  scale: 0.9,
                                                  child: Checkbox(
                                                    value: value.isSalesmanager,
                                                    onChanged: (bool? value1) {
                                                      value.toggleSalesmanager(
                                                          value1!);
                                                    },
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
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
                                                Text('Sales Manager',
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
                                        sizedBoxWT20,
                                        Consumer<MainProvider>(
                                          builder: (context, value, child) {
                                            return Row(
                                              children: [
                                                Transform.scale(
                                                  scale: 0.9,
                                                  child: Checkbox(
                                                    value:
                                                        value.isCallCenterTeam,
                                                    onChanged: (bool? value1) {
                                                      value
                                                          .toggleCallCenterTeam(
                                                              value1!);
                                                    },
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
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
                                                Text('Call Center Team',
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
                                    sizedBoxHT27,
                                    Row(
                                      children: [
                                        Expanded(
                                            child: SecondaryButton_Widget(
                                                text: 'Cancel',
                                                borderColor: grey9B9B,
                                                onPressed: () {})),
                                        sizedBoxWT20,
                                        Expanded(
                                            child: PrimaryButton_Widget(
                                                text: 'Save', onPressed: () {}))
                                      ],
                                    ),
                                    sizedBoxHT10,
                                  ],
                                ),
                              ),
                            ),
                          );
                        });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: width / 192, vertical: 6),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(width / 64),
                        color: blue3F9D),
                    child: Row(
                      children: [
                        Icon(
                          CupertinoIcons.add_circled,
                          color: whiteFFFF,
                          size: width / 128,
                        ),
                        SizedBox(
                          width: width / 384,
                        ),
                        Text_Widget(
                          text: 'Add  New Customer',
                          fontSize: width / 137,
                          color: whiteFFFF,
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                crossAxisSpacing: 20,
                mainAxisSpacing: 16,
                mainAxisExtent: 240),
            shrinkWrap: true,
            itemCount: 6,
            itemBuilder: (context, index) {
              return Container(
                padding: EdgeInsets.all(width / 160),
                decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(width / 106.66),
                    border: Border.all(color: whiteEBEB)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 200,
                          padding: EdgeInsets.symmetric(
                              horizontal: width / 240, vertical: height / 236),
                          decoration: BoxDecoration(
                              color: blueF3FF,
                              borderRadius:
                                  BorderRadius.circular(width / 106.66),
                              border: Border.all(color: whiteEBEB)),
                          child: Row(
                            children: [
                              Icon(CupertinoIcons.person,
                                  color: blue3F9D, size: width / 192),
                              SizedBox(
                                width: width / 192,
                              ),
                              Text_Widget(
                                  text: 'Residence Costumer',
                                  fontSize: width / 192,
                                  color: blue3F9D)
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 100,
                          child: Stack(
                            fit: StackFit.loose,
                            children: [
                              Icon(
                                Icons.circle,
                                color: greenCF08,
                                size: 12,
                              ),
                              Positioned(
                                  height: 0,
                                  width: 24,
                                  child: Icon(
                                    CupertinoIcons.minus_circle_fill,
                                    color: red30000,
                                    size: 12,
                                  ))
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: height / 94,
                    ),
                    Row(
                      children: [
                        Image(
                          image: AssetImage('assets/icons/person2_Icon.png'),
                          width: width / 106.66,
                        ),
                        SizedBox(
                          width: width / 192,
                        ),
                        Text_Widget(
                          text: 'Muhammed Irfan',
                          fontSize: width / 137.14,
                          fontweight: wt500,
                        )
                      ],
                    ),
                    SizedBox(
                      height: height / 75,
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.corporate_fare_outlined,
                          color: black0000,
                          size: width / 106.66,
                        ),
                        SizedBox(
                          width: width / 192,
                        ),
                        Text_Widget(
                          text: 'Shadiya Buliding - 101 A',
                          fontSize: width / 137.14,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: height / 75,
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.phone_outlined,
                          color: black0000,
                          size: width / 106.66,
                        ),
                        SizedBox(
                          width: width / 192,
                        ),
                        Text_Widget(
                          text: '055 748 3347',
                          fontSize: width / 137.14,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: height / 95,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              SizedBox(
                                child: Row(
                                  children: [
                                    Image(
                                      image:
                                          AssetImage('assets/web/icons/idIcon.png'),
                                      width: width / 85,
                                    ),
                                    SizedBox(
                                      width: width / 192,
                                    ),
                                    Text_Widget(
                                      text: 'ID987654',
                                      fontSize: width / 137.14,
                                      fontweight: wt500,
                                    )
                                  ],
                                ),
                              ),
                              SizedBox(
                                width: width / 60,
                              ),
                              SizedBox(
                                child: Row(
                                  children: [
                                    Image(
                                      image: AssetImage('assets/icons/img.png'),
                                      width: width / 85,
                                    ),
                                    SizedBox(
                                      width: width / 192,
                                    ),
                                    Text_Widget(
                                      text: '6.5 AED',
                                      fontSize: width / 137.14,
                                      fontweight: wt500,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        //SizedBox(width: width / 80,),
                        Expanded(
                          child: SizedBox(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Image.asset(
                                      'assets/mapButton.png',
                                      scale: 3,
                                    ),
                                    sizedBoxWT20,
                                    Image.asset(
                                      'assets/whatsAppButton.png',
                                      scale: 3,
                                    ),
                                    sizedBoxWT20,
                                    Image.asset(
                                      'assets/callButton.png',
                                      scale: 3,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                    SizedBox(
                      height: height / 75,
                    ),
                    Row(
                      children: [
                        SizedBox(
                          child: Row(
                            children: [
                              Image(
                                image: AssetImage(
                                    'assets/icons/bottleOutlined.png'),
                                width: width / 200,
                              ),
                              SizedBox(
                                width: width / 192,
                              ),
                              Text_Widget(
                                text: '2',
                                fontSize: width / 137.14,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          width: width / 80,
                        ),
                        SizedBox(
                          child: Row(
                            children: [
                              Icon(
                                CupertinoIcons.square_stack_3d_up,
                                color: black0000,
                                size: width / 106.66,
                              ),
                              SizedBox(
                                width: width / 192,
                              ),
                              Text_Widget(
                                text: '5',
                                fontSize: width / 137.14,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          width: width / 80,
                        ),
                        SizedBox(
                          child: Row(
                            children: [
                              Icon(
                                Icons.bed_outlined,
                                color: black0000,
                                size: width / 106.66,
                              ),
                              SizedBox(
                                width: width / 192,
                              ),
                              Text_Widget(
                                text: '306',
                                fontSize: width / 137.14,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          width: width / 80,
                        ),
                        SizedBox(
                          child: Row(
                            children: [
                              Image(
                                image: AssetImage('assets/icons/location.png'),
                                width: width / 106.66,
                              ),
                              SizedBox(
                                width: width / 192,
                              ),
                              Text_Widget(
                                text: 'Ajman',
                                fontSize: width / 137.14,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          width: width / 80,
                        ),
                        SizedBox(
                          child: Row(
                            children: [
                              Image(
                                image:
                                    AssetImage('assets/icons/route-03New.png'),
                                color: black0000,
                                width: width / 106.66,
                              ),
                              SizedBox(
                                width: width / 192,
                              ),
                              Text_Widget(
                                text: '2',
                                fontSize: width / 137.14,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        ),
                        SizedBox(
                          width: width / 80,
                        ),
                        Spacer(),
                        Text_Widget(
                          text: '05-07-2024',
                          fontSize: width / 137.14,
                          fontweight: wt500,
                        )
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class LocationButton extends StatelessWidget {
  final String locationName;

  const LocationButton({
    Key? key,
    required this.locationName,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<MainProvider>(builder: (context, i, child) {
      bool isSelected = i.selectedLocation == locationName;
      return GestureDetector(
        onTap: () {
          context.read<MainProvider>().updateLocation(locationName);
        },
        child: Container(
          width: 154,
          padding: EdgeInsets.symmetric(
            vertical: 9.5,
          ),
          margin: EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: isSelected ? blue8ED0 : whiteFFFF, // Background color
            borderRadius: BorderRadius.circular(16), // Rounded corners
            boxShadow: [
              BoxShadow(
                color: greyDADA,
                blurRadius: 1,
                offset: Offset(0, 1),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Image(
              //   image: AssetImage('assets/web/icons/locationNew.png'),
              //   width: 16,
              //   color:isSelected? whiteFFFF:grey5454,
              // ),

              // Image.asset('assets/web/icons/locationNew.png',scale: 1, ),
              Icon(Icons.location_on_outlined,
                  color: isSelected ? whiteFFFF : grey5454), // Location icon
              SizedBox(width: 8),
              Text_Widget(
                text: locationName,
                fontSize: font14,
                color: isSelected ? whiteFFFF : grey5454,
              )
            ],
          ),
        ),
      );
    });
  }
}
