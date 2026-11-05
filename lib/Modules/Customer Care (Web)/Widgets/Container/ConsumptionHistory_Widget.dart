import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../Controllers/activityLogsProvider.dart';
import '../../modalClass/Ticket.dart';
import '../../views/consumption_history/consumption_history_log.dart';
class ConsumptionHistory_Widget extends StatelessWidget {
  const ConsumptionHistory_Widget({super.key});
  String _formatDateStringToWords(dynamic rawVal) {
    if (rawVal == null) return "-";
    String str = rawVal.toString().trim();
    if (str.isEmpty || str == '-' || str == 'null' || str == 'N/A' || str == '---') return "-";

    try {
      if (rawVal is Timestamp) {
        return DateFormat('dd MMMM yyyy').format(rawVal.toDate());
      }
      if (rawVal is DateTime) {
        return DateFormat('dd MMMM yyyy').format(rawVal);
      }

      final ts = int.tryParse(str);
      if (ts != null && ts > 0) {
        DateTime dt = ts.toString().length == 10
            ? DateTime.fromMillisecondsSinceEpoch(ts * 1000)
            : DateTime.fromMillisecondsSinceEpoch(ts);
        final uaeDt = dt.toUtc().add(const Duration(hours: 4));
        return DateFormat('dd MMMM yyyy').format(uaeDt);
      }

      DateTime? dt = DateTime.tryParse(str);
      if (dt == null) {
        try {
          dt = DateFormat('dd-MM-yyyy').parse(str);
        } catch (_) {}
      }
      if (dt == null) {
        try {
          dt = DateFormat('dd/MM/yyyy').parse(str);
        } catch (_) {}
      }
      if (dt == null) {
        try {
          dt = DateFormat('dd MMM yyyy').parse(str);
        } catch (_) {}
      }
      if (dt == null) {
        try {
          dt = DateFormat('dd MMMM yyyy').parse(str);
        } catch (_) {}
      }
      if (dt == null) {
        try {
          dt = DateFormat('yyyy/MM/dd').parse(str);
        } catch (_) {}
      }
      if (dt == null) {
        try {
          dt = DateFormat('yyyy-MM-dd HH:mm:ss').parse(str);
        } catch (_) {}
      }
      if (dt == null) {
        try {
          dt = DateFormat('dd-MM-yyyy HH:mm:ss').parse(str);
        } catch (_) {}
      }

      if (dt != null) {
        return DateFormat('dd MMMM yyyy').format(dt);
      }
    } catch (_) {}

    return str;
  }

  String _formatTimeString(dynamic rawVal) {
    if (rawVal == null) return "-";
    String str = rawVal.toString().trim();
    if (str.isEmpty || str == '-' || str == 'null' || str == 'N/A' || str == '---') return "-";

    try {
      final timeTs = int.tryParse(str);
      if (timeTs != null && timeTs > 0) {
        DateTime dt = timeTs.toString().length == 10
            ? DateTime.fromMillisecondsSinceEpoch(timeTs * 1000)
            : DateTime.fromMillisecondsSinceEpoch(timeTs);
        final uaeDt = dt.toUtc().add(const Duration(hours: 4));
        return DateFormat('hh:mm a').format(uaeDt);
      }

      DateTime? dt = DateTime.tryParse(str);
      if (dt != null && (dt.hour != 0 || dt.minute != 0 || dt.second != 0)) {
        return DateFormat('hh:mm a').format(dt);
      }

      try {
        DateTime parsedT = DateFormat('hh:mm a').parse(str);
        return DateFormat('hh:mm a').format(parsedT);
      } catch (_) {}
      try {
        DateTime parsedT = DateFormat('h:mm a').parse(str);
        return DateFormat('hh:mm a').format(parsedT);
      } catch (_) {}
      try {
        DateTime parsedT = DateFormat('HH:mm:ss').parse(str);
        return DateFormat('hh:mm a').format(parsedT);
      } catch (_) {}
      try {
        DateTime parsedT = DateFormat('HH:mm').parse(str);
        return DateFormat('hh:mm a').format(parsedT);
      } catch (_) {}
    } catch (_) {}

    return str;
  }

  String _formatConsumptionDateTime(ConsumptionModel item) {
    try {
      if (item.addedDate.millisecondsSinceEpoch > 0 && item.addedDate.year > 1970) {
        return DateFormat('dd MMMM yyyy, hh:mm a').format(item.addedDate);
      }
    } catch (_) {}

    String dateStr = item.date.trim();
    String timeStr = item.time.trim();
    if (dateStr.isNotEmpty && dateStr != '-') {
      String formattedDate = _formatDateStringToWords(dateStr);
      if (timeStr.isNotEmpty && timeStr != '-') {
        String formattedTime = _formatTimeString(timeStr);
        return '$formattedDate, $formattedTime';
      }
      return formattedDate;
    }
    return "-";
  }


