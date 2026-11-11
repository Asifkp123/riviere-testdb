import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/stockTransferScreen/stockTransferApproved_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/stockTransferScreen/stockTransferPending_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/stockTransferScreen/transfer_for_salesexecutives.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';

import 'package:riviere/Modules/Common/StaffCouponTransferMobilePage.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButtonWithIcon_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import 'RejectedStockTransfersScreen.dart';

class StockTransferScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone,region,regionId;
   StockTransferScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.region,required this.regionId});

  @override
  Widget build(BuildContext context) {

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  height: 45,
                  child: Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        flex: 2,
                        child:  Consumer2<MainProvider,SalesExecutiveProvider>(
                            builder: (context588,value,salesExPro,child) {
                            return SearchBar_Widget(
                              length: width / 1.58,
                              label: "Search ",
                              onChanged: (item){
                                salesExPro.searchStockList(item,value.currentStockTransferTab);
                              },
                            );
                          }
                        ),
                      ),
                      sizedBoxWT8,
                      sizedBoxWT8,
                      Expanded(
                        flex: 1,
                        child: PrimaryButtonWithIcon_Widget(
                          fontSize: 11,
                          text: 'Transfer',
                          onPressed: () {
                            callNext(
                              TransferForSalesExecutives(
                                addedByPhone: addedByPhone,
                                addedById: addedById,
                                addedByName: addedByName,
                              ),
                              context,
                            );
                          },
                        ),
                      ),
                      sizedBoxWT8,
                      Expanded(
                        flex: 1,
                        child: InkWell(
                          onTap: () {
                            callNext(
                              StaffCouponTransferMobilePage(
                                senderId: addedById,
                                senderName: addedByName,
                                senderRole: 'Sales Executive',
                                senderRegionId: regionId,
                                senderRegionName: region,
                              ),
                              context,
                            );
                          },
                          child: Container(
                            height: 40,
                            decoration: BoxDecoration(
                              color: const Color(0xFF2C3F9D),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.swap_horiz_rounded, color: Colors.white, size: 14),
                                  SizedBox(width: 3),
                                  Text(
                                    'Coupon',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Consumer2<MainProvider,SalesExecutiveProvider>(builder: (context588, value,exe ,child) {
                return Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 32, vertical: 8.0),
                  child: Row(
                    children: [
                      Column(
                        children: [
                          InkWell(
                            child: Text_Widget(
                              text: 'Pending',
                              fontSize: value.currentStockTransferTab == 'Pending'
                                  ? font22
                                  : font14,
                              fontweight: wt500,
                            ),
                            onTap: () {
                              value.updateStockTransferTab('Pending');
                              exe.getExecutivePendingCoupons(addedById);
                            },
                          ),
                          if (value.currentStockTransferTab == 'Pending')
                            Container(
                              margin: const EdgeInsets.only(top: 4),
                              height: 3,
                              width: 90,
                              color: blue8ED0,
                            ),
                        ],
                      ),
                      sizedBoxWT20,
                      Column(
                        children: [
                          Consumer<SalesExecutiveProvider>(
                            builder: (context21,salesExPro,child) {
                              return InkWell(
                                child: Text_Widget(
                                    text: 'Approved',
                                    fontweight: wt500,
                                    fontSize:
                                        value.currentStockTransferTab == 'Approved'
                                            ? font22
                                            : font14),
                                onTap: () {
                                  DateTime day=DateTime.now();
                                  DateTime firstDate = DateTime(day.year, day.month, day.day);
                                  DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                  salesExPro.setStockTransferDate(day);
                                  salesExPro.fetchApproveStockTransfer(addedById,firstDate,endDate);
                                  salesExPro.getExecutiveApprovedCoupons(addedById);
                                  value.updateStockTransferTab('Approved');
                                },
                              );
                            }
                          ),
                          if (value.currentStockTransferTab == 'Approved')
                            Container(
                              margin: const EdgeInsets.only(top: 4),
                              height: 3,
                              width: 110,
                              color: blue8ED0,
                            ),
                        ],
                      ),
                      sizedBoxWT20,
                      Column(
                        children: [
                          Consumer<SalesExecutiveProvider>(
                            builder: (context,salesExPro,chiild) {
                              return InkWell(
                                child: Text_Widget(
                                  text: 'Rejected',
                                  fontSize: value.currentStockTransferTab == 'Rejected'
                                      ? font22
                                      : font14,
                                  fontweight: wt500,
                                ),
                                onTap: () {
                                  DateTime day=DateTime.now();
                                  DateTime firstDate = DateTime(day.year, day.month, day.day);
                                  DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                  salesExPro.setStockTransferDate(day);
                                  salesExPro.getExecutiveApprovedCoupons(addedById);
                                  salesExPro.getExecutiveRejectedCoupons(addedById);
                                  value.updateStockTransferTab('Rejected');


    Provider.of<SalesExecutiveProvider>(context, listen: false)
        .fetchRejectedStockTransfer(firstDate, endDate);
    },

                              );
                            }
                          ),
                          if (value.currentStockTransferTab == 'Rejected')
                            Container(
                              margin: const EdgeInsets.only(top: 4),
                              height: 3,
                              width: 90,
                              color: blue8ED0,
                            ),
                        ],
                      ),
                    ],
                  ),
                );
              }),
              sizedBoxHT20,
              Consumer<MainProvider>(builder: (context56, value, child) {
                return value.currentStockTransferTab == 'Pending'
                    ? StockTransferPending_Screen(regionId:regionId,region:region,userId:addedById,):
                value.currentStockTransferTab == 'Approved'?
                    StockTransferApproved_Screen(regionId:regionId,userId:addedById,):
                RejectedStock(regionId:regionId,userId:addedById,);
              }),
            ],
          ),
        ),
      ),
    );
  }
}
