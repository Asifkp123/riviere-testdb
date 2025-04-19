import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/my_functions.dart';
import '../../../../Sales Executive/models/EnquiryModel.dart';
import '../../../../Salesman/models/SalesManPhoneOrderModel.dart';
import '../../../controllers/Salesman/salesmanController_SalesManager.dart';
import '../customerDetailScreenForSalesExective.dart';

class Customer_Refused extends StatelessWidget {
  final VoidCallback onTap;
  final EnquiryModel? customerData;
  String customerregion;
   Customer_Refused({super.key, required this.onTap,this.customerData,required this.customerregion});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SalesmanProvider_SalesManager>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: () => provider.selectFromDate(context),
              child: Container(
                padding: const EdgeInsets.only(
                    left: 16, top: 4, bottom: 4, right: 16),
                height: height / 17.5,
                width: width / 2.2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    provider.selectedFromDateSalesManager != null
                        ? Text(DateFormat('dd/MM/yyyy')
                            .format(provider.selectedFromDateSalesManager!))
                        : Text("From Date",
                            style: GoogleFonts.poppins(
                              color: grey5454,
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                            )),
                    const SizedBox(
                      width: 5,
                    ),
                    const Icon(
                      Icons.calendar_month_outlined,
                      color: black1111,
                      size: 23,
                    ),
                  ],
                ),
              ),
            ),
            InkWell(
              onTap: () => provider.selectToDate(context),
              child: Container(
                padding: const EdgeInsets.only(
                    left: 16, top: 4, bottom: 4, right: 16),
                height: height / 17.5,
                width: width / 2.2,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  color: whiteFFFF,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    provider.selectedToDateSalesManager != null
                        ? Text(DateFormat('dd/MM/yyyy')
                            .format(provider.selectedToDateSalesManager!))
                        : Text("To Date",
                            style: GoogleFonts.poppins(
                              color: grey5454,
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                            )),
                    const SizedBox(
                      width: 5,
                    ),
                    const Icon(
                      Icons.calendar_month_outlined,
                      color: black1111,
                      size: 23,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        sizedBoxHT10,
        Consumer<SalesmanProvider_SalesManager>(
          builder: (context,val,child) {
            return ListView.builder(
              shrinkWrap: true,
              itemCount: val.customersRefferalListSalesManager.length,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                var item=val.customersRefferalListSalesManager[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: InkWell(
                    onTap: () {
                      callNext(CustomerDetailScreenForSalesExecutive(customerData:customerData,customerRegion:customerregion), context);
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Image.asset(
                                    "assets/images/corporate_fare.png",
                                    scale: 4,
                                  ),
                                  sizedBoxWT5,
                                  Text_Widget(
                                    text: item.customerBuildingName.toString(),
                                    fontSize: 14,
                                    fontweight: FontWeight.w500,
                                    color: black1111,
                                  ),
                                ],
                              ),
                              Image.asset(
                                "assets/greenred.png",
                                scale: 3,
                              ),
                            ],
                          ),
                          sizedBoxHT8,
                          Container(
                            width: width / 4,
                            height: height / 38,
                            decoration: BoxDecoration(
                              color: redD8D8,
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: Center(
                              child: Text_Widget(
                                text: "Other Reason",
                                fontSize: font10,
                                fontweight: wt400,
                                color: black0000,
                              ),
                            ),
                          ),
                          sizedBoxHT5,
                          CustomerCardWidget(items: customerData,),
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          //   children: [
                          //     Container(
                          //       padding: EdgeInsets.symmetric(
                          //           horizontal: 8, vertical: 10),
                          //       decoration: BoxDecoration(
                          //           color: whiteF9F9,
                          //           borderRadius: BorderRadius.only(
                          //             topRight: Radius.circular(15),
                          //             bottomRight: Radius.circular(15),
                          //           )),
                          //       child: Column(
                          //         children: [
                          //           Container(
                          //             padding: EdgeInsets.symmetric(
                          //                 horizontal: 8, vertical: 8),
                          //             decoration: BoxDecoration(
                          //                 color: blue008E,
                          //                 borderRadius: BorderRadius.circular(15)),
                          //             child: Column(
                          //               children: [
                          //                 Text_Widget(
                          //                   text: "Room",
                          //                   fontSize: 14,
                          //                   fontweight: FontWeight.w500,
                          //                   color: blueDBF3,
                          //                 ),
                          //                 Text_Widget(
                          //                   text: "306",
                          //                   fontSize: 20,
                          //                   fontweight: FontWeight.w700,
                          //                   color: whiteFFFF,
                          //                 ),
                          //               ],
                          //             ),
                          //           ),
                          //           sizedBoxHT5,
                          //           Row(
                          //             children: [
                          //               Image.asset(
                          //                 "assets/petBottles/bttle.png",
                          //                 scale: 4,
                          //               ),
                          //               Text_Widget(
                          //                 text: "15",
                          //                 fontSize: 16,
                          //                 fontweight: FontWeight.w600,
                          //                 color: blue2C3F,
                          //               ),
                          //             ],
                          //           ),
                          //         ],
                          //       ),
                          //     ),
                          //     sizedBoxWT5,
                          //     Expanded(
                          //       child: Column(
                          //         children: [
                          //           Container(
                          //             // width: width / 1.44,
                          //             decoration: BoxDecoration(
                          //               borderRadius: BorderRadius.circular(12),
                          //               color: const Color.fromARGB(
                          //                   125, 244, 244, 245),
                          //             ),
                          //             padding: const EdgeInsets.symmetric(
                          //                 vertical: 7, horizontal: 13),
                          //             child: Row(
                          //               // crossAxisAlignment:
                          //               // CrossAxisAlignment.start,
                          //               children: [
                          //                 Image.asset(
                          //                   "assets/icons/person2_Icon.png",
                          //                   scale: 2.8,
                          //                 ),
                          //                 sizedBoxWT10,
                          //                 Expanded(
                          //                   child: Column(
                          //                     crossAxisAlignment:
                          //                         CrossAxisAlignment.start,
                          //                     children: [
                          //                       Text_Widget(
                          //                           text: 'customer Name',
                          //                           color: black0000,
                          //                           fontweight: wt500,
                          //                           fontSize: font14),
                          //                       Row(
                          //                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //                         children: [
                          //                           Column(crossAxisAlignment: CrossAxisAlignment.start,
                          //                             children: [
                          //                               Text_Widget(
                          //                                 text: '055 7483347 ',
                          //                                 fontSize: font10,
                          //                                 color: grey5A5A,
                          //                               ),
                          //                               Text_Widget(
                          //                                 text: 'J14602',
                          //                                 fontSize: font10,
                          //                                 color: grey5A5A,
                          //                               ),
                          //                             ],
                          //                           ),
                          //                           Row(
                          //                             mainAxisAlignment:
                          //                             MainAxisAlignment.end,
                          //                             children: [
                          //                               InkWell(
                          //                                 onTap: () {
                          //                                   print('map Button clicked');
                          //                                 },
                          //                                 child: Image.asset(
                          //                                   'assets/mapButton.png',
                          //                                   scale: 4,
                          //                                 ),
                          //                               ),
                          //                               sizedBoxWT5,
                          //                               InkWell(
                          //                                 onTap: () {
                          //                                   print('whatapp Button clicked');
                          //                                 },
                          //                                 child: Image.asset(
                          //                                   'assets/whatsAppButton.png',
                          //                                   scale: 4.2,
                          //                                 ),
                          //                               ),
                          //                               sizedBoxWT5,
                          //                               InkWell(
                          //                                 onTap: () {
                          //                                   print('call Button clicked');
                          //                                 },
                          //                                 child: Image.asset(
                          //                                   'assets/callButton.png',
                          //                                   scale: 3.9,
                          //                                 ),
                          //                               ),
                          //                             ],
                          //                           ),
                          //                         ],
                          //                       ),
                          //                     ],
                          //                   ),
                          //                 ),
                          //
                          //               ],
                          //             ),
                          //           ),
                          //           SizedBox(
                          //             height: 13,
                          //           ),
                          //           Row(
                          //             mainAxisAlignment:
                          //                 MainAxisAlignment.spaceBetween,
                          //             children: [
                          //               Row(
                          //                 children: [
                          //                   Container(
                          //                     padding: const EdgeInsets.symmetric(
                          //                         vertical: 5, horizontal: 6),
                          //                     decoration: BoxDecoration(
                          //                       borderRadius:
                          //                           BorderRadius.circular(42),
                          //                       color: whiteFFFF,
                          //                     ),
                          //                     child: Row(
                          //                       children: [
                          //                         Image.asset(
                          //                           "assets/icons/routeIcon.png",
                          //                           scale: 3,
                          //                         ),
                          //                         const SizedBox(
                          //                           width: 2,
                          //                         ),
                          //                         Text_Widget(
                          //                           text: '109',
                          //                           fontSize: font14,
                          //                           fontweight: wt500,
                          //                         ),
                          //                       ],
                          //                     ),
                          //                   ),
                          //                   SizedBox(
                          //                     width: 5,
                          //                   ),
                          //                   Row(
                          //                     children: [
                          //                       Image.asset(
                          //                         "assets/buildings.png",
                          //                         scale: 6,
                          //                         color: black1111,
                          //                       ),
                          //                       sizedBoxWT5,
                          //                       Text_Widget(
                          //                         text: "01",
                          //                         fontSize: font15,
                          //                         fontweight: wt500,
                          //                         color: black1111,
                          //                       )
                          //                     ],
                          //                   ),
                          //                   SizedBox(
                          //                     width: 5,
                          //                   ),
                          //                   Container(
                          //                     padding: const EdgeInsets.symmetric(
                          //                         vertical: 5, horizontal: 8),
                          //                     decoration: BoxDecoration(
                          //                       borderRadius:
                          //                           BorderRadius.circular(42),
                          //                       color: whiteFFFF,
                          //                     ),
                          //                     child: Row(
                          //                       children: [
                          //                         Image.asset(
                          //                           "assets/icons/stacks.png",
                          //                           scale: 4,
                          //                         ),
                          //                         const SizedBox(
                          //                           width: 2,
                          //                         ),
                          //                         Text_Widget(
                          //                           text: '5',
                          //                           fontSize: font14,
                          //                           fontweight: wt500,
                          //                         ),
                          //                       ],
                          //                     ),
                          //                   ),
                          //                   sizedBoxWT8,
                          //                   Image.asset(
                          //                     "assets/images/img1111.png",
                          //                     scale: 3,
                          //                   )
                          //                 ],
                          //               ),
                          //               Icon(
                          //                 Icons.arrow_forward_ios_rounded,
                          //                 color: blue2C3F,
                          //                 size: 15,
                          //               )
                          //             ],
                          //           )
                          //         ],
                          //       ),
                          //     ),
                          //   ],
                          // )
                        ],
                      ),
                    ),
                  ),
                );
              },
            );
          }
        )
      ],
    );
  }
}
