import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'activeCustomersScreen_BM.dart';
import 'inactiveCustomersScreen_BM.dart';

class CustomersScreenBm extends StatelessWidget {
  const CustomersScreenBm({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    final provider=Provider.of<DashboardScreenControllerForAdmin>(context);
    return Scaffold(
      body: Container(
        margin:EdgeInsets.symmetric(horizontal: 30,vertical: 10),
        decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(width / 106.66),
            border: Border.all(color: whiteEBEB)),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(children: [
              SizedBox(
                height: height/29,
              ),
              FilterButtons(),
              provider.currentCustomerTab=='Active Customers'?ActiveCustomersScreenBm(): InactiveCustomersScreenBm()


            ],),
          ),
        ),
      ),);
  }
}
class FilterButtons extends StatelessWidget {
  FilterButtons({
    Key? key,
  }) : super(key: key);

  final List<String> categories = [
    'Active Customers',
    'Inactive Customers',
  ];

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    final filterProvider = Provider.of<DashboardScreenControllerForAdmin>(context);
    return Row(
      children: [
        Expanded(
          child: Container(
            padding:EdgeInsets.symmetric(horizontal: 30,vertical: 10),
            decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(width / 106.66),
                border: Border.all(color: whiteEBEB)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: categories.map((category) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () {
                      filterProvider.updateCustomerTab(category);
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: width/20, vertical: height/120),
                      decoration: BoxDecoration(
                        boxShadow: [BoxShadow(
                          color: whiteEBEB,
                          spreadRadius: 0.5,
                          blurRadius: 1,
                          offset: Offset(1, 1),)],
                        borderRadius: BorderRadius.circular(width/192),


                        color: filterProvider.currentCustomerTab == category
                            ? blue3F9D
                            : whiteF3F3,
                      ),
                      child: Center(
                        child: Row(
                          children: [
                            Text_Widget(
                              text: category,
                              fontSize: width/130,
                              color: filterProvider.currentCustomerTab == category
                                  ? whiteFFFF
                                  : black0000,
                            ),
                            Container(
                              margin: EdgeInsets.only(left: 10),
                              decoration: BoxDecoration(
                                  color:filterProvider.currentCustomerTab == category
                                      ? whiteop2FF
                                      : whiteF5F5,
                                  borderRadius: BorderRadius.circular(15)),
                              padding: EdgeInsets.symmetric(
                                  vertical: 3, horizontal: 8),
                              child: Center(
                                child:
                                Text_Widget(
                                  text: '10',
                                  fontSize: width/130,
                                  color: filterProvider.currentCustomerTab == category
                                      ? whiteFFFF
                                      : black0000,
                                ),
                              ),
                            )

                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        SizedBox(width: 30,),
        Expanded(child:  SizedBox(
          child: SearchBar_Widget(
            length: width / 4,
            borderRadius: width / 160,
            borderColor: whiteFFFF,
            label: 'Search Customer',
            textColor: grey9B9B,
            iconSize: width / 80,
            iconColor: grey5454,
            fontSize: width / 137,),
        ))
        
      ],
    );
  }
}

class CustomButton extends StatelessWidget {
  final String text;
  final FontWeight? fontweight;
  final String text1;
  final double radius;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback onPressed;
  double? width2;
  double? height;
  double? fontSize;

  CustomButton({
    Key? key,
    required this.text,
    required this.text1,
    required this.radius,
    required this.backgroundColor,
    required this.textColor,
    required this.onPressed,
    this.width2,
    this.height,
    this.fontSize,
    this.fontweight,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15),
        height: height ?? 30,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: backgroundColor,
        ),
        child: Consumer<MainProvider>(builder: (context1, val, child) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              val.currentCustomerTab == text
                  ? Row(
                children: [
                  Image(
                    image: AssetImage('assets/icons/documentSign.png'),
                    width: width / 180,
                    color: whiteFFFF,
                  ),
                  SizedBox(width: width / 192),
                  Text_Widget(
                    text: text,
                    fontSize: fontSize ?? font13,
                    fontweight: fontweight,
                    color: textColor,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(3),
                    child: CircleAvatar(
                      backgroundColor: white24,
                      radius: radius,
                      child: Text_Widget(
                        text: text1,
                        fontSize: fontSize ?? font13,
                        color: textColor,
                      ),
                    ),
                  ),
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

