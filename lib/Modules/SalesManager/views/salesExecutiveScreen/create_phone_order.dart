import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Driver/views/homeScreen.dart/views/phoneOrderScreen/view/widget/salesDetailsContainer_Widget.dart';
import '../../../Sales Executive/models/customerDetailsModel.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';

class CreatePhoneOrderExecutive extends StatelessWidget {
  final String customerType;
  final CustomerDetailsModel customerData;
  String addedById;
  String addedByName;
  String addedByPhone;
  String fromWhere;
  String userDesignation;
  String addedRegion;
   CreatePhoneOrderExecutive({super.key, required this.customerType,required this.customerData,required this.addedById,required this.addedByName,required this.addedByPhone,required this.fromWhere,required this.userDesignation,required this.addedRegion});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: const Appbar_Widget(title: 'Phone Orders'),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: Column(
                  children: [
        
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                "assets/images/corporate_fare.png",
                                scale: 4,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: customerData.buildingName,
                                fontSize: 14,
                                fontweight: FontWeight.w500,
                                color: black1111,
                              ),
                            ],
                          ),
                          sizedBoxHT5,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 10),
                                decoration: BoxDecoration(
                                    color: whiteF9F9,
                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(15),
                                      bottomRight: Radius.circular(15),
                                    )),
                                child: Column(
                                  children: [
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 8),
                                      decoration: BoxDecoration(
                                          color: blue008E,
                                          borderRadius:
                                              BorderRadius.circular(15)),
                                      child: Column(
                                        children: [
                                          Text_Widget(
                                            text: "Room",
                                            fontSize: 14,
                                            fontweight: FontWeight.w500,
                                            color: blueDBF3,
                                          ),
                                          Text_Widget(
                                            text: customerData.roomNumber,
                                            fontSize: 20,
                                            fontweight: FontWeight.w700,
                                            color: whiteFFFF,
                                          ),
                                        ],
                                      ),
                                    ),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/petBottles/bttle.png",
                                          scale: 4,
                                        ),
                                        Text_Widget(
                                          text: customerData.requiredBottles.toString(),
                                          fontSize: 16,
                                          fontweight: FontWeight.w600,
                                          color: blue2C3F,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              sizedBoxWT5,
                              Expanded(
                                child: Column(
                                  children: [
                                    Container(
                                      // width: width / 1.44,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: const Color.fromARGB(
                                            125, 244, 244, 245),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 7, horizontal: 13),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                              text:
                                                  customerData.customerName,
                                              color: black0000,
                                              fontweight: wt500,
                                              fontSize: font13),
                                          sizedBoxHT5,
                                          Row(
                                            children: [
                                              Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text_Widget(
                                                    text: customerData.customerPhone,
                                                    fontSize: font13,
                                                    color: grey5A5A,
                                                  ),
                                                  Text_Widget(
                                                    text:  customerData.customerId,
                                                    fontSize: font13,
                                                    color: grey5A5A,
                                                  ),
                                                ],
                                              ),
                                              Expanded(
                                                child: Row(
        
                                                  children: [
                                                    InkWell(
                                                      onTap: () {
                                                        print(
                                                            'map Button clicked');
                                                      },
                                                      child: Image.asset(
                                                        'assets/mapButton.png',
                                                        scale: 2.9,
                                                      ),
                                                    ),
                                                    sizedBoxWT5,
                                                    InkWell(
                                                      onTap: () {
                                                        print(
                                                            'whatapp Button clicked');
                                                      },
                                                      child: Image.asset(
                                                        'assets/whatsAppButton.png',
                                                        scale: 2.9,
                                                      ),
                                                    ),
                                                    sizedBoxWT5,
                                                    InkWell(
                                                      onTap: () {
                                                        print(
                                                            'call Button clicked');
                                                      },
                                                      child: Image.asset(
                                                        'assets/callButton.png',
                                                        scale: 2.9,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      height: 13,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.symmetric(
                                                  vertical: 5, horizontal: 6),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(42),
                                                color: whiteFFFF,
                                              ),
                                              child: Row(
                                                children: [
                                                  const Icon(
                                                    Icons.corporate_fare_outlined,
                                                    color: black0000,
                                                    size: 14,
                                                  ),
                                                  const SizedBox(
                                                    width: 2,
                                                  ),
                                                  Text_Widget(
                                                    text:  customerData.buildingNumber,
                                                    fontSize: font14,
                                                    fontweight: wt500,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(
                                              width: 5,
                                            ),
                                            Container(
                                              padding: const EdgeInsets.symmetric(
                                                  vertical: 5, horizontal: 8),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(42),
                                                color: whiteFFFF,
                                              ),
                                              child: Row(
                                                children: [
                                                  Image.asset(
                                                    "assets/icons/stacks.png",
                                                    scale: 4,
                                                  ),
                                                  const SizedBox(
                                                    width: 2,
                                                  ),
                                                  Text_Widget(
                                                    text: customerData.floor.toString(),
                                                    fontSize: font14,
                                                    fontweight: wt500,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            sizedBoxWT8,
                                            Image.asset(
                                              "assets/images/img1111.png",
                                              scale: 3,
                                            )
                                          ],
                                        ),
                                        Icon(
                                          Icons.arrow_forward_ios_sharp,
                                          color: blue3F9D,
                                          size: 20,
                                        )
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
        
                    sizedBoxHT10,
                    Consumer<SalesManagerMainProvider>(
                      builder: (context, value, child) {
                        return GestureDetector(
                          onTap: () {
                            value.pickDate(context, true, (DateTime selectedDate) {
                              value.phoneOrderSelectDatetime = selectedDate;
                              String dateFormat = DateFormat('dd-MM-yyyy').format(selectedDate);
                              value.phoneDateSelected(dateFormat);
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: value.fromDateCustomer != null
                                      ? "${value.fromDateCustomer!.day}/${value.fromDateCustomer!.month}/${value.fromDateCustomer!.year}"
                                      : 'Selected Date',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: grey5454,
                                ),
                                const Icon(Icons.calendar_month_outlined),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
        
                    sizedBoxHT10,
                    Consumer<SalesManagerMainProvider>(builder: (context, value, child) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 11, vertical: 24),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child:
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 24),
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: 'Five Gallon Bottle',
                                        fontSize: font16,
                                        fontweight: wt500,
                                        color: blue3F9D,
                                      ),
                                      Text_Widget(
                                        text: '${customerData.customerPrice} AED / Bottle',
                                        fontSize: font16,
                                        fontweight: FontWeight.w500,
                                        color: blue3F9D,
                                      ),
                                    ],
                                  ),
                                  sizedBoxHT20,
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(
                                            CupertinoIcons.tag,
                                            size: 24,
                                            color: black0000,
                                          ),
                                          sizedBoxWT20,
                                          Text_Widget(
                                            text: 'Sales',
                                            fontSize: font16,
                                            fontweight: wt600,
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        width: 107,
                                        child: Consumer<SalesManagerMainProvider>(
                                            builder: (context34,salesmanPro,child) {
                                              return Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  InkWell(
                                                    onTap: salesmanPro.decrementPhoneOrderSaleSM,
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
                                                    text: '${salesmanPro.phoneOrderDsrSaleCountSM}',
                                                    fontSize: font22,
                                                    fontweight: wt500,
                                                  ),
                                                  InkWell(
                                                    onTap: salesmanPro.incrementPhoneOrderSaleSM,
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
                                              );
                                            }
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
        
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.only(right: 10, left: 10, bottom: 10),
        decoration: const BoxDecoration(color: whiteF4F4),
        child: Consumer<SalesManagerMainProvider>(
            builder: (context34,salesmanPro,child) {
            return Row(
              children: [
                Expanded(
                    child: SecondaryButton_Widget(
                        text: 'Cancel', onPressed: () {Navigator.pop(context);}, width: 170)),
                sizedBoxWT10,
                Expanded(
                  child: PrimaryButton_Widget(
                    text: 'Create Order',
                    width: 170,
                    onPressed: () {
                      if (salesmanPro.phoneOrderSelectDatetime != null) {

                          if (salesmanPro.phoneOrderDsrSaleCountSM  > 0) {
                            salesmanPro.createPhoneOrderBySalesManager(
                                customerData, addedById, addedByName, addedByPhone,fromWhere,addedRegion);
                            showConfirmationDialog(context, addedById,addedByName,addedByPhone,fromWhere,userDesignation,addedRegion);
                          } else {
                            showSnackbar(context, "Please select sales count");
                          }

                      } else {
                        showSnackbar(context, "Please select date");
                      }
                    },


                  ),
                )
              ],
            );
          }
        ),
      ),
    );
  }

  void showConfirmationDialog(BuildContext context,String addedById,String addedByName,String addedByPhone,String fromWhere,String userDesignation,String addedRegion) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Container(
            width: 400,
            padding: EdgeInsets.symmetric(vertical: 1),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  " assets/images/Comfirm_Successfull-ezgif.com-gif-to-webp-converter.webp",
                  scale: 7,
                ),
                Text(
                  'Confirmation',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                SizedBox(height: 10),
                Text_Widget(
                  text: 'Order Successfully Created',
                  fontSize: 11,
                  fontweight: FontWeight.w400,
                  color: grey5454,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 7),
                Consumer<SalesManagerMainProvider>(
                    builder: (context34,salesmanPro,child) {
                    return PrimaryButton_Widget(
                      text: "Continue",
                      onPressed: () {
                        salesmanPro.fetchPhoneOrdersForSalesManagerByRoute(addedRegion,'PENDING',addedById);
                        Navigator.pop(context);
                        Navigator.pop(context);
                        Navigator.pop(context);
                      },
                    );
                  }
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
