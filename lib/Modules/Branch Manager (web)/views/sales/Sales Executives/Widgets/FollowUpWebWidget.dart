import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'dart:math';

// Constants and utilities
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';

// Controllers and models
import 'package:riviere/Modules/Sales Executive/controller/salesExecutiveHomeScreenProvider.dart';
import 'package:riviere/Modules/Sales Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales Executive/models/EnquiryModel.dart';

// Custom widgets
import 'package:riviere/Widgets/buttonWidgets/containerButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

// Clipper or additional UI component
import 'package:riviere/roomClipper.dart';

import '../../../../../Driver/Provider/Driver_provider.dart';
import '../../../../../Sales Executive/views/homeScreen/widgets/followUpHomeContainer.dart';


class FollowUpWebWidget extends StatelessWidget {
  final VoidCallback? onPressed;
  EnquiryModel? data;

  FollowUpWebWidget({super.key, this.onPressed, this.data});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double containerWidth = constraints.maxWidth > 600 ? 600 : constraints.maxWidth - 32;
        return Center(
          child: Container(
            width: containerWidth,
            padding: EdgeInsets.symmetric(horizontal: constraints.maxWidth > 600 ? 24 : 10, vertical: 18),
            margin: EdgeInsets.only(left: 16, right: 16, top: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: whiteFFFF,
              boxShadow: [
                if (constraints.maxWidth > 600)
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Main content column
                Column(
                  children: [
                    Consumer2<SalesExecutiveHomeScreenProvider, SalesExecutiveProvider>(
                      builder: (context23, provider, saleExPro, child) {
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
                                        ? const ImageIcon(AssetImage('assets/icons/person.png'), color: blue3F9D, size: 13)
                                        : data!.customerCategory == 'Corporate Customer'
                                        ? const ImageIcon(AssetImage('assets/icons/corporate.png'), color: blue3F9D, size: 13)
                                        : data!.customerCategory == 'Shop'
                                        ? const ImageIcon(AssetImage('assets/icons/shop.png'), color: blue3F9D, size: 13)
                                        : const ImageIcon(AssetImage('assets/icons/watchman.png'), color: blue3F9D, size: 13),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                                    child: Text_Widget(
                                      text: data!.customerCategory,
                                      fontSize: font11,
                                      color: blue3F9D,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            provider.showEditButton == false && data!.followUpStatus == "NOT_VIEWED"
                                ?
                            //     InkWell(
                            //   onTap: () {
                            //     // saleExPro.clearPickUpControllers();
                            //     // showFollowUpDateDialog(context, data!.enquiryId, DateTime.now());
                            //   },
                            //   child: MouseRegion(
                            //     cursor: SystemMouseCursors.click,
                            //     child: Container(
                            //       height: 36,
                            //       padding: const EdgeInsets.symmetric(horizontal: 14),
                            //       decoration: BoxDecoration(
                            //           color: blue8ED0,
                            //           borderRadius: BorderRadius.circular(11)),
                            //       child: Center(
                            //         child: Text_Widget(
                            //           text: 'Update Next Follow Up',
                            //           color: whiteFFFF,
                            //           fontSize: 12,
                            //           fontweight: wt400,
                            //         ),
                            //       ),
                            //     ),
                            //   ),
                            // )
                            SizedBox()
                                : Row(
                              children: [
                                const Icon(Icons.calendar_month_outlined),
                                sizedBoxWT3,
                                Text(saleExPro.outputDateFormat.format(data!.followUpDate)),
                                sizedBoxWT3,
                                SizedBox(
                                  height: 28,
                                  width: 48,
                                  child: ContainerButton_Widget(
                                    label: 'Edit',
                                    backgroundColor: blue3F9D,
                                    fontSize: font10,
                                    onPressed: onPressed ??
                                            () {
                                          saleExPro.editFollowUpDate(data!.followUpDate, data!.remark);
                                          showEditFollowUpDateDialog(context, data!.enquiryId, data!.followUpDate);
                                        },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    ),
                    sizedBoxHT8,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            color: greyF3F3,
                          ),
                          child: Row(
                            children: [
                              Text_Widget(text: 'Enquiry: ', fontSize: font10),
                              Consumer<SalesExecutiveProvider>(
                                builder: (context45, provider, child) {
                                  return Text_Widget(text: provider.outputDateFormat.format(data!.enquiryDate), fontSize: font10);
                                },
                              )
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            color: greyF3F3,
                          ),
                          child: Row(
                            children: [
                              Text_Widget(text: 'Follow Up: ', fontSize: font10),
                              Consumer<SalesExecutiveProvider>(
                                  builder: (context45, provider, child) {
                                    return Text_Widget(text: provider.outputDateFormat.format(data!.followUpDate), fontSize: font10);
                                  }),
                            ],
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT8,
                    sizedBoxHT8,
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
                            width: containerWidth*0.4,
                            child: Text_Widget(
                              text: data!.buildingName,
                              fontSize: font14,
                              fontweight: wt500,
                              // maxLines: 2,
                              // overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT15,
                    CustomerCardWidget(items: data),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
class CustomerCardWidget extends StatelessWidget {
  CustomerCardWidget({
    super.key,
    this.items,
    this.showContactButtons,
    this.showCustomerId = true,
  });

  final EnquiryModel? items;
  final bool? showContactButtons;
  final bool showCustomerId;

  @override
  Widget build(BuildContext context) {
    final enquiry = items ?? EnquiryModel.dummy();
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<DriverProvider>(builder: (context48, value, child) {
      return Padding(
        padding: const EdgeInsets.only(top: 10.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Stack(
                  children: [
                    Container(
                      height: 60,
                      width: width*0.1,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10),
                          topRight: Radius.circular(10),
                        ),
                        color: blue8ED0,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text_Widget(
                            text: enquiry.roomNumber.isNotEmpty
                                ? 'Room'
                                : 'Floor',
                            maxLine: 1,
                            textOverflow: TextOverflow.ellipsis,
                            fontSize: font14,
                            color: whiteFFFF,
                            fontweight: wt500,
                          ),
                          Builder(builder: (_) {
                            final displayText = enquiry.roomNumber.isNotEmpty
                                ? enquiry.roomNumber.toString()
                                : enquiry.floor.toString();
                            final shortText = displayText.substring(
                                0, displayText.length.clamp(0, 5));
                            return  Text_Widget(
                              text: shortText,
                              fontSize: 20,
                              fontweight: wt700,
                              color: whiteFFFF,
                            );
                          }),
                        ],
                      ),
                    ),
                    Positioned(
                      top: -2,
                      left: 20,
                      right: 20,
                      child: ClipRRect(
                        borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(2),
                            bottomRight: Radius.circular(2)),
                        child: Container(
                          height: 4,
                          width: 15,
                          decoration: const BoxDecoration(
                            color: whiteFFFF,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                Stack(
                  children: [
                    Container(
                      height: 28,
                      width: width*0.1,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(10),
                          bottomRight: Radius.circular(10),
                        ),
                        color: blue8ED0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/icons/water_bottle.png",
                            scale: 3.5,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: (enquiry.enquiryStatus == "SAVED" ||
                                enquiry.enquiryStatus == "FOLLOW_UP")
                                ? enquiry.requiredBottles.toString()
                                : enquiry.dsrBottles.toString(),
                            fontSize: font16,
                            color: whiteFFFF,
                            fontweight: wt600,
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      bottom: -2,
                      left: 15,
                      right: 15,
                      child: ClipRRect(
                        borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(2),
                            topRight: Radius.circular(2)),
                        child: Container(
                          height: 4,
                          width: 20,
                          decoration: const BoxDecoration(
                            color: whiteFFFF,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ],
            ),
            const SizedBox(
              width: 14,
            ),
            Expanded(
              child: Column(
                children: [
                  Container(
                    // width: width / 1.44,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: const Color.fromARGB(125, 244, 244, 245),
                    ),
                    padding:
                    const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                            text: enquiry.customerName,
                            color: black0000,
                            fontweight: wt500,
                            fontSize: font13),
                        sizedBoxHT5,
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: enquiry.customerPhone,
                                    fontSize: font13,
                                    color: grey5A5A,
                                    textOverflow: TextOverflow
                                        .ellipsis, // Truncate with ellipsis if too long
                                  ),
                                  enquiry.enquiryStatus == "SALE"
                                      ? Text_Widget(
                                    text: enquiry.customerId,
                                    fontSize: font13,
                                    color: grey5A5A,
                                    textOverflow: TextOverflow
                                        .ellipsis, // Truncate with ellipsis
                                  )
                                      : const SizedBox(),
                                ],
                              ),
                            ),
                            Column(
                              children: [
                                showContactButtons == true
                                    ? SizedBox()
                                    : SizedBox(),
                              ],
                            ),
                            Text_Widget(
                              text:
                              "${enquiry.customerPrice.toStringAsFixed(1)} AED",
                              fontSize: 13.5,
                              fontweight: wt600,
                              color: blue3F9D,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 13,
                  ),
                  FittedBox(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 5, horizontal: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: const Color.fromARGB(125, 244, 244, 245),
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
                                text: enquiry.buildingNumber,
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ),
                        enquiry.floor.isNotEmpty
                            ? Container(
                          margin: const EdgeInsets.only(left: 10),
                          padding: const EdgeInsets.symmetric(
                              vertical: 5, horizontal: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color:
                            const Color.fromARGB(125, 244, 244, 245),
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
                                text: enquiry.floor.toString(),
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        )
                            : const SizedBox.shrink(),
                        const SizedBox(
                          width: 10,
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 4, horizontal: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: const Color.fromARGB(125, 244, 244, 245),
                          ),
                          child: Row(
                            children: [
                              Text_Widget(
                                text: 'Route',
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                              const SizedBox(
                                width: 2,
                              ),
                              Text_Widget(
                                text: enquiry.route,
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}
