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

import '../../controller/salesExecutiveProvider.dart';

class saleByOfflineCouponScreen extends StatelessWidget {
  const saleByOfflineCouponScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Sale By Coupon',
        fontSize: 16,
        backgroundColor: whiteFFFF,
        fontWeight: wt600,
        onBackPressed: () {
          Navigator.pop(context);
        },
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
                    const Expanded(
                      flex: 2,
                      child: SearchBar_Widget_SalseReport(
                        label: "Search ",
                        // length: width / 1.3,
                      ),
                    ),
                    sizedBoxWT5,
                    const SizedBox(
                      height: 46,
                      child: CalenderBoxWithDate_Widget_SalesByOfflineCoupon(
                        iconColor: blue3F9D,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            sizedBoxHT5,
            Consumer<SalesExecutiveProvider>(
              builder: (context,val,_) {
                return  Container_Widget(
                    backgroundColor: blueE0F4,
                    title: 'Sale By Coupon',
                    paymentData: '${val.amountFormat(val.totalSalesByCouponAmount)} AED',
                    countData: val.totalCountByCouponCount.toString(),
                    textColor: blue51C2);
              }
            ),
            sizedBoxHT10,
            Consumer<SaleReportScreenProvider>(
                builder: (context, provider, child) {
              return ListView.builder(
                  itemCount: 10,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        provider.toggle(index); // Toggle the specific index
                      },
                      child: AnimatedContainer(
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
                                    text: 'Residency Customer',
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
                                        BoxConstraints(maxWidth: width / 1.6),
                                    decoration: BoxDecoration(
                                      color: greyF3F3,
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Text_Widget(
                                      text: 'Residency Customer',
                                      fontSize: font11,
                                      color: blue3F9D,
                                    ),
                                  )
                                ],
                              ),
                            ),

                            // Expanded content
                            if (provider.isExpanded(index))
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
                                            text: '042023001',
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
                                            text: 'Muhammed Irfan',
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
                                            text: '055 748 3347',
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
                                            text: '5',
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
                                            text: '306',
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
                                            text: '15',
                                            fontSize: font11,
                                            color: blue3F9D,
                                          ),
                                        )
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

class CalenderBoxWithDate_Widget_SalesByOfflineCoupon extends StatelessWidget {
  final Color? iconColor;
  const CalenderBoxWithDate_Widget_SalesByOfflineCoupon(
      {super.key, this.iconColor});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var datePickerController =
        Provider.of<CreatephoneorderscreenProvider>(context)
            .datePickerControllerSalesByOfflineCoupon;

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
                padding: const EdgeInsets.only(left: 8),
                constraints: const BoxConstraints(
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
          .updateDateSalesByOfflineCoupon(
              DateFormat('dd-MM-yyyy').format(pickedDate));
    }
  }
}
