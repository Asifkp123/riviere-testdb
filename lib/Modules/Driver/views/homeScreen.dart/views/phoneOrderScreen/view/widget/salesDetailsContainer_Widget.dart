import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/enquiryCustomerDetailScreen.dart';
import 'package:riviere/Modules/SalesManager/views/Customers/views/Customer%20HomeScreen/Customer%20Details/CustomerDetails_Sales.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerDetailsScreen/customerDetailsScreen_ForSalesman.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';

import '../../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../../Constants/fontSize.dart';
import '../../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Widgets/buttonWidgets/containerButton_Widget.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../../../roomClipper.dart';

class SalesDetailsContainer_Widget extends StatefulWidget {
  final VoidCallback? onPressed;
  const SalesDetailsContainer_Widget({super.key, this.onPressed});

  @override
  State<SalesDetailsContainer_Widget> createState() =>
      _SalesDetailsContainer_WidgetState();
}

class _SalesDetailsContainer_WidgetState
    extends State<SalesDetailsContainer_Widget> {
  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();
  Future<void> _selectFromDate(BuildContext context) async {
    final dateProvider =
        Provider.of<SalesmenHomescreenController>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedSalesDetailsFromDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedSalesDetailsFromDate) {
      dateProvider.salesDetailsFromDate(picked); // Update the date via provider
    }
  }

  Future<void> _selectToDate(BuildContext context) async {
    final dateProvider =
        Provider.of<SalesmenHomescreenController>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedSalesDetailsToDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedSalesDetailsToDate) {
      dateProvider.salesDetailsToDate(picked); // Update the date via provider
    }
  }

  bool isExpanded = false;
  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<SalesmenHomescreenController>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<MainProvider>(builder: (context, value, child) {
      return AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    color: blueF3FF,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 3),
                        child: Icon(
                          CupertinoIcons.person,
                          color: blue3F9D,
                          size: 13,
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                        child: Text_Widget(
                          text: 'Residence Customer',
                          fontSize: font11,
                          color: blue3F9D,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  child: Row(
                    children: [
                      // Icon(Icons.circle,size: 14,color: greenCF08,),
                      Icon(
                        Icons.remove_circle,
                        size: 14,
                        color: red30000,
                      ),
                      CircleAvatar(
                        backgroundColor: yellowD200,
                        radius: 6,
                        child: ImageIcon(
                            AssetImage('assets/icons/markVacation_Img.png'),
                            color: whiteFFFF,
                            size: 4),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            sizedBoxHT8,
            Row(
              children: [
                const Icon(
                  Icons.corporate_fare_outlined,
                  color: black0000,
                  size: 24,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Text_Widget(
                    text: 'Demo Building Name',
                    fontSize: font14,
                    fontweight: wt500,
                  ),
                )
              ],
            ),
            sizedBoxHT15,
            CustomerCardWidget(
              showContactButtons: true,
            ),
            sizedBoxHT15,
            if (value.isExpanded)
              Column(
                children: [
                  // Align(
                  //   alignment: Alignment.centerLeft,
                  //   child:
                  // ),
                  sizedBoxHT15,
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                    // width: width/1.3,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        sizedBoxHT3,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: 'Deposit Amount',
                              fontSize: font14,
                            ),
                            Text_Widget(
                              text: '60 AED',
                              fontSize: font14,
                              color: blue3F9D,
                              fontweight: FontWeight.w500,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: 'DSR Bottles',
                              fontSize: font14,
                            ),
                            Text_Widget(
                              text: '5',
                              fontSize: font14,
                              color: blue3F9D,
                              fontweight: FontWeight.w500,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                      ],
                    ),
                  ),
                  sizedBoxHT10,
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                CustomerDetailsScreenForSalesman(),
                          ));
                    },
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      width: width / 1,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: blue3F9D),
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.2),
                            spreadRadius: 1,
                            blurRadius: 8,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("Customer Details",
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: wt500,
                                        color: blue3F9D)),
                                Icon(
                                  Icons.keyboard_arrow_right,
                                  color: blue3F9D,
                                )
                              ],
                            ),
                          ]),
                    ),
                  ),
                ],
              ),
            InkWell(
              onTap: () {
                value.toggle(); // Toggle function from provider
              },
              child: Container(
                  margin: EdgeInsets.only(top: 8),
                  padding: const EdgeInsets.all(4),
                  // width: width / 1.1,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: blueF3FF,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          Icon(
                            Icons.keyboard_arrow_up_outlined,
                            color: blue3F9D,
                            size: 10,
                          ),
                          Icon(
                            Icons.keyboard_arrow_down_outlined,
                            color: blue3F9D,
                            size: 10,
                          ),
                        ],
                      ),
                      sizedBoxWT3,
                      Text_Widget(
                        text: value.isExpanded ? 'View Less' : 'View More',
                        fontSize: font11,
                        color: blue3F9D,
                        fontweight: wt500,
                      ),
                    ],
                  )),
            ),
          ],
        ),
      );
    });
  }
}
