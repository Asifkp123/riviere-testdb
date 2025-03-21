import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/cancelledOrderCard_salesExecutive.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/deliveredOrderList_selesExecutive.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/pendingOrderList_salesExecutive.dart';

import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import 'createPhoneOrderScreen_salesExecutive.dart';

class PhoneOrder2Screen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  PhoneOrder2Screen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});
  final List<String> customerTypes = [
    'Residence Customer',
    'Corporate Customer',
    'Shop',
    'Watchman',
    'Corporate Customer',
  ];
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: 'Phone Orders',
          backgroundColor: whiteFFFF,
          onBackPressed: () {
            back(context);
          },
          height: 66,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Container(
                  height: 50,
                  width: width / 1.03,
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  decoration: BoxDecoration(
                    border: Border.all(color: whiteE6E6, width: 0.5),
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child:
                      Consumer<MainProvider>(builder: (context, value, child) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        value.currentPhoneOrderTab == 'Pending'
                            ? FittedBox(
                                child: CustomButtonForPhoneOrderTab(
                                    text: 'Pending',
                                    text1: '10',
                                    radius: 13,
                                    backgroundColor:
                                        value.currentPhoneOrderTab == 'Pending'
                                            ? blue3F9D
                                            : greyF3F3,
                                    textColor:
                                        value.currentPhoneOrderTab == 'Pending'
                                            ? whiteFFFF
                                            : black0000,
                                    onPressed: () {
                                      value.updatePhoneOrderTab('Pending');
                                    }),
                              )
                            : Expanded(
                                child: CustomButtonForPhoneOrderTab(
                                    text: 'Pending',
                                    text1: '10',
                                    radius: 13,
                                    backgroundColor:
                                        value.currentPhoneOrderTab == 'Pending'
                                            ? blue3F9D
                                            : greyF3F3,
                                    textColor:
                                        value.currentPhoneOrderTab == 'Pending'
                                            ? whiteFFFF
                                            : black0000,
                                    onPressed: () {
                                      value.updatePhoneOrderTab('Pending');
                                    }),
                              ),
                        sizedBoxWT5,
                        value.currentPhoneOrderTab == 'Completed'
                            ? FittedBox(
                                child: CustomButtonForPhoneOrderTab(
                                    text: 'Completed',
                                    text1: '2',
                                    radius: 13,
                                    backgroundColor:
                                        value.currentPhoneOrderTab ==
                                                'Completed'
                                            ? blue3F9D
                                            : greyF3F3,
                                    textColor: value.currentPhoneOrderTab ==
                                            'Completed'
                                        ? whiteFFFF
                                        : black0000,
                                    onPressed: () {
                                      value.updatePhoneOrderTab('Completed');
                                    }),
                              )
                            : Expanded(
                                child: CustomButtonForPhoneOrderTab(
                                    text: 'Completed',
                                    text1: '2',
                                    radius: 13,
                                    backgroundColor:
                                        value.currentPhoneOrderTab ==
                                                'Completed'
                                            ? blue3F9D
                                            : greyF3F3,
                                    textColor: value.currentPhoneOrderTab ==
                                            'Completed'
                                        ? whiteFFFF
                                        : black0000,
                                    onPressed: () {
                                      value.updatePhoneOrderTab('Completed');
                                    }),
                              ),
                        sizedBoxWT5,
                        value.currentPhoneOrderTab == 'Cancelled'
                            ? FittedBox(
                                child: CustomButtonForPhoneOrderTab(
                                    text: 'Cancelled',
                                    text1: '2',
                                    radius: 13,
                                    backgroundColor:
                                        value.currentPhoneOrderTab ==
                                                'Cancelled'
                                            ? blue3F9D
                                            : greyF3F3,
                                    textColor: value.currentPhoneOrderTab ==
                                            'Cancelled'
                                        ? whiteFFFF
                                        : black0000,
                                    onPressed: () {
                                      value.updatePhoneOrderTab('Cancelled');
                                    }),
                              )
                            : Expanded(
                                child: CustomButtonForPhoneOrderTab(
                                    text: 'Cancelled',
                                    text1: '2',
                                    radius: 13,
                                    backgroundColor:
                                        value.currentPhoneOrderTab ==
                                                'Cancelled'
                                            ? blue3F9D
                                            : greyF3F3,
                                    textColor: value.currentPhoneOrderTab ==
                                            'Cancelled'
                                        ? whiteFFFF
                                        : black0000,
                                    onPressed: () {
                                      value.updatePhoneOrderTab('Cancelled');
                                    }),
                              ),
                      ],
                    );
                  }),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: SearchBar_Widget(
                    label: 'Search',
                    textColor: grey,
                    length: width / 1.1,
                  ),
                ),
                Consumer<MainProvider>(builder: (context, value, child) {
                  return value.currentPhoneOrderTab == 'Pending'
                      ?  PendingOrdersList_salesExecutive(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,)
                      : value.currentPhoneOrderTab == 'Completed'
                          ? const DeliveredOrdersList_salesExecutive()
                          : ListView.separated(
                              physics: NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: customerTypes.length,
                              separatorBuilder: (context, index) =>
                                  SizedBox(height: 10),
                              itemBuilder: (context, index) {
                                return CancelledOrderCard_salesExecutive(
                                  customerType: customerTypes[index],
                                );
                              },
                            );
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

class CustomButtonForPhoneOrderTab extends StatelessWidget {
  final String text;
  final FontWeight? fontweight;
  final String text1;
  final double radius;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback onPressed;
  double? width;
  double? height;
  double? fontSize;

  CustomButtonForPhoneOrderTab({
    Key? key,
    required this.text,
    required this.text1,
    required this.radius,
    required this.backgroundColor,
    required this.textColor,
    required this.onPressed,
    this.width,
    this.height,
    this.fontSize,
    this.fontweight,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10),
        height: height ?? 35,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: backgroundColor,
        ),
        child: Consumer<MainProvider>(builder: (context1, val, child) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              val.currentPhoneOrderTab == text
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text_Widget(
                          text: text,
                          fontSize: fontSize ?? font13,
                          fontweight: fontweight,
                          color: textColor,
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(top: 3, bottom: 3, left: 3),
                          child: CircleAvatar(
                            backgroundColor: white24,
                            radius: radius,
                            child: Text_Widget(
                              text: text1,
                              fontSize: fontSize ?? font12,
                              color: textColor,
                            ),
                          ),
                        )
                      ],
                    )
                  : Text_Widget(
                      text: text,
                      fontSize: fontSize ?? font13,
                      fontweight: fontweight,
                      color: textColor,
                    ),
            ],
          );
        }),
      ),
    );
  }
}
