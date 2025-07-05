import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Widgets/AlertBoxes/alertBox_Approved.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/containerWidgets/tranferListStockTranferApproved.dart';
import '../../../../Widgets/containerWidgets/wareHouseListStockTranferApproved.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class StockTransferApproved_Screen_SalesManager extends StatelessWidget {
  const StockTransferApproved_Screen_SalesManager({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(
            horizontal: 16,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: grey.withOpacity(0.1),
                spreadRadius: 0,
                blurRadius: 2,
                offset: const Offset(0, 0),
              ),
            ],
          ),
          child: HorizontalCalendar(staffRegionId: '',),
        ),
        sizedBoxHT16,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SizedBox(
            height: 45,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 45,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    color: whiteFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: grey.withOpacity(0.1),
                        spreadRadius: 0,
                        blurRadius: 2,
                        offset: const Offset(0, 0),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: yellowFFC1,
                        radius: 7,
                      ),
                      sizedBoxWT5,
                      Text_Widget(text: 'Warehouse', fontSize: font12),
                      sizedBoxWT20,
                      const CircleAvatar(
                        backgroundColor: blueF3FF,
                        radius: 7,
                      ),
                      sizedBoxWT5,
                      Text_Widget(text: 'Route', fontSize: font12),
                      sizedBoxWT40,
                    ],
                  ),
                ),
                sizedBoxWT10,
                Expanded(
                  child: Container(
                    //  height: height / 20.4,
                    width: width / 2.8,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: whiteFFFF,
                      boxShadow: [
                        BoxShadow(
                          color: grey.withOpacity(0.1),
                          spreadRadius: 0,
                          blurRadius: 2,
                          offset: const Offset(0, 0),
                        ),
                      ],
                    ),
                    child: const DropDownButton_Widget(
                      label: 'All',
                      items: [
                        'All',
                        'WareHouse',
                        'Rout',
                      ],
                      // hint:'Rainbow Water LLC' ,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        wareHouseListStockTranferApprovedSalesManager(context),
        sizedBoxHT15,
        tranferListStockTranferApproved(context),
        sizedBoxHT20,
      ],
    );
  }
}



Widget wareHouseListStockTranferApprovedSalesManager(BuildContext context) {
  var width = MediaQuery.of(context).size.width;
  return ListView.builder(
    itemCount: 1,
    shrinkWrap: true,
    physics: ScrollPhysics(),
    itemBuilder: (context, index) {
      return Container(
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
                        text: 'Approved',
                        fontSize: font14,
                        fontweight: wt500,
                        color: greenB315,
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
              filledCount: 5,
              emptyCount: 10,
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
              backgroundColor: Color.fromARGB(255, 255, 228, 224),
              items: [
                {'label': 'Hot & Cool Dispenser', 'count': '3'},
                {'label': 'Mini Water Dispenser', 'count': '4'},
                {'label': 'Bottle Rak', 'count': '4'},
                {'label': '330 ml x 24 Pcs', 'count': '100'},
              ],
              filledCount: 10,
              emptyCount: 20,
              icon: CupertinoIcons.arrow_down_circle_fill,
            ),
            sizedBoxHT5,
            // PrimaryButton_Widget(
            //     text: 'Approve',
            //     backgroundColor: blue8ED0,
            //     width: width / 1.25,
            //     onPressed: () {
            //       showDialog(
            //         context: context,
            //         builder: (context) => AlertBoxApprove(),
            //       );
            //     })
          ],
        ),
      );
    },
  );
}


Widget tranferListStockTranferApproved(BuildContext context) {
  var width = MediaQuery.of(context).size.width;

  return ListView.builder(
    itemCount: 2,
    shrinkWrap: true,
    physics: ScrollPhysics(),
    itemBuilder: (context, index) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        margin: const EdgeInsets.symmetric(horizontal: 16,vertical: 10),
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
                            text: 'Route 102',
                            fontSize: font16,
                            fontweight: wt500,
                          ),
                        ],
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
                        text: 'Approved',
                        fontSize: font14,
                        fontweight: wt500,
                        color: greenB315,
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
            StockTransferContainer_Widget(
              filledCount: 20,
              emptyCount: 10,
              items: [
                {'label': 'Hot & Cool Dispenser', 'count': '3'},
                {'label': 'Mini Water Dispenser', 'count': '4'},
                {'label': 'Bottle Rak', 'count': '4'},
                {'label': '330 ml x 24 Pcs', 'count': '100'},
              ],
              // backgroundColor: blueF3FF, // Uncomment if background color is needed
            ),
          ],
        ),
      );
    },
  );
}

