import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/views/product_wise_sale_screen.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/calendarBox_Widget.dart';
import '../../../../Widgets/calendarTextfield_Widget.dart';
import '../../../../Widgets/filter_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class salesReports_salesReportScreen extends StatelessWidget {
  const salesReports_salesReportScreen({super.key});
  Future<void> _selectDate(BuildContext context) async {
    final dateProvider =
        Provider.of<Salesmanhomescreencontroller>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedSalesReportFromDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedSalesReportFromDate) {
      dateProvider.salesReportFromDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<Salesmanhomescreencontroller>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // TextEditingController datePickerController = TextEditingController();
    //
    // void onTapFunction(BuildContext context) async {
    //   DateTime? pickedDate = await showDatePicker(
    //     context: context,
    //     lastDate: DateTime.now(),
    //     firstDate: DateTime(2015),
    //     initialDate: DateTime.now(),
    //   );
    //
    //   if (pickedDate != null) {
    //     datePickerController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
    //   }
    // }
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SearchBar_Widget(
              length: width / 1.35,
              label: 'Search',
              textColor: Colors.black38,
            ),
            Filter_Widget(onPressed: () {})
          ],
        ),
        sizedBoxHT16,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: InkWell(
            onTap: () => _selectDate(context),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  homeProvider.selectedSalesReportFromDate != null
                      ? Text(DateFormat('dd/MM/yyyy')
                          .format(homeProvider.selectedSalesReportFromDate!))
                      : Text("From Date"),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.calendar_month,
                    color: grey5454,
                  ),
                ],
              ),
            ),
          ),
        ),
        sizedBoxHT16,
        InkWell(
          onTap: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductWiseSaleScreen(),
                ));
          },
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 16),
            padding: EdgeInsets.only(left: 15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: blue8ED0,
            ),
            child: Row(
              children: [
                Container(
                  width: width / 20,
                  height: height / 40,
                  decoration: BoxDecoration(
                      image: DecorationImage(
                    image: AssetImage('assets/icons/inventory_Icon.png'),
                    fit: BoxFit.cover,
                  )),
                ),
                sizedBoxWT10,
                Text_Widget(
                  text: 'Product wise sales ',
                  fontSize: font14,
                  fontweight: wt500,
                  color: whiteFFFF,
                ),
                Spacer(),
                IconButton(
                  onPressed: () {
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(builder: (context) =>()),
                    // );
                  },
                  icon: Icon(Icons.navigate_next_outlined,
                      color: whiteFFFF, size: 15),
                ),
              ],
            ),
          ),
        ),
        sizedBoxHT16,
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
                    margin:
                        const EdgeInsets.only(left: 16, right: 16, bottom: 16),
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
                              margin: const EdgeInsets.symmetric(horizontal: 5),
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
                                        text: "Invoice ID", fontSize: font11),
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
                                      constraints:
                                          BoxConstraints(maxWidth: width / 1.6),
                                      decoration: BoxDecoration(
                                        color: greyF3F3,
                                        borderRadius: BorderRadius.circular(16),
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
                                      constraints:
                                          BoxConstraints(maxWidth: width / 1.6),
                                      decoration: BoxDecoration(
                                        color: greyF3F3,
                                        borderRadius: BorderRadius.circular(16),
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
                                        text: "Bottle count", fontSize: font11),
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
    );
  }
}
