import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/reportsSalesReportScreen_ForDriver.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/createPhoneOrderScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/containerWidgets/container_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/my_functions.dart';
import '../../Dialogs/calenderDialogue.dart';
import '../../controller/salesExecutiveProvider.dart';

class SalesByCashScreen extends StatelessWidget {
  String userId;
   SalesByCashScreen({super.key,required this.userId});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        fontSize: 16,
        fontWeight: wt600,
        title: 'Sales By Cash',
        backgroundColor: whiteFFFF,
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: MediaQuery.of(context).size.height / 12.7,
      ),
      body: SingleChildScrollView(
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
                      child: Consumer<SalesExecutiveProvider>(
                          builder: (context23,salesExPro,child) {
                            return SearchBar_Widget_SalseReport(
                              label: "Search ",
                              onChanged: (String query){
                                salesExPro.searchSaleReport(query);
                              },
                            );
                          }
                      ),
                    ),
                    sizedBoxWT5,
                    StatefulBuilder(
                        builder: (BuildContext context55, StateSetter setState) {
                          final TextEditingController dateController = TextEditingController(
                            text: DateFormat('dd-MM-yyyy').format(DateTime.now()),
                          );
                          return Consumer<SalesExecutiveProvider>(
                              builder: (context57,saleExPro,child) {
                                return CalenderBoxWithDateSalesReport(
                                  iconColor: blue3F9D,
                                  onDateSelected: (DateTime selectedDate) {
                                    DateTime firstDate = DateTime(selectedDate.year, selectedDate.month, selectedDate.day);
                                    DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                    saleExPro.fetchSalesByCashOrCard(userId,"CASH",firstDate,endDate);
                                  },
                                  controller: dateController,);
                              }
                          );
                        }
                    ),
                  ],
                ),
              ),
            ),
            sizedBoxHT5,
            Consumer<SalesExecutiveProvider>(
                builder: (context36,salesExPro,child) {
                 return Container_Widget(
                    backgroundColor: orangeE6D2,
                    title: 'Sales By Cash',
                    paymentData: '${salesExPro.amountFormat(salesExPro.salesByTypeAmount)} AED',
                    countData: salesExPro.salesByCardTypeCount.toString(),
                    textColor: orange770A);
               }
             ),
            sizedBoxHT10,
            Consumer<SalesExecutiveProvider>(
                builder: (context45, provider, child) {
                  return   provider.isLoadSalesReport?
                  Image.asset('assets/loading.gif', scale: 4.5,):
                  provider.filterSalesReportListForSe.isEmpty?SizedBox(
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
                      itemCount: provider.filterSalesReportListForSe.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context88, index) {
                        var item=provider.filterSalesReportListForSe[index];

                        return InkWell(
                          onTap: () {
                            provider.salesReportListExpand(index);
                          },
                          child:  AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            margin: const EdgeInsets.only(
                                left: 16, right: 16, bottom: 16),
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
                                  children: [
                                    Text_Widget(
                                        text: "Customer Type", fontSize: font11),
                                    Container(
                                      padding:
                                      const EdgeInsets.symmetric(horizontal: 6),
                                      margin:
                                      const EdgeInsets.symmetric(horizontal: 5),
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
                                Padding(
                                  padding: const EdgeInsets.only(top: 6),
                                  child: Row(
                                    children: [
                                      Text_Widget(
                                          text: "Building Name", fontSize: font11),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 6),
                                        margin: const EdgeInsets.symmetric(
                                            horizontal: 5),
                                        constraints:
                                        BoxConstraints(maxWidth: width / 1.8),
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
                                      Padding(
                                        padding: const EdgeInsets.only(top: 6),
                                        child: Row(
                                          children: [
                                            Text_Widget(
                                                text: "Invoice ID",
                                                fontSize: font11),
                                            Container(
                                              padding: const EdgeInsets.symmetric(
                                                  horizontal: 6),
                                              margin: const EdgeInsets.symmetric(
                                                  horizontal: 5),
                                              constraints: BoxConstraints(
                                                  maxWidth: width / 1.6),
                                              decoration: BoxDecoration(
                                                color: greyF3F3,
                                                borderRadius:
                                                BorderRadius.circular(16),
                                              ),
                                              child: Text_Widget(
                                                text: item.invoiceId,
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
                                                text: "Customer Name",
                                                fontSize: font11),
                                            Container(
                                              padding: const EdgeInsets.symmetric(
                                                  horizontal: 6),
                                              margin: const EdgeInsets.symmetric(
                                                  horizontal: 5),
                                              constraints: BoxConstraints(
                                                  maxWidth: width / 1.6),
                                              decoration: BoxDecoration(
                                                color: greyF3F3,
                                                borderRadius:
                                                BorderRadius.circular(16),
                                              ),
                                              child: Text_Widget(
                                                text: item.customerName,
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
                                              constraints: BoxConstraints(
                                                  maxWidth: width / 1.6),
                                              decoration: BoxDecoration(
                                                color: greyF3F3,
                                                borderRadius:
                                                BorderRadius.circular(16),
                                              ),
                                              child: Text_Widget(
                                                text: item.phone,
                                                fontSize: font11,
                                                color: blue3F9D,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 6),
                                        child:  Row(
                                          children: [
                                            Text_Widget(
                                                text: "Floor Number",
                                                fontSize: font11),
                                            Container(
                                              padding: const EdgeInsets.symmetric(
                                                  horizontal: 6),
                                              margin: const EdgeInsets.symmetric(
                                                  horizontal: 5),
                                              constraints: BoxConstraints(
                                                  maxWidth: width / 1.6),
                                              decoration: BoxDecoration(
                                                color: greyF3F3,
                                                borderRadius:
                                                BorderRadius.circular(16),
                                              ),
                                              child: Text_Widget(
                                                text: item.floorNumber,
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
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                Text_Widget(
                                                    text: "Room Number",
                                                    fontSize: font11),
                                                Container(
                                                  padding: const EdgeInsets.symmetric(
                                                      horizontal: 6),
                                                  margin: const EdgeInsets.symmetric(
                                                      horizontal: 5),
                                                  constraints: BoxConstraints(
                                                      maxWidth: width / 1.6),
                                                  decoration: BoxDecoration(
                                                    color: greyF3F3,
                                                    borderRadius:
                                                    BorderRadius.circular(16),
                                                  ),
                                                  child: Text_Widget(
                                                    text: item.roomNumber,
                                                    fontSize: font11,
                                                    color: blue3F9D,
                                                  ),
                                                )
                                              ],
                                            ),
                                            Text_Widget(
                                              text: '${item.totalAmount} AED', fontSize: font12,fontweight: FontWeight.w600,),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 6),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.center,
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                Text_Widget(
                                                    text: "Bottle count",
                                                    fontSize: font11),
                                                Container(
                                                  padding: const EdgeInsets.symmetric(
                                                      horizontal: 6),
                                                  margin: const EdgeInsets.symmetric(
                                                      horizontal: 5),
                                                  constraints: BoxConstraints(
                                                      maxWidth: width / 1.6),
                                                  decoration: BoxDecoration(
                                                    color: greyF3F3,
                                                    borderRadius:
                                                    BorderRadius.circular(16),
                                                  ),
                                                  child: Text_Widget(
                                                    text: '${item.bottleCount}',
                                                    fontSize: font11,
                                                    color: blue3F9D,
                                                  ),
                                                )
                                              ],
                                            ),
                                            Text_Widget(
                                              text: outputDateTimeFormat.format(item.saleDate), fontSize: font10,fontweight: FontWeight.w400,),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),

                                // InkWell(
                                //   onTap: () {
                                //     value.toggle(); // Toggle function from provider
                                //   },
                                //   child: Container(
                                //       margin: EdgeInsets.only(top: 8),
                                //       padding: const EdgeInsets.all(4),
                                //       width: width / 1.2,
                                //       alignment: Alignment.center,
                                //       decoration: BoxDecoration(
                                //         borderRadius: BorderRadius.circular(16),
                                //         color: blueF3FF,
                                //       ),
                                //       child: Text_Widget(
                                //         text:
                                //             value.isExpanded ? 'Show Less' : 'Show More',
                                //         fontSize: font9,
                                //         color: blue3F9D,
                                //         fontweight: wt500,
                                //       )),
                                // ),
                              ],
                            ),
                          ),
                        );
                      });
                }),
          ],
        ),
      ),
    );
  }
}

