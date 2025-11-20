import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Salesman/controllers/customerDetailScreenController.dart';

class CustomerDetailsActivity extends StatelessWidget {
  const CustomerDetailsActivity({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: const Appbar_Widget(title: "Activity",fontSize: 16,fontWeight: FontWeight.w500,),
      backgroundColor: whiteF4F4,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 5),
            child: Column(
              children: [
                sizedBoxHT8,
                Consumer<CustomerDetailsProvider>(
                    builder: (context25,customerPro,child) {
                    return customerPro.customerActivityList.isNotEmpty?
                      ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding:  const EdgeInsets.symmetric(vertical: 10),
                      itemCount: customerPro.customerActivityList.length, // Update based on your list count
                      separatorBuilder: (context58, index) => const SizedBox(height: 10),
                      itemBuilder: (context78, index) {
                        var item= customerPro.customerActivityList[index];
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(getActivityType(item.activityType),
                                style:TextStyle(
                                  fontSize: 14,
                                  fontWeight: wt500,
                                  color: black0000,
                                  fontFamily: GoogleFonts.poppins().fontFamily
                              ),),
        
                              item.activityType=="TICKET"?Text(
                                item.mainIssue,
                                style:TextStyle(
                                  fontSize: 12,
                                  fontWeight: wt500,
                                  color: black0000,
                                  fontFamily: GoogleFonts.poppins().fontFamily
                              ),):const SizedBox.shrink(),
                              item.activityType=="PHONEORDER"?Text(
                              'Five Gallon Bottle (${item.fiveGallonBottle})',
                                style:TextStyle(
                                  fontSize: 12,
                                  fontWeight: wt500,
                                  color: black0000,
                                  fontFamily: GoogleFonts.poppins().fontFamily
                              ),):const SizedBox.shrink(),
        
                              item.activityType == "SHIFT_LOCATION"
                                  ? Text(
                                "Shift location to: ${item.shiftLocation ?? 'Unknown location'}",
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: wt500,
                                  color: black0000,
                                ),
                              )
                                  : const SizedBox.shrink(),
        
        
                              item.activityType=="MARK VACATION"?Text(
                                '${outputDateFormat.format(item.vacationFromDate)}-${outputDateFormat.format(item.vacationToDate)}',
                                style:TextStyle(
                                  fontSize: 12,
                                  fontWeight: wt500,
                                  color: black0000,
                                  fontFamily: GoogleFonts.poppins().fontFamily
                              ),):const SizedBox.shrink(),
                              const SizedBox(height: 2,),
        
                              Align(
                                alignment: FractionalOffset.centerRight,
                                child: Text_Widget(text:
                                outputDateTimeFormat.format(item.addedDate),
                                  fontSize: 11,
                                  fontweight: wt400,
                                  color: grey5454,
                                ),
                              )
                            ],
                          ),
                        );
                      },
                    ):Container(
                      height: height/2,
                      alignment: Alignment.center,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text_Widget(text: "No Activities Found!", fontSize: 13,fontweight: FontWeight.w500,),
                          sizedBoxHT5,
                          // const Text_Widget(text: "You haven't completed any orders yet.", fontSize: 11,fontweight: FontWeight.w400,color: grey5454,),
                          sizedBoxHT15,
                        ],
                      ),
                    );
                  }
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
String getActivityType(String activity) {
  switch (activity) {
    case 'MARK VACATION':
      return 'Vacation';
    case 'SHIFT_LOCATION':
      return 'Shift Location';
    case 'TICKET':
      return "Register Complaint";
      case 'PHONEORDER':
      return "Phone order"; // Underscore added for consistency
    default:
      return ''; // Return empty string if no match
  }
}