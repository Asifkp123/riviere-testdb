import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Widgets/containerWidgets/stockTransferContainer_Widget.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Modules/Sales Executive/controller/salesExecutiveHomeScreenProvider.dart';
import '../../Modules/Sales Executive/models/stockTransferModel.dart';
import '../AlertBoxes/alertBox_Approved.dart';
import '../buttonWidgets/primaryButton_Widget.dart';
import '../textWidget/texts_Widget.dart';

Widget warehouseListStockTranfer(BuildContext context) {
  var width = MediaQuery.of(context).size.width;
  return Consumer<SalesExecutiveProvider>(
      builder: (context12, saleExPro, child) {


        return Column(
      children: [
        ListView.builder(
          shrinkWrap: true,
          scrollDirection: Axis.vertical,
          physics: const ScrollPhysics(),
          itemCount: saleExPro.filterStockTransferList.length,
          itemBuilder: (context56, index) {
            var item=saleExPro.filterStockTransferList[index];
            return saleExPro.filterStockTransferList.any((transfer) =>transfer.transferId == item.transferId)?
               Container(
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                    margin: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: yellowEB,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: grey.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 4,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: 'Warehouse AUH',
                                    fontSize: font16,
                                    fontweight: wt500,
                                  ),
                                  Text_Widget(
                                    text: outputDateFormat1.format(item.addedDate),
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text_Widget(
                                    text: 'Pending',
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: red30000,
                                  ),
                                  Text_Widget(
                                    text: outputTimeFormat.format(item.addedDate),
                                    fontSize: font14,
                                    fontweight: wt500,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        item.transferType=="LOADED"?
                         StockTransferContainer_Widget(
                          title:'Loaded',
                          filledCount: item.filledFiveGallonBottle,
                          emptyCount: item.emptyFiveGallonBottle,
                          items:item.otherProductsList.map((product) {
                            return {
                              'label': product.productName,
                              'count': product.quantity.toString(),
                            };
                          }).toList(),
                          icon: CupertinoIcons.arrow_up_circle_fill,
                          color: greenA140,
                        ):
                         StockTransferContainer_Widget(
                          title: 'Unloaded',
                           filledCount: item.filledFiveGallonBottle,
                           emptyCount: item.emptyFiveGallonBottle,
                          backgroundColor: const Color.fromARGB(255, 255, 228, 224),
                          items:item.otherProductsList.map((product) {
                            return {
                              'label': product.productName,
                              'count': product.quantity.toString(),
                            };
                          }).toList(),
                          icon: CupertinoIcons.arrow_down_circle_fill,
                        ),
                        sizedBoxHT5,
                        PrimaryButton_Widget(
                            text: 'Approve',
                            backgroundColor: blue8ED0,
                            width: MediaQuery.of(context).size.width / 1.25,
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return AlertBoxApprove();
                                },
                              ).then((_) {
                                Future.delayed(Duration(seconds: 1));
                                // value.hideContainerWare(index);
                              });
                            }),
                      ],
                    ),
                  ):
               Container(
              padding:
              const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
              margin:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: blueF3FF,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 4,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  CupertinoIcons.arrow_down_circle_fill,
                                  color: grey5D5D,
                                  size: 18,
                                ),
                                sizedBoxWT3,
                                Text_Widget(
                                  text: 'Transfer From : ',
                                  fontSize: font16,
                                  fontweight: wt500,
                                ),
                                Text_Widget(
                                  text:
                                  'Route 102', // Change this dynamically if needed
                                  fontSize: font16,
                                  fontweight: wt500,
                                ),
                              ],
                            ),
                            Text_Widget(
                              text: outputTimeFormat.format(item.addedDate),
                              fontSize: font14,
                              fontweight: wt500,
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text_Widget(
                              text: 'Pending',
                              fontSize: font14,
                              fontweight: wt500,
                              color: red30000,
                            ),
                            Text_Widget(
                              text: outputTimeFormat.format(item.addedDate),
                              fontSize: font14,
                              fontweight: wt500,
                              color: grey5454,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  StockTransferContainer_Widget(
                    backgroundColor: const Color.fromARGB(255, 204, 255, 204),
                    filledCount: item.filledFiveGallonBottle,
                    emptyCount: item.emptyFiveGallonBottle,
                    items:item.otherProductsList.map((product) {
                      return {
                        'label': product.productName,
                        'count': product.quantity.toString(),
                      };
                    }).toList(),
                  ),
                  sizedBoxHT5,
                  PrimaryButton_Widget(
                    text: 'Approve',
                    backgroundColor: blue8ED0,
                    width: width / 1.25,
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertBoxApprove();
                        },
                      ).then((_) {
                        Future.delayed(Duration(seconds: 1), () {
                          // value.hideContainer(index);
                        });
                      });
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  });
}
