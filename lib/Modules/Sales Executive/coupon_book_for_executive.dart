import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/reportsSalesReportScreen_ForDriver.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/createPhoneOrderScreenController.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Providers/MainProvider.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/containerWidgets/container_Widget.dart';
import '../../Widgets/filter_Widget.dart';
import '../../Widgets/searchBar_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import '../Salesman/widgets/couponBookSaleDatePicker.dart';
import 'Dialogs/calenderDialogue.dart';
import 'controller/salesExecutiveHomeScreenProvider.dart';
import 'controller/salesExecutiveProvider.dart';
import 'models/salesReportModelForSe.dart';

class CouponBookForExecutive extends StatelessWidget {
  String userId;
   CouponBookForExecutive({super.key,required this.userId});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        fontSize: 16,
        backgroundColor: whiteFFFF,
        fontWeight: wt600,
        title: 'Coupon Book Sale',
        onBackPressed: () => Navigator.pop(context),
      ),
      body: SafeArea(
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
                                      saleExPro.fetchCouponsBookData(userId,firstDate,endDate);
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

               Consumer<SalesExecutiveProvider>(
                 builder: (context58,saleExPro,child) {
                   return Container_Widget(
                    backgroundColor: violetC9F8,
                    title: 'Coupon Book Sale',
                    paymentData: '${saleExPro.amountFormat(saleExPro.couponBookAmount)} AED',
                    countData: saleExPro.couponBookCount.toStringAsFixed(0),
                    textColor: violet13A2,);
                 }
               ),
              const SizedBox(height: 10),
              Consumer<SalesExecutiveProvider>(
                builder: (context5, provider, child) {
                  return  provider.isLoadSalesReport?
                  Image.asset(  'assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 4.5,):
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
                  ): ListView.builder(
                    itemCount:provider.filterSalesReportListForSe.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context55, index) {
                      var item =provider.filterSalesReportListForSe[index];
                      return _buildCouponBookSaleItem(item);
                    },
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }


}

  Widget _buildCouponBookSaleItem(SalesReportModelForSe item) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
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
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Image.asset('assets/icons/person2_Icon.png',
                            scale: 3.5),
                        const SizedBox(width: 5),
                        Text(
                          item.customerName,
                          style: GoogleFonts.poppins(
                            fontWeight: wt500,
                            fontSize: 13,
                          ),
                        ),
                        const Spacer(),
                        Text(
                         '${ item.couponAmount} AED',
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                    sizedBoxHT8,
                    _buildInfoRow('assets/icons/call.png', item.phone),
                    sizedBoxHT8,
                    _buildInfoRow('assets/icons/buildingblackicon.png',item.buildingName),
                    sizedBoxHT8,
                    buildListRow('assets/icons/coupan.png', item.coupons),

                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Image.asset('assets/icons/Frame 15909.png', scale: 3.5),
              const SizedBox(width: 5),
              Text(
                item.floorNumber,
                style: TextStyle(
                    color: black1111, fontSize: 13, fontWeight: wt400),
              ),
              const SizedBox(width: 15),
              Image.asset('assets/images/bed.png', scale: 3.5),
              const SizedBox(width: 5),
              Text(
                item.roomNumber,
                style: TextStyle(
                    color: black1111, fontSize: 13, fontWeight: wt400),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: Consumer<SalesExecutiveProvider>(
              builder: (context58,saleExPro,child) {
                return Text(
                  saleExPro.outputDateTimeFormat.format(item.saleDate),
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                );
              }
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String iconPath, String text) {
    return Row(
      children: [
        Image.asset(iconPath, scale: 3.5),
        const SizedBox(width: 5),
        Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 13,
            color: black1111,
            fontWeight: wt400,
          ),
        ),
      ],
    );
  }

Widget buildListRow(String iconPath,List<String> couponNames) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start, // Align items at the top
    children: [
      Image.asset(iconPath, scale: 3.5),
      const SizedBox(width: 5),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start, // Align text to the left
        children: couponNames.map((name) {
          return Text(
            name,
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: black1111,
              fontWeight: wt400,
            ),
          );
        }).toList(),
      ),
    ],
  );
}
class CalenderBoxWithDate_Widget_CouponBookSale extends StatelessWidget {
  final Color? iconColor;
  const CalenderBoxWithDate_Widget_CouponBookSale({super.key, this.iconColor});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var datePickerController =
        Provider.of<CreatephoneorderscreenProvider>(context)
            .datePickerControllerCouponsBookSale;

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
          .updateDateCouponsBookSale(
              DateFormat('dd-MM-yyyy').format(pickedDate));
    }
  }
}
