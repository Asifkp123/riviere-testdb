import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Widgets/AccessoriesWidget.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/AlertBoxes/AlertBox_ProcessCompleted.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../Widgets/containerWidgets/capacity100Container_Widget.dart';
import '../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../Widgets/petBottlesWidget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import 'Transfer.dart';

class TransferPreviewScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String userRegionId;
  String userRegion;
  String userRouteId;
  String userRoute;
  String userDesignation;
  TransferPreviewScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.userRegionId,
    required this.userRegion,
    required this.userRouteId,
    required this.userRoute,
    required this.userDesignation,
    });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Transfer Preview',
        onBackPressed: () {
          Navigator.pushReplacement(
              context, MaterialPageRoute(builder: (context) =>
              Transfer(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,
                userRoute: userRoute, userRegionId: userRegionId, userRegion: userRegion, userRouteId: userRouteId, userDesignation: userDesignation,)));
        },
        height: height / 12.7,
      ),
      bottomNavigationBar: Container(
        height: height / 12,
        width: width / 1,
        decoration: BoxDecoration(
          color: greyF4F4,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          child: PrimaryButton_Widget(
            text: 'Submit',
            onPressed: () {
              showCustomDialog(context,addedById,addedByPhone,addedByName,userRoute,userRegionId,userRegion,userDesignation,userRouteId);
            },
            width: width / 12,
            // height: height/18.5,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10),
              child: StockTransferContainer_Widget(
                title: 'Loaded',
                icon: CupertinoIcons.arrow_up_circle_fill,
                color: greenA140,
                filledCount: 12,
                emptyCount: 23,
                items: [
                  {'label': 'Hot&Cool dispenser', 'count': '3'},
                  {'label': 'Bottle Rak', 'count': '4'},
                  {'label': 'Mini water Dispenser', 'count': '4'},
                  {'label': 'Manual pump', 'count': '4'},
                ],
              ),
            ),
            sizedBoxHT5,
            // Transfer Preview text
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15, bottom: 15),
                  child: Text_Widget(
                    text: 'Transfer Preview',
                    fontSize: font16,
                    fontweight: wt600,
                    color: black1111,
                  ),
                ),
              ],
            ),
            Capacuty100_Container(
              backgroundColor: whiteFFFF,
            ),
            // TransferpreviewchartWidget(),
            sizedBoxHT10,
            /// petBottles text
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15, top: 5, bottom: 15),
                  child: Text_Widget(
                    text: 'Pet Bottles',
                    fontSize: font16,
                    fontweight: wt600,
                    color: black1111,
                  ),
                ),
              ],
            ),
            PetBottlesWidget(),
            /// Accessories
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15, top: 5, bottom: 15),
                  child: Text_Widget(
                    text: 'Accessories',
                    fontSize: font16,
                    fontweight: wt600,
                    color: black1111,
                  ),
                ),
              ],
            ),
            AccessoriesWidget(),

            sizedBoxHT5,
          ],
        ),
      ),
    );
  }
}

void showCustomDialog(BuildContext context,String addedById,String addedByPhone,String addedByName, String userRoute, String userRegionId, String userRegion, String userDesignation, String userRouteId) {
  var width = MediaQuery.of(context).size.width;
  var height = MediaQuery.of(context).size.height;
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertBox_ProcessCompleted(stockTransferScreenForSalesExecutive: false,
        stockTransferScreenForDriver: true,
        fromStoreManagerInventory: false,
        fromStoreManagerStockTransfer: false,
        stockTransfer3ForStoreOperator: false,
        stockTransferScreenForStoreManagerWeb: false,
        stockInventoryTransferScreenForStoreManagerWeb: false,
        addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,
        userRoute: userRoute,
        userRegionId: userRegionId,
        userRegion: userRegion,
        userDesignation: userDesignation,
        userRouteId: userRouteId,
      );
    },
  );
}
