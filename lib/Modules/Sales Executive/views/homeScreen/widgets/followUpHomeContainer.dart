import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveHomeScreenProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/phoneOrder2_Screen.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'dart:math';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/buttonWidgets/containerButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../roomClipper.dart';
import '../../../models/EnquiryModel.dart';

class FollowUpHomeContainer_Widget extends StatelessWidget {
  final VoidCallback? onPressed;
  EnquiryModel? data;

   FollowUpHomeContainer_Widget(
      {super.key, this.onPressed, this.data});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      margin: const EdgeInsets.only(left: 16, right: 16, top: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child:
          Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Column(
          children: [
            Consumer2<SalesExecutiveHomeScreenProvider,SalesExecutiveProvider>(
              builder: (context23,provider,saleExPro,child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: blueF3FF,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 3),
                            child: data!.customerCategory == 'Residence Customer'
                                ? const ImageIcon(
                                    AssetImage('assets/icons/person.png'),
                                    color: blue3F9D,
                                    size: 13,
                                  )
                                : data!.customerCategory == 'Corporate Customer'
                                    ? const ImageIcon(
                                        AssetImage('assets/icons/corporate.png'),
                                        color: blue3F9D,
                                        size: 13,
                                      )
                                    : data!.customerCategory == 'Shop'
                                        ? const ImageIcon(
                                            AssetImage('assets/icons/shop.png'),
                                            color: blue3F9D,
                                            size: 13,
                                          )
                                        : const ImageIcon(
                                            AssetImage('assets/icons/watchman.png'),
                                            color: blue3F9D,
                                            size: 13,
                                          ),
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                            child: Text_Widget(
                              text: data!.customerCategory,
                              fontSize: font11,
                              color: blue3F9D,
                            ),
                          ),
                        ],
                      ),
                    ),
                    provider.showEditButton == false &&
                        data!.followUpStatus=="NOT_VIEWED"
                        ? InkWell(
                            onTap: () {
                              saleExPro.clearPickUpControllers();
                              showFollowUpDateDialog(context,data!.enquiryId,DateTime.now());
                            },
                            child: Container(
                              height: 30,
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                  color: blue8ED0,
                                  borderRadius: BorderRadius.circular(11)),
                              child: Center(
                                child: Text_Widget(
                                  text: 'Update Next Follow Up',
                                  color: whiteFFFF,
                                  fontSize: 11,
                                  fontweight: wt400,
                                ),
                              ),
                            ),
                          )
                        : Row(
                          children: [
                            const Icon(Icons.calendar_month_outlined),
                            sizedBoxWT3,
                            Text(saleExPro.outputDateFormat.format(data!.followUpDate)),
                            sizedBoxWT3,
                            SizedBox(
                              height: 24,
                              width: 43,
                              child: ContainerButton_Widget(
                                label: 'Edit',
                                backgroundColor: blue3F9D,
                                fontSize: font10,
                                onPressed: onPressed ?? () {
                                     saleExPro.editFollowUpDate(data!.followUpDate,data!.remark);
                                      // showFollowUpDateDialog(context,data!.enquiryId,data!.followUpDate);
                                     showEditFollowUpDateDialog(context,data!.enquiryId,data!.followUpDate);
                                    },
                              ),
                            )
                          ],
                        )
                  ],
                );
              }
            ),
            sizedBoxHT8,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: greyF3F3,
                  ),
                  child: Row(
                    children: [
                      Text_Widget(text: 'Enquiry: ', fontSize: font10),
                      Consumer<SalesExecutiveProvider>(
                        builder: (context45,provider,child) {
                          return Text_Widget(text: provider.outputDateFormat.format(data!.enquiryDate), fontSize: font10);
                        }
                      )
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: greyF3F3,
                  ),
                  child: Row(
                    children: [
                      Text_Widget(text: 'Follow Up: ', fontSize: font10),
                      Consumer<SalesExecutiveProvider>(
                          builder: (context45,provider,child) {
                            return Text_Widget(text: provider.outputDateFormat.format(data!.followUpDate), fontSize: font10);
                          }
                      )
                    ],
                  ),
                )
              ],
            ),
            sizedBoxHT8,
            sizedBoxHT8,
            Row(
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.corporate_fare_outlined,
                      color: black0000,
                      size: 24,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: SizedBox(
                        width: width/1.45,
                        child: Text_Widget(
                          text: data!.buildingName,
                          fontSize: font14,
                          fontweight: wt500,
                        ),
                      ),
                    )
                  ],
                ),
                data!.isPetBottleCustomer == 'YES'? Image.asset('assets/petBottles/petBottleCustomerIcon.png',scale: 27,):SizedBox(),
              ],
            ),
            sizedBoxHT15,
            CustomerCardWidget(
              items: data,
                // showCustomerId: false, roomNumber: '501'
            )
          ],
        ),
      ]),
    );
  }
}




