import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Modules/Salesman/controllers/saleReportScreenController.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/salesReportScreen.dart/views/product_wise_sale_screen.dart';
import 'package:riviere/Widgets/filter_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class salesReport_SalesReportScreenSalesman extends StatelessWidget {
  salesReport_SalesReportScreenSalesman({super.key});
  // Function to select "From Date"
  Future<void> _selectFromDate(BuildContext context) async {
    final dateProvider =
        Provider.of<SalesmanController_SalesManager>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedSalesReportFromDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      dateProvider.salesReportFromDate(picked);
    }
  }

  // Function to select "To Date"
  Future<void> _selectToDate(BuildContext context) async {
    final dateProvider =
        Provider.of<SalesmanController_SalesManager>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedSalesReportToDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      dateProvider.salesReportToDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<SalesmanController_SalesManager>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SearchBar_Widget(
              length: width / 1.25,
              label: "Search",
            ),
            Filter_Widget(onPressed: () {})
          ],
        ),
        sizedBoxHT16,
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            InkWell(
              onTap: () => _selectFromDate(context),
              child: Container(
                padding: const EdgeInsets.only(left: 12, top: 4),
                height: height / 17.5,
                width: width / 2.2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.calendar_month,
                      color: grey5454,
                    ),
                    sizedBoxWT10,
                    homeProvider.selectedSalesReportFromDate != null
                        ? Text(DateFormat('dd-MM-yyyy')
                            .format(homeProvider.selectedSalesReportFromDate!))
                        : const Text("From Date"),
                  ],
                ),
              ),
            ),
            InkWell(
              onTap: () => _selectToDate(context),
              child: Container(
                padding: const EdgeInsets.only(left: 12, top: 4),
                height: height / 17.5,
                width: width / 2.2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.calendar_month,
                      color: grey5454,
                    ),
                    sizedBoxWT10,
                    homeProvider.selectedSalesReportToDate != null
                        ? Text(DateFormat('dd-MM-yyyy')
                            .format(homeProvider.selectedSalesReportToDate!))
                        : const Text("To Date"),
                  ],
                ),
              ),
            ),
          ],
        ),
        sizedBoxHT16,
        Consumer<SalesmanController_SalesManager>(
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
                        provider.isExpanded(index)
                            ? Padding(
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
                                        text: 'Residency Customer',
                                        fontSize: font11,
                                        color: blue3F9D,
                                      ),
                                    )
                                  ],
                                ),
                              )
                            : Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Text_Widget(
                                            text: "Building Name",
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
                                            text: 'Shadiya Buliding - 101 A',
                                            fontSize: font11,
                                            color: blue3F9D,
                                          ),
                                        )
                                      ],
                                    ),
                                    provider.isExpanded(index)
                                        ? SizedBox.shrink()
                                        : Text_Widget(
                                            text: "6.5 AED",
                                            fontSize: font13,
                                            fontweight: wt600,
                                            color: black1111,
                                          ),
                                  ],
                                ),
                              ),
                        provider.isExpanded(index)
                            ? SizedBox.shrink()
                            : Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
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
                                            text: '306',
                                            fontSize: font11,
                                            color: blue3F9D,
                                          ),
                                        )
                                      ],
                                    ),
                                    provider.isExpanded(index)
                                        ? SizedBox.shrink()
                                        : Text_Widget(
                                            text: "12-08-2024   12:40 PM",
                                            fontSize: font9,
                                            fontweight: wt500,
                                            color: grey8585,
                                          ),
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
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Text_Widget(
                                            text: "Building Name",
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
                                            text: 'Shadiya Buliding - 101 A',
                                            fontSize: font11,
                                            color: blue3F9D,
                                          ),
                                        )
                                      ],
                                    ),
                                    provider.isExpanded(index)
                                        ? SizedBox.shrink()
                                        : Text_Widget(
                                            text: "6.5 AED",
                                            fontSize: font13,
                                            fontweight: wt600,
                                            color: black1111,
                                          ),
                                  ],
                                ),
                              ),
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
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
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
                                    Text_Widget(
                                      text: "6.5 AED",
                                      fontSize: font13,
                                      fontweight: wt600,
                                      color: black1111,
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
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
                                            text: '306',
                                            fontSize: font11,
                                            color: blue3F9D,
                                          ),
                                        )
                                      ],
                                    ),
                                    Text_Widget(
                                      text: "Cash",
                                      fontSize: font13,
                                      fontweight: wt500,
                                      color: grey8585,
                                    ),
                                  ],
                                ),
                              ),
                              //cash
                              Padding(
                                padding: const EdgeInsets.only(top: 6),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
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
                                            text: '15',
                                            fontSize: font11,
                                            color: blue3F9D,
                                          ),
                                        )
                                      ],
                                    ),
                                    Text_Widget(
                                      text: "12-08-2024   12:40 PM",
                                      fontSize: font9,
                                      fontweight: wt500,
                                      color: grey8585,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        Container(
                            width: width / 1,
                            height: height / 48,
                            decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(58)),
                            child: provider.isExpanded(index)
                                ? Center(
                                    child: Text_Widget(
                                      text: "Show Less",
                                      fontSize: font9,
                                      fontweight: wt500,
                                      color: blue3F9D,
                                    ),
                                  )
                                : Center(
                                    child: Text_Widget(
                                      text: "Show more",
                                      fontSize: font9,
                                      fontweight: wt500,
                                      color: blue3F9D,
                                    ),
                                  )),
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

