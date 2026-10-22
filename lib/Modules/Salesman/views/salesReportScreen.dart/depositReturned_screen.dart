import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/containerWidgets/container_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Driver/views/salesmanAssigned/views/reportScreen/reportsSalesReportScreen_ForDriver.dart';
import '../../../Sales Executive/Dialogs/calenderDialogue.dart';
import '../../controllers/saleReportScreenController.dart';

class DepositReturnedScreen extends StatelessWidget {
  String userId;
   DepositReturnedScreen({super.key,required this.userId});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return  Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Deposit Returned',
        fontSize: 16,
        fontWeight: wt600,
        backgroundColor: whiteFFFF,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body:SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              sizedBoxHT10,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: SizedBox(
                  height: 46,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 2,
                        child: Consumer<SaleReportScreenProvider>(
                            builder: (context23,salesExPro,child) {
                              return SearchBar_Widget_SalseReport(
                                label: "Search ",
                                onChanged: (String query){
                                  salesExPro.searchDepositCustomer(query);
                                },
                              );
                            }
                        ),
                      ),
                      sizedBoxWT5,
                      Consumer<SaleReportScreenProvider>(
                          builder: (context57,saleManPro,child) {
                            return CalenderBoxWithDateSalesReport(
                              controller:saleManPro.reportDateController ,
                              iconColor: blue3F9D,
                              onDateSelected: (DateTime selectedDate) {
                                saleManPro.setReportDate(selectedDate);
                                DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                                DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                saleManPro.fetchDepositCustomers(userId,firstDate,endDate);
                                // saleManPro.fetchCreditCustomerReportForSalesman(userId,firstDate,endDate);
                              },);
                          }
                      ),
                    ],
                  ),
                ),
              ),
              sizedBoxHT5,
              Consumer<SaleReportScreenProvider>(
                  builder: (context36,salesExPro,child) {
                    return  Container_Widget(
                        backgroundColor: greenFCE6,
                        title: 'Deposit Returned',
                        paymentData: '${salesExPro.amountFormat(salesExPro.depositReturnedTotalAmount)} AED',
                        countData: salesExPro.depositReturned.toString(),
                        textColor: violet13A2);
                  }
              ),
              sizedBoxHT10,
              Consumer<SaleReportScreenProvider>(
                  builder: (context45, provider, child) {
                    return   provider.isLoadDepositReturnedReport?
                    Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5,):
                    provider.filterDepositReturnedList.isEmpty?SizedBox(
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
                        itemCount: provider.filterDepositReturnedList.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context88, index) {
                          var item=provider.filterDepositReturnedList[index];
        
                          return InkWell(
                            onTap: () {
                              provider.salesReportListExpandSalesman(index,provider.filterDepositReturnedList);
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
                                        children: [
                                          Text_Widget(
                                              text: "Customer Name", fontSize: font11),
                                          Container(
                                            padding:
                                            const EdgeInsets.symmetric(horizontal: 6),
                                            margin: const EdgeInsets.symmetric(horizontal: 5),
                                            constraints:
                                            BoxConstraints(maxWidth:width /2.96),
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
                                          text: "${item.depositReturnAmount} AED", fontSize: font14,fontweight: FontWeight.w600,),
        
                                    ],
                                  ),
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
                                                  text: "Customer Code/ID",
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
                                                  text: item.customerCode.trim().isNotEmpty
                                                      ? item.customerCode
                                                      : (item.customerId.trim().isNotEmpty
                                                          ? item.customerId
                                                          : "-"),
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
                                                text: "${item.depositReturnAmount} AED", fontSize: font14,fontweight: FontWeight.w600,),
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
        
                                        item.agreementType.isNotEmpty
                                            ? Padding(
                                          padding: const EdgeInsets.only(top: 8),
                                          child: Row(
                                            children: [
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 4),
                                                decoration: BoxDecoration(
                                                    color: blueF3FF,
                                                    borderRadius: BorderRadius.circular(26)),
                                                child: Text_Widget(
                                                  text: '${capitalizeFirstLetter(item.agreementType)} Agreement',
                                                  fontSize: font10,
                                                  color: blue3F9D,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ) : const SizedBox.shrink(),
                                        item.fiveGallonBottle.deposit != 0
                                            ? Padding(
                                          padding: const EdgeInsets.only(top: 5),
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
        
                                              Text_Widget(
                                                text: 'Five Gallon - Deposit (${item.fiveGallonBottle.deposit})',
                                                fontSize: font11,
                                              ),
                                            ],
                                          ),
                                        ) : const SizedBox.shrink(),
        
                                        // Five Gallon Facility
                                        // item.fiveGallonBottle.facility != 0
                                        //     ? Padding(
                                        //   padding: const EdgeInsets.only(top: 5),
                                        //   child: Row(
                                        //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        //     children: [
                                        //       Text_Widget(
                                        //         text: 'Five Gallon - Facility (${item.fiveGallonBottle.facility})',
                                        //         fontSize: font11,
                                        //       ),
                                        //     ],
                                        //   ),
                                        // )
                                        //     : const SizedBox.shrink(),
                                        //
                                        // item.products.values
                                        //     .where((e) => e.productCategory == "Accessories")
                                        //     .toList()
                                        //     .isNotEmpty
                                        //     ? ListView.builder(
                                        //     itemCount: item.products.values
                                        //         .where((e) => e.productCategory == "Accessories")
                                        //         .length,
                                        //     padding: const EdgeInsets.only(top: 3),
                                        //     physics: const NeverScrollableScrollPhysics(),
                                        //     shrinkWrap: true,
                                        //     itemBuilder: (BuildContext context5, int index) {
                                        //       var items = item.products.values
                                        //           .where((e) => e.productCategory == "Accessories")
                                        //           .toSet()
                                        //           .toList()[index];
                                        //       return items.quantity!=0?
                                        //       Padding(
                                        //         padding: const EdgeInsets.only(top: 3),
                                        //         child: Row(
                                        //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        //           children: [
                                        //             Text_Widget(
                                        //               text: '${items.productName}(${items.quantity})',
                                        //               fontSize: font11,
                                        //             ),
                                        //           ],
                                        //         ),
                                        //       ):const SizedBox.shrink();
                                        //     }): const SizedBox.shrink(),
        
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
