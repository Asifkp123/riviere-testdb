import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/calendarBox_Widget.dart';
import '../../../../Widgets/calendarTextfield_Widget.dart';
import '../../../../Widgets/containerWidgets/container_Widget.dart';
import '../../../../Widgets/containerWidgets/salseByCashDatePicker.dart';
import '../../../../Widgets/filter_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/controller/homeScreenController.dart';

class SalesByCashScreen extends StatelessWidget {
  const SalesByCashScreen({super.key});

  @override
  Widget build(BuildContext context) {


    final value = Provider.of<SalesExecutiveHomeScreenController>(context);

    value.datePickerSalesByCashController.text =
        DateFormat('dd-MM-yyyy').format(value.salesByCashDate);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        fontSize: 16,
        fontWeight: wt600,
        title: 'Sales By Cash',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: SearchBar_Widget(
                    length: width / 1.3,
                  ),
                ),
                Filter_Widget(onPressed: () {})
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  height: height / 18.7,
                  width: width / 1.3,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: whiteFFFF,
                  ),
                  child: TextField(
                    keyboardType: const TextInputType.numberWithOptions(),
                    style: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        fontSize: font14,
                        color: black0000,
                      ),
                    ),
                    controller: value.datePickerSalesByCashController,
                    readOnly: true,
                    decoration: const InputDecoration(
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                    ),
                  ),
                ),
                Container(
                  height: height / 18,
                  width: width / 7.7,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: whiteFFFF,
                  ),
                  child: IconButton(
                    color: black0000,
                    icon: Icon(
                      Icons.calendar_month_outlined,
                      color: Colors.black,
                    ),
                    onPressed: () async {
                      DateTime? pickedDate = await showDatePicker(
                        context: context,
                        lastDate: DateTime.now(),
                        firstDate: DateTime(2015),
                        initialDate: DateTime.now(),
                      );

                      if (pickedDate != null) {
                        value.datePickerSalesByCashController.text =
                            DateFormat('dd-MM-yyyy').format(pickedDate);
                      }
                    },
                  ),
                ),
              ],
            ),
            sizedBoxHT5,
            if(value.isSalesByCashContainerVisible)
              SalesByCash_DatePicker(),

            const Container_Widget(
                backgroundColor: orangeE6D2,
                title: 'Sales By Cash',
                paymentData: '1,360',
                countData: '160',
                textColor: orange770A),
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