  // Helper function to check if FOC is the only item (no other items present)
  bool _shouldShowZeroForFOC(ConsumptionModel item) {
    // If no FOC bottles, don't show 0
    if (item.focBottles == null || item.focBottles <= 0) {
      return false;
    }
    
    // Check if there are any other items besides FOC
    bool hasDeposit = item.fiveGallonBottle != null && 
                      item.fiveGallonBottle!.isNotEmpty &&
                      item.fiveGallonBottle!.containsKey('DEPOSIT') && 
                      (double.tryParse(item.fiveGallonBottle!['DEPOSIT']?.toString() ?? '0') ?? 0) > 0;
    
    bool hasFacility = item.fiveGallonBottle != null && 
                       item.fiveGallonBottle!.isNotEmpty &&
                       item.fiveGallonBottle!.containsKey('FACILITY') && 
                       (double.tryParse(item.fiveGallonBottle!['FACILITY']?.toString() ?? '0') ?? 0) > 0;
    
    bool hasWater = item.fiveGallonBottle != null && 
                    item.fiveGallonBottle!.isNotEmpty &&
                    item.fiveGallonBottle!.containsKey('TOTAL_COUNT') && 
                    (double.tryParse(item.fiveGallonBottle!['TOTAL_COUNT']?.toString() ?? '0') ?? 0) > 0;
    
    bool hasFilledFiveGallon = (item.fiveGallonBottle == null || item.fiveGallonBottle!.isEmpty) && 
                                item.filledFiveGallonCount != '0' && 
                                item.filledFiveGallonCount.isNotEmpty;
    
    bool hasOtherProducts = item.productModel.isNotEmpty;
    bool hasCoupons = item.couponData.isNotEmpty;
    
    bool hasOtherItems = hasDeposit || hasFacility || hasWater || hasFilledFiveGallon || hasOtherProducts || hasCoupons;
    
    // Show 0 only if FOC exists AND no other items
    return !hasOtherItems;
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Row(
      children: [
        Container(
          // height: height / 2,
          width: width / 2.35,
          decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                    left: 20, right: 20, top: 10, bottom: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(
                      text: "Consumption History",
                      fontSize: font14,
                      fontweight: wt600,
                      color: black1111,
                    ),
                    Consumer2<CustomerCareWebMainProvider, ActivityLogsProvider>(
                        builder: (context1, carePro, activityLogPro, value) {
                        return InkWell(
                          onTap: (){
                            // carePro.getAllProducts("", "");
                            carePro.fetchInitialConsumptionHistory(activityLogPro.selectedCustomerID,isInitial: true);
                            callNext(ConsumptionHistoryLog(customerId: activityLogPro.selectedCustomerID,), context);
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: "View More",
                                fontSize: font11,
                                fontweight: wt500,
                                color: blue3F9D,
                              ),
                              Icon(
                                Icons.arrow_forward_ios,
                                color: blue3F9D,
                                size: 11,
                              ),
                            ],
                          ),
                        );
                      }
                    ),
                  ],
                ),
              ),
              sizedBoxHT5,
              Consumer<CustomerCareWebMainProvider>(
                  builder: (context24,ccMainPro,child) {

                    if(ccMainPro.consumption3List.isEmpty) {
                      return _buildEmptyState();
                    }
                  return ListView.builder(
                    itemCount: ccMainPro.consumption3List.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context32,int index) {
                      final item = ccMainPro.consumption3List[index];

                      if (item.isCancelledDsr) {
                        return _buildCancelledDsrCard(context32, item, width);
                      }

                      return _buildConsumptionCard(context32, item, width);
                    }
                  );
                }
              ),

            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCancelledDsrCard(
      BuildContext context, ConsumptionModel item, double width) {
    String addedDate = "-";
    try {
      if (item.addedDate.millisecondsSinceEpoch > 0 &&
          item.addedDate.year > 1970) {
        final DateTime fetchedTime = item.addedDate;

        final now = fetchedTime.toUtc();
        final uaeTime = DateTime(
          now.year,
          now.month,
          now.day,
          now.hour + 4,
          now.minute,
          now.second,
        );

        addedDate = DateFormat('dd MMMM yyyy, hh:mm a').format(uaeTime);
      }
    } catch (_) {
      if (item.addedDate.millisecondsSinceEpoch > 0 && item.addedDate.year > 1970) {
        addedDate = DateFormat('dd MMMM yyyy, hh:mm a').format(item.addedDate);
      }
    }

    if (addedDate == "-" && item.date.isNotEmpty && item.date != "-") {
      String formattedDate = _formatDateStringToWords(item.date);
      if (item.time.isNotEmpty && item.time != "-") {
        addedDate = '$formattedDate, ${_formatTimeString(item.time)}';
      } else {
        addedDate = formattedDate;
      }
    }

    return Container(
      margin: const EdgeInsets.only(left: 10, right: 10, bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      width: width / 2.6,
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: greyE9E9),
        boxShadow: [
          BoxShadow(
            color: black0000.withOpacity(0.1),
            spreadRadius: -5,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left Side: Cancelled order, Date & Time, Reason
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text_Widget(
                      text: "Cancelled order",
                      fontSize: font13,
                      fontweight: wt600,
                      color: red3B30,
                    ),
                    sizedBoxHT5,
                    Text_Widget(
                      text: addedDate.isNotEmpty ? addedDate : "-",
                      fontSize: font11,
                      fontweight: wt400,
                      color: grey5454,
                    ),
                    if (item.cancelledReason.isNotEmpty &&
                        item.cancelledReason != "-") ...[
                      sizedBoxHT8,
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: "Cancelled Reason: ",
                            fontSize: font11,
                            fontweight: wt600,
                            color: black1111,
                          ),
                          Expanded(
                            child: Text_Widget(
                              text: item.cancelledReason,
                              fontSize: font11,
                              fontweight: wt400,
                              color: black1111,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              sizedBoxWT10,
              // Right Side: Cancelled by
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text_Widget(
                        text: "Cancelled by: ",
                        fontSize: font11,
                        fontweight: wt400,
                        color: grey5454,
                      ),
                      Text_Widget(
                        text: item.cancelledStaff.isNotEmpty
                            ? item.cancelledStaff
                            : "-",
                        fontSize: font11,
                        fontweight: wt500,
                        color: black1111,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildConsumptionCard(
      BuildContext context, ConsumptionModel item, double width) {
    return Container(
      margin: const EdgeInsets.only(left: 10, right: 10, bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      width: width / 2.6,
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: greyE9E9),
        boxShadow: [
          BoxShadow(
            color: black0000.withOpacity(0.1),
            spreadRadius: -5,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Display Five Gallon (Deposit) if exists
          if (item.fiveGallonBottle != null &&
              item.fiveGallonBottle!.isNotEmpty)
            if (item.fiveGallonBottle!.containsKey('DEPOSIT') &&
                (double.tryParse(
                            item.fiveGallonBottle!['DEPOSIT']?.toString() ??
                                '0') ??
                        0) >
                    0)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: width / 4,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: Text(
                        'Five Gallon (Deposit)',
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: width / 120,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  Container(
                    width: width / 12,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Text(
                            item.fiveGallonBottle!['DEPOSIT']?.toString() ??
                                "0",
                            style: GoogleFonts.poppins(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: width / 110,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        sizedBoxWT10,
                        Container(
                          height: 15,
                          width: 1,
                          color: grey5454,
                        ),
                        sizedBoxWT10,
                        Text(
                          "${((double.tryParse(item.fiveGallonBottle!['DEPOSIT_PRICE']?.toString() ?? '0') ?? 0) * (double.tryParse(item.fiveGallonBottle!['DEPOSIT']?.toString() ?? '0') ?? 0)).toStringAsFixed(2)} AED",
                          style: GoogleFonts.poppins(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: width / 110,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
          // Display Five Gallon (Facility) if exists
          if (item.fiveGallonBottle != null &&
              item.fiveGallonBottle!.isNotEmpty)
            if (item.fiveGallonBottle!.containsKey('FACILITY') &&
                (double.tryParse(
                            item.fiveGallonBottle!['FACILITY']?.toString() ??
                                '0') ??
                        0) >
                    0)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: width / 4,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: Text(
                        'Five Gallon (Facility)',
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: width / 120,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  Container(
                    width: width / 12,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Text(
                            item.fiveGallonBottle!['FACILITY']?.toString() ??
                                "0",
                            style: GoogleFonts.poppins(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: width / 110,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        sizedBoxWT10,
                        Container(
                          height: 15,
                          width: 1,
                          color: grey5454,
                        ),
                        sizedBoxWT10,
                        Text(
                          "0.00 AED",
                          style: GoogleFonts.poppins(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: width / 110,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
          // Display Water if TOTAL_COUNT exists
          if (item.fiveGallonBottle != null &&
              item.fiveGallonBottle!.isNotEmpty)
            if (item.fiveGallonBottle!.containsKey('TOTAL_COUNT') &&
                (double.tryParse(
                            item.fiveGallonBottle!['TOTAL_COUNT']?.toString() ??
                                '0') ??
                        0) >
                    0)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: width / 4,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: Text(
                        'Water',
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: width / 120,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  Container(
                    width: width / 12,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Text(
                            (double.tryParse(
                                        item.fiveGallonBottle!['TOTAL_COUNT']
                                                ?.toString() ??
                                            '0') ??
                                    0)
                                .toStringAsFixed(0),
                            style: GoogleFonts.poppins(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: width / 110,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        sizedBoxWT10,
                        Container(
                          height: 15,
                          width: 1,
                          color: grey5454,
                        ),
                        sizedBoxWT10,
                        Text(
                          "${((double.tryParse(item.customerPrice) ?? 0) * (double.tryParse(item.fiveGallonBottle!['TOTAL_COUNT']?.toString() ?? '0') ?? 0)).toStringAsFixed(2)} AED",
                          style: GoogleFonts.poppins(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: width / 110,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
          // Fallback: Display Filled Five Gallon Bottle if fiveGallonBottle map doesn't exist
          if ((item.fiveGallonBottle == null ||
                  item.fiveGallonBottle!.isEmpty) &&
              item.filledFiveGallonCount != '0')
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: width / 4,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Text(
                      'Water',
                      style: GoogleFonts.poppins(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: width / 120,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                Container(
                  width: width / 12,
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: Text(
                          item.filledFiveGallonCount,
                          style: GoogleFonts.poppins(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: width / 110,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      sizedBoxWT10,
                      Container(
                        height: 15,
                        width: 1,
                        color: grey5454,
                      ),
                      sizedBoxWT10,
                      Text(
                        "${(double.parse(item.filledFiveGallonCount) * double.parse(item.customerPrice)).toStringAsFixed(2)} AED",
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: width / 110,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          // Display FOC Bottles if exists
          if (item.focBottles != null && item.focBottles > 0)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: width / 4,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Text(
                      'FOC Bottles',
                      style: GoogleFonts.poppins(
                        color: Colors.black,
                        fontWeight: FontWeight.w500,
                        fontSize: width / 120,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
                Container(
                  width: width / 12,
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: Text(
                          item.focBottles.toString(),
                          style: GoogleFonts.poppins(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: width / 110,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      sizedBoxWT10,
                      Container(
                        height: 15,
                        width: 1,
                        color: grey5454,
                      ),
                      sizedBoxWT10,
                      Text(
                        "0.00 AED",
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: width / 110,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: item.productModel.map((product) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: width / 4,
                    // color: Colors.yellow,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: Text(
                        product.productName,
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: width / 120,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  Container(
                    width: width / 12,
                    // color: Colors.blue,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Text(
                            product.quantity.toString(),
                            style: GoogleFonts.poppins(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: width / 110,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        sizedBoxWT10,
                        Container(
                          height: 15,
                          width: 1,
                          color: grey5454,
                        ),
                        sizedBoxWT10,
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Text(
                            product.productPlan == 'Facility'
                                ? '0.00 AED'
                                : '${(product.quantity * product.productPrice).toStringAsFixed(2)} AED',
                            style: GoogleFonts.poppins(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: width / 110,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
          // Display Coupon Data
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: item.couponData.map((coupon) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: width / 4,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: Text(
                        coupon.name,
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          fontSize: width / 120,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  Container(
                    width: width / 12,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Text(
                            coupon.quantity.toString(),
                            style: GoogleFonts.poppins(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: width / 110,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        sizedBoxWT10,
                        Container(
                          height: 15,
                          width: 1,
                          color: grey5454,
                        ),
                        sizedBoxWT10,
                        Text(
                          "${coupon.price.toStringAsFixed(2)} AED",
                          style: GoogleFonts.poppins(
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                            fontSize: width / 110,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text_Widget(
                text: _formatConsumptionDateTime(item),
                fontSize: font11,
                fontweight: wt400,
                color: grey5454,
              ),
              Row(
                children: [
                  Text_Widget(
                    text: "Total Amount : ",
                    fontSize: font14,
                    fontweight: wt400,
                    color: grey5454,
                  ),
                  Text_Widget(
                    text:
                        "${_shouldShowZeroForFOC(item) ? '0.00' : (double.tryParse(item.totalAmount.toString()) ?? 0.0).toStringAsFixed(2)} AED",
                    fontSize: font14,
                    fontweight: wt500,
                    color: black1111,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
Widget _buildEmptyState() {
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,

      children: [

        SizedBox(
          height: 50,
        ),
        Icon(Icons.assignment_outlined,
            size: 40, color: grey5454.withOpacity(0.5)),
        sizedBoxHT10,
        Text_Widget(
          text: "No Consumption history found",
          fontSize: font14,
          fontweight: wt500,
          color: grey5454,
        ),
        sizedBoxHT5,
        Text_Widget(
          text: "This customer has no consumption history yet",
          fontSize: font12,
          fontweight: wt400,
          color: grey5454.withOpacity(0.7),
        ),
      ],
    ),
  );
}
