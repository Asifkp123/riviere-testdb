import 'package:flutter/material.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/stock_transfer_view.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../drivers/views/stock_transferview.dart';
class StockTransferexecutive extends StatelessWidget {
  const StockTransferexecutive({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(title: "Stock Transfer",fontSize: 16),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
          child: Column(
            children: [
              const SearchBar_Widget(label: "Search",textColor: grey9B9B,),
              sizedBoxHT15,
              StockTransferViewexecutive()
            ],
          ),
        ),
      ),
    );
  }
}
