import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/AlertBoxes/alertBox_OrderCancellation.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/costomerCanceled_Widget.dart';
import 'package:riviere/Widgets/customerUnavailable_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';


class orderCancellation_ForSaleExecutive extends StatefulWidget {
  const orderCancellation_ForSaleExecutive({super.key});

  @override
  State<orderCancellation_ForSaleExecutive> createState() => _orderCancellation_ForSaleExecutiveState();
}

class _orderCancellation_ForSaleExecutiveState extends State<orderCancellation_ForSaleExecutive> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Order Cancellation',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: DefaultTabController(
        length: 2, // Number of tabs
        child: Column(
          children: [
            sizedBoxHT20,
            Center(child: Image.asset("assets/icons/orderCancel.png", scale: 1)),
            sizedBoxHT10,
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text_Widget(
                  text: 'Order Cancellation, before you go...',
                  fontSize: font14,
                  fontweight: wt500,
                  color: black0000,
                ),
                Text_Widget(
                  text: 'Please tell us why it was cancelled?',
                  fontSize: font12,
                  fontweight: wt400,
                  color: grey5454,
                ),
              ],
            ),
            sizedBoxHT10,
            TabBar(
              unselectedLabelColor: grey5454,
              labelColor: blue8ED0,
              indicatorColor: blue8ED0,
              indicatorWeight: width/95,
              tabs: [
                Tab(text: 'Customer Canceled'),
                Tab(text: 'Customer Unavailable'),
              ],
              indicatorSize: TabBarIndicatorSize.tab,
            ),
            Expanded(
              child: TabBarView(
                children: [
                  CustomerCanceledWidget(),
                  CustomerUnavailableWidget(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 45,left: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                "Go Back",
                style: TextStyle(
                  color: blue8ED0,
                  fontSize: 14,
                  fontWeight: wt600,
                ),
              ),
            ),
            sizedBoxWT10,
            PrimaryButton_Widget(text: 'Continue', onPressed: () {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return const AlertBoxOrderCancellation();
                },
              );
            },
              width: width/2.25,height: height/20.5,textColor: whiteFFFF,),
          ],
        ),
      ),
    );
  }
}