void showFollowUpDateDialog(BuildContext context,String enquiryId,var initialDate) {
  showDialog(
    context: context,
    builder: (BuildContext context56) => AlertDialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 15),
      backgroundColor: const Color(0xFFF4F4F4), // whiteF4F4
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Align(
            alignment: Alignment.center,
            child: Text(
              "Update Next Follow-Up",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Text(
              "Next Follow Up Date",
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          Consumer<SalesExecutiveProvider>(
            builder: (context45, provider, child) {
              return TextFormField(
                readOnly: true,
                onTap: () => provider.followupPickDate(context,initialDate),
                controller: provider.enquiryCustomerFollowUpDateCt,
                style: const TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
                decoration: InputDecoration(
                  fillColor: Colors.white,
                  filled: true,
                  hintText: 'Select Date',
                  suffixIcon: InkWell(
                    onTap: () => provider.followupPickDate(context,initialDate),
                    child: const Icon(
                      Icons.calendar_month_outlined,
                      color: Colors.black,
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Text(
              "Remark",
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          Consumer<SalesExecutiveProvider>(
              builder: (context58, provider, child) {
              return TextField(
                controller:provider.enquiryCustomerRemarkCt,
                decoration: InputDecoration(
                  fillColor: Colors.white,
                  filled: true,
                  hintStyle: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                  hintText: 'Remark',
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              );
            }
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                  child: SecondaryButton_Widget(
                      text: 'Cancel',
                      onPressed: () {
                        back(context);
                      })),
              sizedBoxWT10,
              Expanded(
                  child:  Consumer<SalesExecutiveProvider>(
                      builder: (context234,provider,child) {
                        return PrimaryButton_Widget(
                            text: 'Update',
                            onPressed: () {
                              if(provider.enquiryCustomerFollowUpDateCt.text.isNotEmpty){
                                provider.updateNextFollowUpDate(enquiryId,context);
                                back(context);
                              }else{
                                ScaffoldMessenger.of(context).clearSnackBars();
                                final screenHeight = MediaQuery.of(context).size.height;
                                final safeBottomMargin = screenHeight * 0.7;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    duration: const Duration(seconds: 3),
                                    content: const Text(
                                      'Please pick date',
                                      style: TextStyle(fontSize: 15),
                                    ),
                                    backgroundColor: Colors.red,
                                    dismissDirection: DismissDirection.up,
                                    behavior: SnackBarBehavior.floating,
                                    margin: EdgeInsets.only(
                                      bottom: safeBottomMargin,
                                      left: 10,
                                      right: 10,
                                    ),
                                  ),
                                );
                              }

                            }
                            );
                      }
                  ))
            ],
          )
        ],
      ),
    ),
  );
}

void showEditFollowUpDateDialog(BuildContext context,String enquiryId,var initialDate) {
  showDialog(
    context: context,
    builder: (BuildContext context56) => AlertDialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 15),
      backgroundColor: const Color(0xFFF4F4F4), // whiteF4F4
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Align(
            alignment: Alignment.center,
            child: Text(
              "Edit Follow-Up",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Text(
              "Next Up Date",
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          Consumer<SalesExecutiveProvider>(
            builder: (context45, provider, child) {
              return TextFormField(
                readOnly: true,
                onTap: () => provider.followupPickDate(context,initialDate),
                controller: provider.enquiryCustomerFollowUpDateCt,
                style: const TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
                decoration: InputDecoration(
                  fillColor: Colors.white,
                  filled: true,
                  hintText: 'Select Date',
                  suffixIcon: InkWell(
                    onTap: () => provider.followupPickDate(context,initialDate),
                    child: const Icon(
                      Icons.calendar_month_outlined,
                      color: Colors.black,
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: Text(
              "Remark",
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          Consumer<SalesExecutiveProvider>(
              builder: (context58, provider, child) {
              return TextField(
                controller:provider.enquiryCustomerRemarkCt,
                decoration: InputDecoration(
                  fillColor: Colors.white,
                  filled: true,
                  hintStyle: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                  hintText: 'Remark',
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              );
            }
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                  child: SecondaryButton_Widget(
                      text: 'Cancel',
                      onPressed: () {
                        back(context);
                      })),
              sizedBoxWT10,
              Expanded(
                  child:  Consumer<SalesExecutiveProvider>(
                      builder: (context234,provider,child) {
                        return PrimaryButton_Widget(
                            text: 'Update',
                            onPressed: () {
                              if(provider.enquiryCustomerFollowUpDateCt.text.isNotEmpty){
                                // provider.updateNextFollowUpDate(enquiryId,context);
                                provider.editNextFollowUpDate(enquiryId,context);

                                back(context);
                              }else{
                                ScaffoldMessenger.of(context).clearSnackBars();
                                final screenHeight = MediaQuery.of(context).size.height;
                                final safeBottomMargin = screenHeight * 0.7;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    duration: const Duration(seconds: 3),
                                    content: const Text(
                                      'Please pick date',
                                      style: TextStyle(fontSize: 15),
                                    ),
                                    backgroundColor: Colors.red,
                                    dismissDirection: DismissDirection.up,
                                    behavior: SnackBarBehavior.floating,
                                    margin: EdgeInsets.only(
                                      bottom: safeBottomMargin,
                                      left: 10,
                                      right: 10,
                                    ),
                                  ),
                                );
                              }

                            }
                            );
                      }
                  ))
            ],
          )
        ],
      ),
    ),
  );
}
