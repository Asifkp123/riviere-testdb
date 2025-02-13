import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Widgets/containerWidgets/stockTransferContainer_Widget.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Modules/Sales Executive/controller/salesExecutiveHomeScreenProvider.dart';
import '../AlertBoxes/alertBox_Approved.dart';
import '../buttonWidgets/primaryButton_Widget.dart';
import '../textWidget/texts_Widget.dart';

Widget warehouseListStockTranfer() {
  return Consumer<SalesExecutiveHomeScreenProvider>(
      builder: (context, value, child) {
    return ListView.builder(
      shrinkWrap: true,
      scrollDirection: Axis.vertical,
      physics: ScrollPhysics(),
      itemCount: 2,
      itemBuilder: (context, index) {
        bool isContainerVisible = value.visibleIndexesWare.contains(index);

        return isContainerVisible
            ? Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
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
                                text: '08/12/2024',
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
                                text: '10:00 AM',
                                fontSize: font14,
                                fontweight: wt500,
                                color: grey5454,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const StockTransferContainer_Widget(
                      title: 'Loaded',
                      filledCount: 10,
                      emptyCount: 20,
                      items: [
                        {'label': 'Hot & Cool Dispenser', 'count': '3'},
                        {'label': 'Mini Water Dispenser', 'count': '4'},
                        {'label': 'Bottle Rak', 'count': '4'},
                        {'label': '330 ml x 24 Pcs', 'count': '100'},
                      ],
                      icon: CupertinoIcons.arrow_up_circle_fill,
                      color: greenA140,
                    ),
                    const StockTransferContainer_Widget(
                      title: 'Unloaded',
                      filledCount: 10,
                      emptyCount: 20,
                      backgroundColor: Color.fromARGB(255, 255, 228, 224),
                      items: [
                        {'label': 'Hot & Cool Dispenser', 'count': '3'},
                        {'label': 'Mini Water Dispenser', 'count': '4'},
                        {'label': 'Bottle Rak', 'count': '4'},
                        {'label': '330 ml x 24 Pcs', 'count': '100'},
                      ],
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
                            value.hideContainerWare(index);
                          });
                        }),
                  ],
                ),
              )
            : Center(
                child: Text(
                "No Data",
                style: TextStyle(fontSize: 12),
              ));
      },
    );
  });
}
