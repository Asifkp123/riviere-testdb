import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/stock_transferview.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

import '../../../../../Widgets/searchBar_Widget.dart';

class StockTransfer extends StatelessWidget {
  const StockTransfer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(title: "Stock Transfer"),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
          child: Column(
            children: [
              const SearchBar_Widget(label: "Search",textColor: grey9B9B,),
              sizedBoxHT15,
              StockView()
        
        
            ],
          ),
        ),
      ),
    );
  }
}
