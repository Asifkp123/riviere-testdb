import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/PhoneOrderScreen2_Driver.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/views/phoneOrderScreen/advancedCreatePhoneOrderScreen_Driver.dart';
import 'package:riviere/Modules/Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import 'package:riviere/Modules/SalesManager/views/SalesManScreen/Views/PhoneOrdersWithCreateOrderbtn.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class PhoneOrderWithSearch extends StatelessWidget {
  const PhoneOrderWithSearch({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: IconButton(
            onPressed: () {
              // Navigator.pushReplacement(
              //     context,
              //     MaterialPageRoute(
              //       builder: (context) => NavBarScreen_Driver(),
              //     ));
            },
            icon: const Icon(Icons.keyboard_arrow_left)),
        title: const Text_Widget(
          text: 'Phone Orders',
          fontSize: 15,
          fontweight: FontWeight.w600,
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                "assets/icons/SearchObject.png",
                scale: 4,
              ),
              const SizedBox(
                height: 51,
              ),
              Container(
                width: width / 1,
                height: height / 18,
                decoration: BoxDecoration(
                    color: whiteFFFF, borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.only(left: 15),
                  child: Row(
                    children: [
                      Icon(Icons.search),
                      sizedBoxWT8,
                      Text_Widget(
                        text: "Mobile Number or Customer ID",
                        fontSize: font14,
                        fontweight: wt400,
                        color: grey5454,
                      )
                    ],
                  ),
                ),
              ),
              sizedBoxHT10,
              Container(
                height: height / 12.55,
                width: width / 0.2,
                decoration: BoxDecoration(
                  color: greyF4F4,
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 18),
                  child: PrimaryButton_Widget(
                    text: 'Search',
                    onPressed: () {
                      callNext(PhoneOrdersWithCreateOrderbtn(), context);
                    },
                    // height: height/18.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
