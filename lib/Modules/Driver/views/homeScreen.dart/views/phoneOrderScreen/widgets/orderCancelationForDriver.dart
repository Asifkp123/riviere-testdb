import 'package:flutter/material.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/widgets/alertBoxOrderCancelationForDriver.dart';

import '../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../Constants/fontSize.dart';
import '../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../Constants/myColors.dart';
import '../../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../../../Widgets/costomerCanceled_Widget.dart';
import '../../../../../../../Widgets/customerUnavailable_Widget.dart';
import '../../../../../../../Widgets/textWidget/texts_Widget.dart';

class OrderCancellation_ForDriver extends StatefulWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   OrderCancellation_ForDriver({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  State<OrderCancellation_ForDriver> createState() =>
      _OrderCancellation_ForDriverState();
}

class _OrderCancellation_ForDriverState
    extends State<OrderCancellation_ForDriver> {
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
            Center(
                child: Image.asset("assets/icons/orderCancel.png", scale: 1)),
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
              indicatorWeight: width / 95,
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
        padding: const EdgeInsets.only(bottom: 10, left: 10, right: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Expanded(
              child: TextButton(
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
            ),
            sizedBoxWT10,
            Expanded(
              child: PrimaryButton_Widget(
                text: 'Continue',
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return  AlertBoxOrderCancellationForDriver(addedByName:widget.addedByName , addedById: widget.addedById,addedByPhone: widget.addedByPhone,);
                    },
                  );
                },
                textColor: whiteFFFF,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
