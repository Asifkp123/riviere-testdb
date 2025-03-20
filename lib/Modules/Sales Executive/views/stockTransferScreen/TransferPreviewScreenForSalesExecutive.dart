import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Sales%20Executive/views/stockTransferScreen/transfer_for_salesexecutives.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/AccessoriesWidget.dart';
import '../../../../Widgets/AlertBoxes/AlertBox_ProcessCompleted.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/containerWidgets/capacity100Container_Widget.dart';
import '../../../../Widgets/containerWidgets/stockTranferContainer_From.dart';
import '../../../../Widgets/containerWidgets/stockTranferContainer_To.dart';
import '../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../Widgets/petBottlesWidget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class TransferPreviewScreenForSalesExecutives extends StatelessWidget {
  final int filledCount;
  final int emptyCound;

  final int filledCountTo;
  final int emptyCoundTo;
  String addedById;
  String addedByName;
  String addedByPhone;

  TransferPreviewScreenForSalesExecutives({
    super.key,
    required this.filledCount,
    required this.emptyCound,
    required this.emptyCoundTo,
    required this.filledCountTo,
    required this.addedById,required this.addedByName,required this.addedByPhone
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Transfer Preview',
        backgroundColor: whiteFFFF,
        onBackPressed: () {
          Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                  builder: (context) => TransferForSalesExecutives(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,)));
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
              showCustomDialog(context, addedById, addedByName,addedByPhone);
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
              child: StockTransferContainer_Widget_To(
                title: 'Transfer to : Route 102',
                icon: CupertinoIcons.arrow_up_circle_fill,
                color: greenA140,
                filledCount: filledCount,
                emptyCount: emptyCound,
                items: [
                  {'label': 'Hot & Cool Dispenser', 'count': '3'},
                  {'label': 'Mini Water Dispenser', 'count': '4'},
                  {'label': 'Bottle Rak', 'count': '4'},
                  {'label': '330 ml x 24 Pcs', 'count': '100'},
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: StockTransferContainer_Widget_From(
                title: 'Transfer From : Route 102',
                icon: CupertinoIcons.arrow_down_circle_fill,
                color: red70000,
                filledCount: filledCountTo,
                emptyCount: emptyCoundTo,
                items: [
                  {'label': 'Hot & Cool Dispenser', 'count': '3'},
                  {'label': 'Mini Water Dispenser', 'count': '4'},
                  {'label': 'Bottle Rak', 'count': '4'},
                  {'label': '330 ml x 24 Pcs', 'count': '100'},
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
            // petBottles text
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
            // Accessories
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

            sizedBoxHT87,
          ],
        ),
      ),
    );
  }
}

void showCustomDialog(BuildContext context,String addedById,String addedByName,String addedByPhone) {
  var width = MediaQuery.of(context).size.width;
  var height = MediaQuery.of(context).size.height;
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertBox_ProcessCompleted(
        stockTransferScreenForDriver: false,
        fromStoreManagerInventory: false,
        fromStoreManagerStockTransfer: false,
        stockTransfer3ForStoreOperator: false,
        stockTransferScreenForSalesExecutive: true,
        stockTransferScreenForStoreManagerWeb: false,
        stockInventoryTransferScreenForStoreManagerWeb: false,
        addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,
      );
    },
  );
}
