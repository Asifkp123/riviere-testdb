import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/home_Screen.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/SalesmanOrdersCard.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanCustomersList.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AdvancedCreatePhoneOrderScreen extends StatelessWidget {
  AdvancedCreatePhoneOrderScreen({super.key});
  final List<String> customerType = [
    'Normal Customer',
    'Normal Customer',
    'Normal Customer',
    'Normal Customer',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
            title: "Create Phone Order",
            onBackPressed: () {
              Navigator.pop(context);
            },
            height: 66),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                height: 40,
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(8)),
                child: Row(
                  children: [
                    Text_Widget(
                      fontSize: 14,
                      text: "Select building Name",
                      color: grey5454,
                      fontweight: FontWeight.w400,
                    ),
                    Spacer(),
                    Icon(Icons.keyboard_arrow_down)
                  ],
                ),
              ),
              SizedBox(
                height: 16,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                height: 40,
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(8)),
                child: Row(
                  children: [
                    Text_Widget(
                      fontSize: 14,
                      text: "Select building Name",
                      color: grey5454,
                      fontweight: FontWeight.w400,
                    ),
                    Spacer(),
                    Icon(Icons.keyboard_arrow_down)
                  ],
                ),
              ),
              SizedBox(
                height: 16,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                height: 40,
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(8)),
                child: Row(
                  children: [
                    Text_Widget(
                      fontSize: 14,
                      text: "Select building Name",
                      color: grey5454,
                      fontweight: FontWeight.w400,
                    ),
                    Spacer(),
                    Icon(Icons.keyboard_arrow_down)
                  ],
                ),
              ),
              SizedBox(
                height: 26,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10),
                height: 40,
                decoration: BoxDecoration(
                    color: blue3F9D, borderRadius: BorderRadius.circular(8)),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.search,
                        color: whiteFFFF,
                      ),
                      SizedBox(
                        width: 8,
                      ),
                      Text_Widget(
                        fontSize: 16,
                        text: "Serach",
                        color: whiteFFFF,
                        fontweight: FontWeight.w500,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 24,
              ),
              ListView.separated(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) => Salesmanorderscard(
                      showRedGreenIcon: true,
                      customerType: customerType[index]),
                  separatorBuilder: (context, index) => SizedBox(
                        height: 16,
                      ),
                  itemCount: customerType.length),
            ],
          ),
        ));
  }
}
