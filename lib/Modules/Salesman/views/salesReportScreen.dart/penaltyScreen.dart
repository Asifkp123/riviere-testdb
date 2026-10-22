import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/salesReportScreen.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/calendarBox_Widget.dart';
import '../../../../Widgets/calendarTextfield_Widget.dart';
import '../../../../Widgets/containerWidgets/container_Widget.dart';
import '../../../../Widgets/filter_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/Dialogs/calenderDialogue.dart';
import '../../../Sales Executive/controller/salesExecutiveHomeScreenProvider.dart';
import '../../controllers/saleReportScreenController.dart';
import '../../widgets/penaltyDatePicker.dart';

class PenaltyScreen extends StatelessWidget {
  String userId;
   PenaltyScreen({super.key,required this.userId});

  @override
  Widget build(BuildContext context) {

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Penalty',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              sizedBoxHT10,
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 13),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child:Consumer<SaleReportScreenProvider>(
                          builder: (context22,reportPro,child) {
                          return SearchBar_Widget(
                            length: width,
                            label: "Search",
                            onChanged: (text){
                              reportPro.searchPenaltyReport(text);
                            },
                          );
                        }
                      ),
                    ),
                    sizedBoxWT8,
                    Consumer<SaleReportScreenProvider>(
                        builder: (context22,reportPro,child) {
                          return CalenderBoxWithDateSalesReport(
                            iconColor: blue3F9D,
                            onDateSelected: (DateTime selectedDate) {
                              DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                              DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                              reportPro.setSalesPenaltyDateDefault(selectedDate);
                              reportPro.fetchPenaltyReportForSalesman(userId,firstDate,endDate);
        
                            },
                            controller:reportPro.salesPenaltyDateCt ,);
                        }
                    ),
                  ],
                ),
              ),
        
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              //   children: [
              //     Container(
              //       height: height / 18.7,
              //       width: width / 1.3,
              //       padding: const EdgeInsets.symmetric(horizontal: 12),
              //       decoration: BoxDecoration(
              //         borderRadius: BorderRadius.circular(14),
              //         color: whiteFFFF,
              //       ),
              //       child: TextField(
              //         keyboardType: const TextInputType.numberWithOptions(),
              //         style: GoogleFonts.poppins(
              //           textStyle: TextStyle(
              //             fontSize: font14,
              //             color: black0000,
              //           ),
              //         ),
              //         controller: value.datePickerPenaltyController,
              //         //readOnly: true,
              //         decoration: const InputDecoration(
              //           focusedBorder: InputBorder.none,
              //           enabledBorder: InputBorder.none,
              //           errorBorder: InputBorder.none,
              //           disabledBorder: InputBorder.none,
              //         ),
              //       ),
              //     ),
              //     Container(
              //       height: height / 18,
              //       width: width / 7.7,
              //       decoration: BoxDecoration(
              //         borderRadius: BorderRadius.circular(14),
              //         color: whiteFFFF,
              //       ),
              //       child: IconButton(
              //         color: black0000,
              //         icon: Icon(
              //           Icons.calendar_month_outlined,
              //           color: Colors.black,
              //         ),
              //         onPressed: () {
              //           value.togglePenaltyContainerVisibility();
              //         },
              //       ),
              //     ),
              //   ],
              // ),
              // sizedBoxHT5,
              // if (value.isPenaltyContainerVisible) Penalty_DatePicker(),
        
              Consumer<SaleReportScreenProvider>(
                  builder: (context21,reportPro,child) {
                   return Container_Widget(
                      backgroundColor: redFCFCF,
                      title: 'Penalty',
                       paymentData: '${reportPro.totalPenaltyPayments}AED',
                       countData: '${reportPro.totalTotalPaymentsCount}',
                      textColor: redF0000);
                 }
               ),
              sizedBoxHT10,
              Consumer<SaleReportScreenProvider>(
                  builder: (context88, provider, child) {
                    return provider.isLoadingPenaltyPayments?
                    Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5,):
                    provider.filterPenaltyReportList.isEmpty?SizedBox(
                      height: height/2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset("assets/saleExecutive/emptyEnquiryList.png",scale: 1.1,),
                          Text_Widget(
                            text: "No Data found",
                            fontSize: font14,
                            fontweight: wt500,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ):
                    ListView.builder(
                        itemCount:provider.filterPenaltyReportList.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context5, index) {
                          var item=provider.filterPenaltyReportList[index];
                          return InkWell(
                            onTap: () {
                              provider.paymentPenaltyExpand(index);
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                              margin: const EdgeInsets.only(left: 15, right: 15, bottom: 15),
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: grey.withOpacity(0.2),
                                    spreadRadius: 1,
                                    blurRadius: 2,
                                    offset: const Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                              text: "Customer Name", fontSize: font11),
                                          Container(
                                            padding:
                                            const EdgeInsets.symmetric(horizontal: 6),
                                            margin: const EdgeInsets.symmetric(horizontal: 5),
                                            constraints:
                                            BoxConstraints(maxWidth: width /2.9),
                                            decoration: BoxDecoration(
                                              color: greyF3F3,
                                              borderRadius: BorderRadius.circular(16),
                                            ),
                                            child: Text_Widget(
                                              text: item.customerName,
                                              fontSize: font11,
                                              color: blue3F9D,
                                            ),
                                          )
                                        ],
                                      ),
                                      if (!item.isExpandedList)
                                        Text_Widget(
                                          text: "${item.totalPrice} AED", fontSize: font12,fontweight: FontWeight.w600,),
        
                                    ],
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 6),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        // Row(
                                        //   children: [
                                        //     Text_Widget(
                                        //         text: "Water", fontSize: font11),
                                        //     Container(
                                        //       padding: const EdgeInsets.symmetric(
                                        //           horizontal: 8),
                                        //       margin: const EdgeInsets.symmetric(
                                        //           horizontal: 5),
                                        //       constraints:
                                        //       BoxConstraints(maxWidth: width / 1.6),
                                        //       decoration: BoxDecoration(
                                        //         color: greyF3F3,
                                        //         borderRadius: BorderRadius.circular(16),
                                        //       ),
                                        //       child: Text_Widget(
                                        //         text:item.waterQuantity.toString(),
                                        //         fontSize: font12,fontweight: FontWeight.w600,
                                        //       ),
                                        //     ),
                                        //   ],
                                        // ),
                                        if (!item.isExpandedList)
                                          Text_Widget(
                                            text: outputDateTimeFormat.format(item.saleDate),
                                            fontSize: font11,fontweight: FontWeight.w500,color: Colors.grey,),
        
                                      ],
                                    ),
                                  ),
        
                                  // Expanded content
                                  if (item.isExpandedList)
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        // Padding(
                                        //   padding: const EdgeInsets.only(top: 6),
                                        //   child: Row(
                                        //     children: [
                                        //       Text_Widget(
                                        //           text: "Invoice ID", fontSize: font11),
                                        //       Container(
                                        //         padding: const EdgeInsets.symmetric(
                                        //             horizontal: 6),
                                        //         margin: const EdgeInsets.symmetric(
                                        //             horizontal: 5),
                                        //         constraints:
                                        //             BoxConstraints(maxWidth: width / 1.6),
                                        //         decoration: BoxDecoration(
                                        //           color: greyF3F3,
                                        //           borderRadius: BorderRadius.circular(16),
                                        //         ),
                                        //         child: Text_Widget(
                                        //           text: '042023001',
                                        //           fontSize: font11,
                                        //           color: blue3F9D,
                                        //         ),
                                        //       )
                                        //     ],
                                        //   ),
                                        // ),
                                        Padding(
                                          padding: const EdgeInsets.only(top: 6),
                                          child: Row(
                                            children: [
                                              Text_Widget(
                                                  text: "Building Name", fontSize: font11),
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 6),
                                                margin: const EdgeInsets.only(left: 5),
                                                constraints:
                                                BoxConstraints(maxWidth: width / 1.75),
                                                decoration: BoxDecoration(
                                                  color: greyF3F3,
                                                  borderRadius: BorderRadius.circular(16),
                                                ),
                                                child: Text_Widget(
                                                  text: item.buildingName,
                                                  fontSize: font11,
                                                  color: blue3F9D,
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(top: 6),
                                          child: Row(
                                            children: [
                                              Text_Widget(
                                                  text: "Mobile Number",
                                                  fontSize: font11),
                                              Container(
                                                padding: const EdgeInsets.symmetric(
                                                    horizontal: 6),
                                                margin: const EdgeInsets.symmetric(
                                                    horizontal: 5),
                                                constraints:
                                                BoxConstraints(maxWidth: width / 1.6),
                                                decoration: BoxDecoration(
                                                  color: greyF3F3,
                                                  borderRadius: BorderRadius.circular(16),
                                                ),
                                                child: Text_Widget(
                                                  text:item.phone,
                                                  fontSize: font11,
                                                  color: blue3F9D,
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(top: 6),
                                          child: Row(
                                            children: [
                                              Text_Widget(
                                                  text: "Customer Type",
                                                  fontSize: font11),
                                              Container(
                                                padding: const EdgeInsets.symmetric(
                                                    horizontal: 6),
                                                margin: const EdgeInsets.symmetric(
                                                    horizontal: 5),
                                                constraints:
                                                BoxConstraints(maxWidth: width / 1.6),
                                                decoration: BoxDecoration(
                                                  color: greyF3F3,
                                                  borderRadius: BorderRadius.circular(16),
                                                ),
                                                child: Text_Widget(
                                                  text: item.customerType,
                                                  fontSize: font11,
                                                  color: blue3F9D,
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(top: 6,right: 1),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  Text_Widget(
                                                      text: "Floor Number", fontSize: font11),
                                                  Container(
                                                    padding: const EdgeInsets.symmetric(
                                                        horizontal: 6),
                                                    margin: const EdgeInsets.symmetric(
                                                        horizontal: 5),
                                                    constraints:
                                                    BoxConstraints(maxWidth: width / 1.6),
                                                    decoration: BoxDecoration(
                                                      color: greyF3F3,
                                                      borderRadius: BorderRadius.circular(16),
                                                    ),
                                                    child: Text_Widget(
                                                      text: item.floorNumber,
                                                      fontSize: font11,
                                                      color: blue3F9D,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Text_Widget(
                                                text: "${item.totalPrice} AED", fontSize: font14,fontweight: FontWeight.w600,),
                                            ],
                                          ),
                                        ),
        
                                        Padding(
                                          padding: const EdgeInsets.only(top: 6),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  Text_Widget(
                                                      text: "Room Number", fontSize: font11),
                                                  Container(
                                                    padding: const EdgeInsets.symmetric(
                                                        horizontal: 6),
                                                    margin: const EdgeInsets.symmetric(
                                                        horizontal: 5),
                                                    constraints:
                                                    BoxConstraints(maxWidth: width / 1.6),
                                                    decoration: BoxDecoration(
                                                      color: greyF3F3,
                                                      borderRadius: BorderRadius.circular(16),
                                                    ),
                                                    child: Text_Widget(
                                                      text:item.roomNumber.isNotEmpty? item.roomNumber:"-",
                                                      fontSize: font11,
                                                      color: blue3F9D,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Text_Widget(
                                                text: outputDateTimeFormat.format(item.saleDate), fontSize: font11,fontweight: FontWeight.w500,color: Colors.grey,),
                                            ],
                                          ),
                                        ),
        
        
                                      ],
                                    ),
        
                                ],
                              ),
                            ),
                          );
                        });
                  }),
            ],
          ),
        ),
      ),
    );
  }
}
