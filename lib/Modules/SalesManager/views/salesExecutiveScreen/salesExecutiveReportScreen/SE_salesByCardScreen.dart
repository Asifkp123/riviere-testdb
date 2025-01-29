import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Driver/views/salesmanAssigned/views/reportScreen/reportsSalesReportScreen_ForDriver.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesExecutiveScreenController.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/containerWidgets/container_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../controllers/SalesManagerReportController.dart';

class SE_SalesByCardScreen extends StatelessWidget {
  const SE_SalesByCardScreen({super.key});


  @override
  Widget build(BuildContext context) {


    final value = Provider.of<SalesManagerReportController>(context);

    if (value.datePickerSalesByCardController.text.isEmpty) {
      value.datePickerSalesByCardController.text =
          DateFormat('dd-MM-yyyy').format(value.salesByCardDate);
    }

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        fontSize: 16,
        fontWeight: wt600,
        title: 'Sale By Card',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6,horizontal: 14),
              child: SearchBar_Widget(
                length: width,
                label: "Search",
              ),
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
                    controller: value.datePickerSalesByCardController,
                    //readOnly: true,
                    decoration: const InputDecoration(
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                    ),
                  ),
                ),
                Container(
                  height:height/18,
                  width: width/7.7,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color:whiteFFFF,
                  ),
                  child:
                  IconButton(
                    color:black0000 ,
                    icon: Icon(Icons.calendar_month_outlined,
                      color: CupertinoColors.black,),
                    onPressed: () {
                      value.toggleSalesByCardContainerVisibility();
                    },
                  ),
                ),
              ],
            ),
            sizedBoxHT5,
            if(value.isSalesByCardContainerVisible)
              SE_SalesByCardDatePicker(),

            const Container_Widget(
                backgroundColor: greenF0CC,
                title: 'Sale By Card',
                paymentData: '170',
                countData: '20',
                textColor: green7100),
            sizedBoxHT10,
            Consumer<SalesManagerReportController>(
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
class SE_SalesByCardDatePicker extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final value = Provider.of<SalesManagerReportController>(context);
    double width = MediaQuery.of(context).size.width;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Container(
        width: width,
        padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 20),
        decoration: BoxDecoration(
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // Current Month
            InkWell(
              onTap: () {
                value.updateSalesByCardToCurrentMonth();
                value.toggleSalesByCardContainerVisibility();
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  'Current Month',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
            sizedBoxHT10,
            Divider(
              color: Colors.grey,
              thickness: 0.2,
              indent: 0,
              endIndent: 0,
            ),
            sizedBoxHT10,
            // Last Month
            InkWell(
              onTap: () {

                value.updateSalesByCardToLastMonth();
                value.toggleSalesByCardContainerVisibility();
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  'Last Month',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
            sizedBoxHT10,
            Divider(
              color: Colors.grey,
              thickness: 0.2,
              indent: 0,
              endIndent: 0,
            ),
            sizedBoxHT10,
            // Select Date
            InkWell(
              onTap: () async {
                DateTime? pickedDate = await showDatePicker(
                  context: context,
                  initialDate: value.salesByCardDate,
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                if (pickedDate != null) {
                  value.updateSalesByCardDate(pickedDate);
                }
                value.toggleSalesByCardContainerVisibility();
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  'Select Date',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}