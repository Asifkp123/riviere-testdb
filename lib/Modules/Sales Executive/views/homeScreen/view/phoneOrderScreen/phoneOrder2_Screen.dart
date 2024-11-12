import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/enquiryButtonTab_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/cancelledOrderCard_salesExecutive.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/deliveredOrderList_selesExecutive.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/pendingOrderList_salesExecutive.dart';

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/addButton_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/basicButton_Widget.dart';
import '../../../../../../Widgets/containerWidgets/homeContainer_Widget.dart';
import '../../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../customerDetails_Screen.dart';
import 'createPhoneOrderScreen_salesExecutive.dart';

class PhoneOrder2Screen extends StatelessWidget {
  const PhoneOrder2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: 'Phone Orders',
          onBackPressed: () {
            back(context);
          },
          height: height / 12.7,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Container(
                  height: height / 16.86,
                  width: width / 1.03,
                  padding: EdgeInsets.symmetric(horizontal: 13, vertical: 10),
                  decoration: BoxDecoration(
                    border: Border.all(color: whiteE6E6, width: 0.5),
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child:
                      Consumer<MainProvider>(builder: (context, value, child) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        BasicButton_Widget(
                            text: 'Pending',
                            text1: '10',
                            radius: 13,
                            backgroundColor: value.currentItem == 'Pending'
                                ? blue3F9D
                                : greyF3F3,
                            textColor: value.currentItem == 'Pending'
                                ? whiteFFFF
                                : black0000,
                            onPressed: () {
                              value.updateString('Pending');
                            }),
                        BasicButton_Widget(
                            text: 'Delivered',
                            text1: '2',
                            radius: 13,
                            backgroundColor: value.currentItem == 'Delivered'
                                ? blue3F9D
                                : greyF3F3,
                            textColor: value.currentItem == 'Delivered'
                                ? whiteFFFF
                                : black0000,
                            onPressed: () {
                              value.updateString('Delivered');
                            }),
                        BasicButton_Widget(
                            text: 'Cancelled',
                            text1: '2',
                            radius: 13,
                            backgroundColor: value.currentItem == 'Cancelled'
                                ? blue3F9D
                                : greyF3F3,
                            textColor: value.currentItem == 'Cancelled'
                                ? whiteFFFF
                                : black0000,
                            onPressed: () {
                              value.updateString('Cancelled');
                            }),
                      ],
                    );
                  }),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: SearchBar_Widget(
                    label: 'Search',
                    length: width / 1.1,
                  ),
                ),
                Consumer<MainProvider>(builder: (context, value, child) {
                  return value.currentItem == 'Pending'
                      ? const PendingOrdersList_salesExecutive()
                      : value.currentItem == 'Delivered'
                          ? const DeliveredOrdersList_salesExecutive()
                          : CancelledOrderCard_salesExecutive();
                }),
              ],
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.miniEndFloat,
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(
            bottom: 40.0,
          ),
          child: FloatingActionButton(
            shape: CircleBorder(),
            backgroundColor: blue3F9D,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) =>
                        CreatePhoneOrderScreen_salesExecutive()),
              );
            },
            child: Icon(
              Icons.add,
              color: whiteFFFF,
            ),
          ),
        ));
  }
}
