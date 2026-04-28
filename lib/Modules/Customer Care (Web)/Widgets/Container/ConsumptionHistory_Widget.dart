import 'package:flutter/material.dart';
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
import '../../views/consumption_history/customer_consumtionHistory.dart';

class ConsumptionHistory_Widget extends StatelessWidget {
  const ConsumptionHistory_Widget({super.key});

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
                    itemCount:1,
                  shrinkWrap: true,
                    itemBuilder: (context32,int index) {
                      final latestItem = ccMainPro.consumption3List.last;
                      var item = latestItem;

                      return Container(
                        margin: const EdgeInsets.only(left: 10, right: 10,bottom: 12),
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
                              offset: Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(

                          children: [
                            // Display Five Gallon (Deposit) if exists
                            if(item.fiveGallonBottle != null && item.fiveGallonBottle!.isNotEmpty)
                              if(item.fiveGallonBottle!.containsKey('DEPOSIT') && 
                                 (double.tryParse(item.fiveGallonBottle!['DEPOSIT']?.toString() ?? '0') ?? 0) > 0)
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: width/4,
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(vertical: 3),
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
                                      width: width/12,
                                      child: Row(
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.symmetric(vertical: 3),
                                            child: Text(
                                              item.fiveGallonBottle!['DEPOSIT']?.toString() ?? "0",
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
                                            "${((double.tryParse(item.fiveGallonBottle!['DEPOSIT_PRICE']?.toString() ?? '0') ?? 0) * (double.tryParse(item.fiveGallonBottle!['DEPOSIT']?.toString() ?? '0') ?? 0)).toStringAsFixed(0)} AED",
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
                            if(item.fiveGallonBottle != null && item.fiveGallonBottle!.isNotEmpty)
                              if(item.fiveGallonBottle!.containsKey('FACILITY') && 
                                 (double.tryParse(item.fiveGallonBottle!['FACILITY']?.toString() ?? '0') ?? 0) > 0)
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: width/4,
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(vertical: 3),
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
                                      width: width/12,
                                      child: Row(
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.symmetric(vertical: 3),
                                            child: Text(
                                              item.fiveGallonBottle!['FACILITY']?.toString() ?? "0",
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
                                            "0 AED",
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
                            if(item.fiveGallonBottle != null && item.fiveGallonBottle!.isNotEmpty)
                              if(item.fiveGallonBottle!.containsKey('TOTAL_COUNT') && 
                                 (double.tryParse(item.fiveGallonBottle!['TOTAL_COUNT']?.toString() ?? '0') ?? 0) > 0)
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: width/4,
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(vertical: 3),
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
                                      width: width/12,
                                      child: Row(
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.symmetric(vertical: 3),
                                            child: Text(
                                              (double.tryParse(item.fiveGallonBottle!['TOTAL_COUNT']?.toString() ?? '0') ?? 0).toStringAsFixed(0),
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
                                            "${((double.tryParse(item.customerPrice) ?? 0) * (double.tryParse(item.fiveGallonBottle!['TOTAL_COUNT']?.toString() ?? '0') ?? 0)).toStringAsFixed(0)} AED",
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
                            if((item.fiveGallonBottle == null || item.fiveGallonBottle!.isEmpty) && item.filledFiveGallonCount != '0')
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: width/4,
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(vertical: 3),
                                      child: Text(
                                        'Filled Five Gallon Bottle',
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
                                    width: width/12,
                                    child: Row(
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.symmetric(vertical: 3),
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
                                          "${double.parse(item.filledFiveGallonCount) * double.parse(item.customerPrice)} AED",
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
                            if(item.focBottles != null && item.focBottles > 0)
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: width/4,
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(vertical: 3),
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
                                    width: width/12,
                                    child: Row(
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.symmetric(vertical: 3),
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
                                          "0 AED",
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
                                print(item.productModel);
                                print("item.productModel");
                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: width/4,
                                      // color: Colors.yellow,
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(vertical: 3),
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
                                      width: width/12,
                                      // color: Colors.blue,
                                      child: Row(
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.symmetric(vertical: 3),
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
                                                  ? '0 AED'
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
                                      width: width/4,
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(vertical: 3),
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
                                      width: width/12,
                                      child: Row(
                                        children: [
                                          Padding(
                                            padding: EdgeInsets.symmetric(vertical: 3),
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
                                            "${coupon.price} AED",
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
                                  text:outputDateTimeFormat.format(item.addedDate),
                                  fontSize: font11,
                                  fontweight: wt400,
                                  color: grey5454,
                                ),
                                Row(
                                  children: [
                                    Text_Widget(
                                      text:"Total Amount : ",
                                      fontSize: font14,
                                      fontweight: wt400,
                                      color: grey5454,
                                    ),
                                    Text_Widget(
                                      text: "${_shouldShowZeroForFOC(item) ? '0' : item.totalAmount}AED",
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
                  );
                }
              ),

            ],
          ),
        ),
      ],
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
