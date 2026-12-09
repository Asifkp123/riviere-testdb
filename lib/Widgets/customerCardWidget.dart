import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../Modules/Sales Executive/models/EnquiryModel.dart';
import '../Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import '../Modules/SalesManager/modelsScreen/percentage_Model.dart';

class CustomerCardWidget extends StatelessWidget {
  CustomerCardWidget({
    super.key,
    this.items,
    this.showContactButtons,
    this.showCustomerId = true,
    this.fromPhoneOrder = false,
    this.shareToDriverWidget,
  });

  final EnquiryModel? items;
  final bool? showContactButtons;
  final bool showCustomerId;
  final bool fromPhoneOrder;
  final Widget? shareToDriverWidget;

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
                      width: width / 5.5,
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
                            return Text_Widget(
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
                      width: width / 5.5,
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
                if (_hasImage(enquiry.transactionImage)) ...[
                  const SizedBox(height: 8),
                  InkWell(
                    onTap: () =>
                        _showImageDialog(context, enquiry.transactionImage),
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border:
                            Border.all(color: Colors.blue.shade200, width: 1.5),
                        color: const Color(0xffF4F4F4),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: _buildImageWidget(enquiry.transactionImage,
                            fit: BoxFit.cover),
                      ),
                    ),
                  ),
                ],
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
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Text_Widget(
                                  text: enquiry.customerName,
                                  color: black0000,
                                  fontweight: wt500,
                                  fontSize: font13),
                            ),
                          ],
                        ),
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
                                  // enquiry.enquiryStatus == "SALE"
                                  Text_Widget(
                                    text: enquiry.customerCode.trim().isNotEmpty
                                        ? enquiry.customerCode
                                        : enquiry.customerId,
                                    fontSize: font13,
                                    color: grey5A5A,
                                    textOverflow: TextOverflow
                                        .ellipsis, // Truncate with ellipsis
                                  )
                                  // : const SizedBox(),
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
                                  "${enquiry.customerPrice.toStringAsFixed(2)} AED",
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
                    height: 5,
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
                                size: 12,
                              ),
                              const SizedBox(
                                width: 2,
                              ),
                              Text_Widget(
                                text: enquiry.buildingNumber,
                                fontSize: font12,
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
                                      scale: 4.2,
                                    ),
                                    const SizedBox(
                                      width: 2,
                                    ),
                                    Text_Widget(
                                      text: enquiry.floor.toString(),
                                      fontSize: font12,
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
                                fontSize: font12,
                                fontweight: wt500,
                              ),
                              const SizedBox(
                                width: 2,
                              ),
                              Text_Widget(
                                text: enquiry.route,
                                fontSize: font12,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  sizedBoxHT5,
                  fromPhoneOrder
                      ? Align(
                          // alignment: Alignment.centerLeft,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 8, horizontal: 12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: const Color.fromARGB(125, 244, 244, 245),
                            ),
                            // width: width/2.5,
                            child: SizedBox(
                              width: width / 1.8,
                              child: Text_Widget(
                                text: enquiry.serviceDay.isNotEmpty
                                    ? enquiry.serviceDay.map((day) {
                                        final d = day.toString().toUpperCase();
                                        const map = {
                                          'MONDAY': 'Mon',
                                          'TUESDAY': 'Tue',
                                          'WEDNESDAY': 'Wed',
                                          'THURSDAY': 'Thu',
                                          'FRIDAY': 'Fri',
                                          'SATURDAY': 'Sat',
                                          'SUNDAY': 'Sun',
                                        };
                                        return map[d] ?? d;
                                      }).join(', ')
                                    : '',
                                fontSize: font12,
                                fontweight: wt500,
                              ),
                            ),
                          ),
                        )
                      : Align(
                          // alignment: Alignment.centerLeft,
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.end,
                                children: [
                                  Flexible(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 8, horizontal: 12),
                                      decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(12),
                                        color: const Color.fromARGB(
                                            125, 244, 244, 245),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          SizedBox(
                                              height: 14,
                                              width: 14,
                                              child: Image.asset(
                                                  'assets/adminImages/locations.png')),
                                          sizedBoxWT3,
                                          Flexible(
                                            child: Text_Widget(
                                              text: enquiry.location,
                                              fontSize: font12,
                                              fontweight: wt500,
                                              
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  if (shareToDriverWidget != null) ...[
                                    const SizedBox(width: 8),
                                    shareToDriverWidget!,
                                  ],
                                ],
                              ),
                              sizedBoxHT10,
                            ],
                          ),
                        ),
                  sizedBoxHT5,
                  if (fromPhoneOrder)
                    Align(
                      // alignment: Alignment.centerLeft,
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 8, horizontal: 12),
                                  decoration: BoxDecoration(
                                    borderRadius:
                                        BorderRadius.circular(12),
                                    color: const Color.fromARGB(
                                        125, 244, 244, 245),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment:
                                        MainAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                          height: 14,
                                          width: 14,
                                          child: Image.asset(
                                              'assets/adminImages/locations.png')),
                                      sizedBoxWT3,
                                      Flexible(
                                        child: Text_Widget(
                                          text:enquiry.location,
                                          fontSize: font12,
                                          fontweight: wt500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (shareToDriverWidget != null) ...[
                            sizedBoxHT10,
                            shareToDriverWidget!,
                          ],
                          sizedBoxHT10,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              if (enquiry.paymentMode
                                  .toLowerCase()
                                  .contains("payment link"))
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE8F5E9),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                        color: const Color(0xFF81C784),
                                        width: 1),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.link,
                                        size: 12,
                                        color: Color(0xFF2E7D32),
                                      ),
                                      const SizedBox(width: 3),
                                      Text_Widget(
                                        text: "Payment Link",
                                        fontSize: font11,
                                        fontweight: wt600,
                                        color: const Color(0xFF2E7D32),
                                      ),
                                    ],
                                  ),
                                ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    DateFormat('dd/MM/yyyy hh:mm a').format(
                                      DateTime.parse(
                                          enquiry.enquiryDate.toString()),
                                    ),
                                    style: const TextStyle(fontSize: 10),
                                  ),
                                  if (enquiry.addedByDesignation.isNotEmpty) ...[
                                    const SizedBox(height: 3),
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          "Added by - ${enquiry.addedByDesignation}",
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                        ),
                                        if (enquiry.addedByDesignation
                                                .toLowerCase()
                                                .contains('executive') &&
                                            enquiry.executivePhone.isNotEmpty) ...[
                                          const SizedBox(width: 12),
                                          InkWell(
                                            borderRadius:
                                                BorderRadius.circular(20),
                                            onTap: () async {
                                              final Uri phoneUri = Uri.parse(
                                                  "tel:${enquiry.executivePhone}");
                                              if (await canLaunchUrl(phoneUri)) {
                                                await launchUrl(
                                                  phoneUri,
                                                  mode: LaunchMode
                                                      .externalApplication,
                                                );
                                              }
                                            },
                                            child: Container(
                                              padding: const EdgeInsets.all(6),
                                              decoration: BoxDecoration(
                                                color: blueF3FF,
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                                border: Border.all(
                                                  color:
                                                      blue3F9D.withOpacity(0.4),
                                                  width: 1,
                                                ),
                                              ),
                                              child: const Icon(
                                                Icons.call,
                                                size: 18,
                                                color: blue3F9D,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ],
                                  if (fromPhoneOrder &&
                                      enquiry.addedByName.isNotEmpty) ...[
                                    const SizedBox(height: 3),
                                    Text(
                                      "Added by name - ${enquiry.addedByName}",
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ],
                                ],

                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  // if (fromPhoneOrder) sizedBoxHT5,
                  // SizedBox(
                  //   height: 16,
                  //   child: SingleChildScrollView(
                  //     scrollDirection: Axis.horizontal,
                  //     child: Text(
                  //       textAlign: TextAlign.start,
                  //       enquiry.commonCustomerRemark,
                  //       style: const TextStyle(
                  //         fontSize: 12,
                  //         fontWeight: FontWeight.w600,
                  //         color: blue3F9D,
                  //       ),
                  //     ),
                  //   ),
                  // ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  bool _hasImage(dynamic img) {
    if (img == null) return false;
    if (img is Uint8List) return img.isNotEmpty;
    if (img is Blob) return img.bytes.isNotEmpty;
    if (img is String) return img.trim().isNotEmpty;
    return false;
  }

  Widget _buildImageWidget(dynamic img, {BoxFit fit = BoxFit.cover}) {
    if (img == null) return const SizedBox();
    if (img is Uint8List) {
      return Image.memory(img, fit: fit, filterQuality: FilterQuality.high);
    }
    if (img is Blob) {
      return Image.memory(img.bytes,
          fit: fit, filterQuality: FilterQuality.high);
    }
    if (img is String && img.isNotEmpty) {
      if (img.startsWith('http')) {
        return Image.network(img,
            fit: fit, errorBuilder: (_, __, ___) => const SizedBox());
      }
    }
    return const SizedBox();
  }

  void _showImageDialog(BuildContext context, dynamic img) {
    showDialog(
      context: context,
      barrierColor: Colors.black87,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.all(20),
          child: Container(
            constraints: const BoxConstraints(
              maxWidth: 700,
              maxHeight: 750,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 12, 12),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Transaction Document',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close),
                        tooltip: 'Close',
                      ),
                    ],
                  ),
                ),

                // Image
                Flexible(
                  child: Container(
                    width: double.infinity,
                    color: Colors.grey.shade100,
                    padding: const EdgeInsets.all(16),
                    child: InteractiveViewer(
                      minScale: 0.5,
                      maxScale: 5,
                      child: _buildImageWidget(
                        img,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),

                // Bottom hint
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.zoom_in,
                        size: 16,
                        color: Colors.grey.shade600,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Pinch to zoom',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// sales Manager app..... For Sales Executive.......
class CustomerCardWidgetAdmin extends StatelessWidget {
  final CustomerModel? items;
  final bool showCustomerId;
  final bool showContactButtons; // Made non-nullable with default value

  const CustomerCardWidgetAdmin({
    super.key,
    this.items,
    this.showContactButtons = false, // Default to false
    this.showCustomerId = true,
  });

  @override
  Widget build(BuildContext context) {
    final enquiry = items != null
        ? EnquiryModel.fromCustomer(items!)
        : EnquiryModel.dummy();
    final width = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.only(top: 10.0),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Column(
          children: [
            Stack(
              children: [
                Container(
                  height: 60,
                  width: width * 0.18, // Responsive width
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
                      Text(
                        enquiry.roomNumber.isNotEmpty ? 'Room' : 'Floor',
                        style: TextStyle(
                          fontSize: font14,
                          color: whiteFFFF,
                          fontWeight: wt500,
                        ),
                      ),
                      Builder(
                        builder: (_) {
                          final displayText = enquiry.roomNumber.isNotEmpty
                              ? enquiry.roomNumber.toString()
                              : enquiry.floor.toString();
                          final shortText = displayText.substring(
                              0, displayText.length.clamp(0, 4));
                          return Text(
                            shortText,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: wt700,
                              color: whiteFFFF,
                            ),
                          );
                        },
                      ),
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
                      bottomRight: Radius.circular(2),
                    ),
                    child: Container(
                      height: 4,
                      width: 15,
                      decoration: const BoxDecoration(color: whiteFFFF),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Stack(
              children: [
                Container(
                  height: 28,
                  width: width * 0.18,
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
                      Text(
                        (enquiry.enquiryStatus == "SAVED" ||
                                enquiry.enquiryStatus == "FOLLOW_UP")
                            ? enquiry.requiredBottles.toString()
                            : enquiry.dsrBottles.toString(),
                        style: TextStyle(
                          fontSize: font16,
                          color: whiteFFFF,
                          fontWeight: wt600,
                        ),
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
                      topRight: Radius.circular(2),
                    ),
                    child: Container(
                      height: 4,
                      width: 20,
                      decoration: const BoxDecoration(color: whiteFFFF),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: const Color.fromARGB(125, 244, 244, 245),
                ),
                padding:
                    const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      enquiry.customerName ?? 'Unknown',
                      style: TextStyle(
                        color: black0000,
                        fontWeight: wt500,
                        fontSize: font13,
                      ),
                    ),
                    sizedBoxHT5,
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                enquiry.customerPhone ?? 'N/A',
                                style: TextStyle(
                                  fontSize: font13,
                                  color: grey5A5A,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (enquiry.enquiryStatus == "SALE" &&
                                  showCustomerId)
                                Text(
                                  (enquiry.customerCode.isNotEmpty
                                          ? enquiry.customerCode
                                          : enquiry.customerId) ??
                                      'N/A',
                                  style: TextStyle(
                                    fontSize: font13,
                                    color: grey5A5A,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        if (showContactButtons)
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.call, size: 20),
                                onPressed: () {
                                  // Implement call functionality
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.message, size: 20),
                                onPressed: () {
                                  // Implement message functionality
                                },
                              ),
                            ],
                          ),
                        Text(
                          "${enquiry.customerPrice.toStringAsFixed(2)} AED",
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: wt600,
                            color: blue3F9D,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              sizedBoxHT13,
              Wrap(
                spacing: 10,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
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
                        const SizedBox(width: 2),
                        Text(
                          enquiry.buildingNumber ?? 'N/A',
                          style: TextStyle(
                            fontSize: font14,
                            fontWeight: wt500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (enquiry.floor.isNotEmpty)
                    Container(
                      margin: const EdgeInsets.only(left: 10),
                      padding: const EdgeInsets.symmetric(
                          vertical: 5, horizontal: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: const Color.fromARGB(125, 244, 244, 245),
                      ),
                      child: Row(
                        children: [
                          Image.asset(
                            "assets/icons/stacks.png",
                            scale: 4,
                          ),
                          const SizedBox(width: 2),
                          Text(
                            enquiry.floor.toString(),
                            style: TextStyle(
                              fontSize: font14,
                              fontWeight: wt500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(width: 10),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: const Color.fromARGB(125, 244, 244, 245),
                    ),
                    child: Row(
                      children: [
                        Text(
                          'Route',
                          style: TextStyle(
                            fontSize: font14,
                            fontWeight: wt500,
                          ),
                        ),
                        const SizedBox(width: 2),
                        Text(
                          enquiry.route ?? 'N/A',
                          style: TextStyle(
                            fontSize: font14,
                            fontWeight: wt500,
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
      ]),
    );
  }
}

class CustomerCardWidgetSalesManagerSalesExecutiveEnquiry
    extends StatelessWidget {
  CustomerCardWidgetSalesManagerSalesExecutiveEnquiry({
    super.key,
    this.showContactButtons,
    this.showCustomerId = true,
    required this.items,
  });

  final EnquiryModel items;
  final bool? showContactButtons;
  final bool showCustomerId;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SalesManagerMainProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesManagerMainProvider>(
        builder: (context48, value, child) {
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
                      width: width / 5.5,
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
                            text: items.customerCategory == "Residence Customer"
                                ? 'Room'
                                : 'Floor',
                            fontSize: font14,
                            color: whiteFFFF,
                            fontweight: wt500,
                          ),
                          Text_Widget(
                            text: items.customerCategory == "Residence Customer"
                                ? items.roomNumber.toString()
                                : items.floor.toString(),
                            fontSize: 20,
                            fontweight: wt700,
                            color: whiteFFFF,
                          ),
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
                      width: width / 5.5,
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
                            text: items.enquiryStatus == "SAVED"
                                ? items.requiredBottles.toString()
                                : items.dsrBottles.toString(),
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
                            text: items.customerName,
                            color: black0000,
                            fontweight: wt500,
                            fontSize: font13),
                        sizedBoxHT5,
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: items.customerPhone.toString(),
                                  fontSize: font13,
                                  color: grey5A5A,
                                ),
                                if (showCustomerId)
                                  Text_Widget(
                                    text: items.customerCode.isNotEmpty
                                        ? items.customerCode
                                        : items.customerId,
                                    fontSize: font13,
                                    color: grey5A5A,
                                    textOverflow: TextOverflow.ellipsis,
                                  ),
                              ],
                            ),
                            Column(
                              children: [
                                showContactButtons == true
                                    ? SizedBox()
                                    : SizedBox(),
                              ],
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
                                text: items.buildingNumber.toString(),
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ),
                        provider.currentCategoryId == "Residence Customer"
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
                                      text: items.buildingNumber.toString(),
                                      fontSize: font14,
                                      fontweight: wt500,
                                    ),
                                  ],
                                ),
                              )
                            : const SizedBox.shrink(),
                        Container(
                          margin: const EdgeInsets.only(left: 10),
                          padding: const EdgeInsets.symmetric(
                              vertical: 5, horizontal: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: const Color.fromARGB(125, 244, 244, 245),
                          ),
                          child: Row(
                            children: [
                              Image.asset(
                                "assets/icons/floor.png",
                                scale: 5,
                              ),
                              const SizedBox(
                                width: 2,
                              ),
                              Text_Widget(
                                text: items.floor.toString(),
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ),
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
                                text: items.route.toString(),
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ),
                        sizedBoxWT10,
                        Text_Widget(
                          text: items.customerPrice.toString(),
                          fontSize: 13.5,
                          fontweight: wt600,
                          color: blue3F9D,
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

class EnqueryDetailCardSalesExecutive extends StatelessWidget {
  final String name;
  final String phone;
  final String buildingNumber;
  final String roomNumber;
  final String floor;
  final String categoriName;

  const EnqueryDetailCardSalesExecutive({
    super.key,
    required this.name,
    required this.phone,
    required this.buildingNumber,
    required this.roomNumber,
    required this.floor,
    required this.categoriName,
    required this.showRedGreenIcon,
  });

  final bool showRedGreenIcon;

  @override
  Widget build(BuildContext context) {
    final man = Provider.of<SalesManagerMainProvider>(context);
    var width = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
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
                      child: man.currentCategoryId == "Residence Customer"
                          ? Icon(
                              CupertinoIcons.person,
                              color: Colors.blue,
                              size: 13,
                            )
                          : man.currentCategoryId == "Corporate Customer"
                              ? Image.asset(
                                  "assets/icons/corporate.png",
                                  scale: 2.5,
                                  color: blue3F9D,
                                )
                              : man.currentCategoryId == "Shop"
                                  ? Image.asset(
                                      "assets/icons/shop.png",
                                      scale: 2.5,
                                      color: blue3F9D,
                                    )
                                  : Image.asset(
                                      "assets/icons/watchman.png",
                                      scale: 2.5,
                                      color: blue3F9D,
                                    ),
                    ),
                    Padding(
                      padding:
                          const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                      child: Text_Widget(
                        text: categoriName,
                        fontSize: font11,
                        color: blue3F9D,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          sizedBoxHT10,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                    child: FittedBox(
                      fit: BoxFit.contain,
                      child: Container(
                        width: width / 1.44,
                        child: Text_Widget(
                          text: buildingNumber,
                          fontSize: font14,
                          fontweight: wt500,
                          textOverflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  )
                ],
              ),
              Container()
            ],
          ),
          sizedBoxHT5,
          // CustomerCardWidgetSalesManager(
          //   showCustomerId: false,
          //   showContactButtons: false,
          //   items: items,
          // ),
        ],
      ),
    );
  }
}
