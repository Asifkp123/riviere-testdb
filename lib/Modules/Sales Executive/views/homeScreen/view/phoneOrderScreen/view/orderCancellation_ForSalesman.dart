import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Widgets/AlertBoxes/alertBox_OrderCancellation.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/costomerCanceled_Widget.dart';
import 'package:riviere/Widgets/customerUnavailable_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../models/customerDetailsModel.dart';


class OrderCancellationForSalesman extends StatefulWidget {
  CustomerDetailsModel customerData;
  String fromWhere,phoneOrderId,userDesignation;
   OrderCancellationForSalesman({super.key,required this.customerData,required this.fromWhere,required this.phoneOrderId,required this.userDesignation,});
  @override
  State<OrderCancellationForSalesman> createState() => _OrderCancellationForSalesmanState();
}
class _OrderCancellationForSalesmanState extends State<OrderCancellationForSalesman> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
      salesmanPro.selectedCancelReason = '';
      salesmanPro.unAvailableReason = '';
      salesmanPro.selectedCancellationTye("Cancelled");
    });
  }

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
            Consumer<SalesManProvider>(
              builder: (context21,salesmanPro,child) {
                return TabBar(
                  unselectedLabelColor: grey5454,
                  labelColor: blue8ED0,
                  indicatorColor: blue8ED0,
                  indicatorWeight: width/95,
                  onTap: (index){
                    if(index==0){
                      salesmanPro.unAvailableReason = '';
                      salesmanPro.selectedUnavailableReason('');
                      salesmanPro.selectedCancellationTye("Cancelled");
                    }else{
                      salesmanPro.selectedCancelReason = '';
                      salesmanPro.setSelectedReason('');
                      salesmanPro.selectedCancellationTye("Unavailable");
                    }
                  },
                  tabs: const [
                    Tab(text: 'Customer Cancelled'),
                    Tab(text: 'Customer Unavailable'),
                  ],
                  indicatorSize: TabBarIndicatorSize.tab,
                );
              }
            ),
            const Expanded(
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
            Consumer<SalesManProvider>(
              builder: (context32,salesmanPro,child) {
                return PrimaryButton_Widget(text: 'Continue',
                  onPressed: () {
                    if(salesmanPro.selectedCancelReason.isEmpty&&salesmanPro.unAvailableReason.isEmpty){
                      showSnackbar(context,"Please select a reason for cancellation");
                      return;
                    }
                    if (salesmanPro.selectedCancelReason == 'Other Reason' &&
                        salesmanPro.otherCancelReasonController.text.trim().isEmpty) {
                      showSnackbar(context, "Please enter the reason for cancellation");
                      return;
                    }
                    if (salesmanPro.unAvailableReason == 'Other Reason' &&
                        salesmanPro.otherUnavailableReasonController.text.trim().isEmpty) {
                      showSnackbar(context, "Please enter the reason for cancellation");
                      return;
                    }
                    showDialog(
                      barrierDismissible:true,
                      context: context,
                      builder: (BuildContext context25) {
                        return  OrderCancellationConfirmation(customerData: widget.customerData,fromWhere: widget.fromWhere, phoneOrderId: widget.phoneOrderId,userDesignation: widget.userDesignation,);
                      },
                    );


                },
                  width: width/2.25,height: height/20.5,textColor: whiteFFFF,);
              }
            ),
          ],
        ),
      ),
    );
  }
}
