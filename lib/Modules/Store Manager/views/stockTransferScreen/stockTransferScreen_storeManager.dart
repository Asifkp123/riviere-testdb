
import 'package:flutter/material.dart';

import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Manager/views/stockTransferScreen/stockTransferApproved_stockManager.dart';
import 'package:riviere/Modules/Store%20Manager/views/stockTransferScreen/stockTransferPending_stockManager.dart';
import 'package:riviere/Modules/Store%20Manager/views/stockTransferScreen/view/stockTranscferWithContinue2_ForStoreManager.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';


// ignore: camel_case_types
class StockTransferScreen_StoreManager extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   StockTransferScreen_StoreManager({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: whiteF7F7,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Container(
            color: whiteF7F7,
            child:  Align(
              alignment: Alignment.centerLeft,
              child: TabBar(
                indicatorColor: blue8ED0,
                labelColor: black1111,
                unselectedLabelColor: black1111,
                labelStyle: TextStyle(fontSize: font22, fontWeight: wt500),
                unselectedLabelStyle: TextStyle(fontSize: font14, fontWeight:wt400),
                dividerColor: Colors.transparent,
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                tabs: const [
                  Tab(text: 'Pending'),
                  Tab(text: 'Approved'),
                ],
              ),
            ),
          ),
        ),
        body: const TabBarView(
          children: [
            StockTransferPending_storeManager(),
            StockTransferApproved_storeManager(),
          ],
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(10),
          child: PrimaryButton_Widget(
            text: 'Transfer',
            backgroundColor: blue3F9D,
            width: width / 1.1,
            height: height / 17,
            onPressed: () {
              callNext( StockTransferWithContinue2_ForStoreManager(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,), context);
            },
          ),
        ),
      ),
    );
  }
}

