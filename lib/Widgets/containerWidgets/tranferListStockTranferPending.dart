import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Widgets/AlertBoxes/alertBox_Approved.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/containerWidgets/wareHouseListStockTransferPending.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Modules/Sales Executive/controller/salesExecutiveHomeScreenProvider.dart';

Widget tranferListStockTranfer(BuildContext context) {
  var width = MediaQuery.of(context).size.width;
  return Consumer<SalesExecutiveHomeScreenProvider>(
      builder: (context, value, child) {
    return ListView.builder(
      itemCount: 2,
      shrinkWrap: true,
      physics: ScrollPhysics(),
      itemBuilder: (context, index) {
        bool isContainerVisible = value.visibleIndexes.contains(index);
        return isContainerVisible
            ? Container(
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
                                  Icon(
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
                                text:
                                    '08/12/2024', // Change this dynamically if needed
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
                                text:
                                    '10:00 AM', // Change this dynamically if needed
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
                      backgroundColor: Color.fromARGB(255, 204, 255, 204),
                      filledCount: 10,
                      emptyCount: 20,
                      items: [
                        {'label': 'Hot & Cool Dispenser', 'count': '3'},
                        {'label': 'Mini Water Dispenser', 'count': '4'},
                        {'label': 'Bottle Rak', 'count': '4'},
                        {'label': '330 ml x 24 Pcs', 'count': '100'},
                      ],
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
                            value.hideContainer(index);
                          });
                        });
                      },
                    ),
                  ],
                ),
              )
            : SizedBox.shrink();
      },
    );
  });
}