//   @override
//   Widget build(BuildContext context) {
//     final homeProvider = Provider.of<SalesmanController_SalesManager>(context);
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;

//     return Column(
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             SearchBar_Widget(
//               length: width / 1.35,
//               label: "Search",
//             ),
//             Filter_Widget(onPressed: () {}),
//           ],
//         ),
//         sizedBoxHT16,
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             InkWell(
//               onTap: () => _selectFromDate(context),
//               child: Container(
//                 padding: const EdgeInsets.only(left: 12, top: 4),
//                 height: height / 17.5,
//                 width: width / 2.2,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(14),
//                   color: whiteFFFF,
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     const Icon(
//                       Icons.calendar_month,
//                       color: grey5454,
//                     ),
//                     sizedBoxWT10,
//                     homeProvider.selectedSalesReportFromDate != null
//                         ? Text(DateFormat('dd-MM-yyyy')
//                             .format(homeProvider.selectedSalesReportFromDate!))
//                         : const Text("From Date"),
//                   ],
//                 ),
//               ),
//             ),
//             InkWell(
//               onTap: () => _selectToDate(context),
//               child: Container(
//                 padding: const EdgeInsets.only(left: 12, top: 4),
//                 height: height / 17.5,
//                 width: width / 2.2,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(14),
//                   color: whiteFFFF,
//                 ),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     const Icon(
//                       Icons.calendar_month,
//                       color: grey5454,
//                     ),
//                     sizedBoxWT10,
//                     homeProvider.selectedSalesReportToDate != null
//                         ? Text(DateFormat('dd-MM-yyyy')
//                             .format(homeProvider.selectedSalesReportToDate!))
//                         : const Text("To Date"),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//         sizedBoxHT16,
//         InkWell(
//           onTap: () {
//             Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const ProductWiseSaleScreen(),
//                 ));
//           },
//           child: Container(
//             margin: const EdgeInsets.symmetric(horizontal: 16),
//             padding: const EdgeInsets.only(left: 15),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(8),
//               color: blue8ED0,
//             ),
//             child: Row(
//               children: [
//                 Container(
//                   width: width / 20,
//                   height: height / 40,
//                   decoration: const BoxDecoration(
//                     image: DecorationImage(
//                       image: AssetImage('assets/icons/inventory_Icon.png'),
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 sizedBoxWT10,
//                 Text_Widget(
//                   text: 'Product wise sales',
//                   fontSize: font14,
//                   fontweight: wt500,
//                   color: whiteFFFF,
//                 ),
//                 const Spacer(),
//                 const Icon(Icons.navigate_next_outlined,
//                     color: whiteFFFF, size: 15),
//               ],
//             ),
//           ),
//         ),
//         sizedBoxHT16,
//         Consumer<SaleReportScreenController>(
//             builder: (context, provider, child) {
//           return ListView.builder(
//             itemCount: 10,
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             itemBuilder: (context, index) {
//               return InkWell(
//                 onTap: () {
//                   provider.toggle(index); // Toggle the specific index
//                 },
//                 child: AnimatedContainer(
//                   duration: const Duration(milliseconds: 300),
//                   padding:
//                       const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//                   margin:
//                       const EdgeInsets.only(left: 16, right: 16, bottom: 16),
//                   decoration: BoxDecoration(
//                     color: whiteFFFF,
//                     borderRadius: BorderRadius.circular(16),
//                     boxShadow: [
//                       BoxShadow(
//                         color: grey.withOpacity(0.2),
//                         spreadRadius: 1,
//                         blurRadius: 2,
//                         offset: const Offset(0, 1),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         children: [
//                           Text_Widget(text: "Customer Type", fontSize: font11),
//                           Container(
//                             padding: const EdgeInsets.symmetric(horizontal: 6),
//                             margin: const EdgeInsets.symmetric(horizontal: 5),
//                             constraints: BoxConstraints(maxWidth: width / 1.6),
//                             decoration: BoxDecoration(
//                               color: greyF3F3,
//                               borderRadius: BorderRadius.circular(16),
//                             ),
//                             child: Text_Widget(
//                               text: 'Residency Customer',
//                               fontSize: font11,
//                               color: blue3F9D,
//                             ),
//                           )
//                         ],
//                       ),
//                       if (provider.isExpanded(index))
//                         Padding(
//                           padding: const EdgeInsets.only(top: 6),
//                           child: Text_Widget(
//                               text: "Expanded Content Goes Here",
//                               fontSize: font11),
//                         ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           );
//         }),
//       ],
//     );
//   }
// }