class CalenderBoxWithDate_Widget_SalesByCash extends StatelessWidget {
  final Color? iconColor;
  const CalenderBoxWithDate_Widget_SalesByCash({super.key, this.iconColor});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var datePickerController =
        Provider.of<CreatephoneorderscreenProvider>(context)
            .datePickerControllerSalesByCash;

    // Set default date as today's date
    if (datePickerController.text.isEmpty) {
      datePickerController.text =
          DateFormat('dd-MM-yyyy').format(DateTime.now());
    }

    return Container(
      height: height / 18.7,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: whiteFFFF,
      ),
      child: Consumer<CreatephoneorderscreenProvider>(
          builder: (context1, value, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (value.isDateTextVisible)
              Container(
                padding: EdgeInsets.only(left: 8),
                constraints: BoxConstraints(
                  minWidth: 80,
                  maxWidth: 83,
                ),
                child: Text(
                  datePickerController.text,
                  style: const TextStyle(
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    package: 'google_fonts',
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: InkWell(
                  onTap: () => _onTapFunction(context),
                  child: Icon(Icons.calendar_month_outlined, color: iconColor)),
            ),
          ],
        );
      }),
    );
  }

  void _onTapFunction(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      lastDate: DateTime.now(),
      firstDate: DateTime(2015),
      initialDate: DateTime.now(),
    );

    if (pickedDate != null) {
      Provider.of<CreatephoneorderscreenProvider>(context, listen: false)
          .updateDateSalesByCash(DateFormat('dd-MM-yyyy').format(pickedDate));
    }
  }
}
