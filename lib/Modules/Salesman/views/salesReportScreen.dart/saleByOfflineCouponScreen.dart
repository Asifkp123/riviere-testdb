import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/reportsSalesReportScreen_ForDriver.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/calendarBox_Widget.dart';
import '../../../../Widgets/calendarTextfield_Widget.dart';
import '../../../../Widgets/containerWidgets/container_Widget.dart';
import '../../../../Widgets/containerWidgets/salseByOflineCouponDatePicker.dart';
import '../../../../Widgets/filter_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/controller/homeScreenController.dart';

class saleByOfflineCouponScreen extends StatelessWidget {
  const saleByOfflineCouponScreen({super.key});

  @override
  Widget build(BuildContext context) {


    final value = Provider.of<SalesExecutiveHomeScreenController>(context);

    value.datePickerSalesByOfflineCouponController.text =
        DateFormat('dd-MM-yyyy').format(value.salesByCardDate);

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        fontSize: 16,
        fontWeight: wt600,
        title: 'Sale By Offline Coupon',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: SizedBox(
                height: 50,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: SearchBar_Widget_SalseReport(
                        label: "Search ",
                        // length: width / 1.3,
                      ),
                    ),
                    sizedBoxWT5,
                    SizedBox(
                      height: 50,
                      child: const CalenderBoxWithDate_Widget_SalseReport(
                        iconColor: blue3F9D,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            sizedBoxHT5,
            if(value.isSalesByOfflineCouponContainerVisible)
              SalesByOflineCoupon_DatePicker(),

            const Container_Widget(
                backgroundColor: blueE0F4,
                title: 'Sale By Offline Coupon',
                paymentData: '170',
                countData: '20',
                textColor: blue51C2),
            sizedBoxHT10,
            Consumer<SaleReportScreenController>(
                builder: (context, provider, child) {
              return ListView.builder(
                  itemCount: 10,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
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
