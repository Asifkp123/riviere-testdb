import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveHomeScreenProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/salesHomeScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/enquiryButtonTab_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/phoneOrder2_Screen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/calendarWidgets/calendarBox_Widget.dart';
import '../../controller/salesExecutiveProvider.dart';
import 'enquiryHomeScreen.dart';
import 'followUpHomeScreen.dart';

class HomeScreenForSalesExecutive extends StatelessWidget {
  String userId,userName,userPhone,region,regionId;
  HomeScreenForSalesExecutive({super.key,required this.userId,required this.userName,required this.userPhone,required this.region,required this.regionId});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    int phoneOrderCount = 10;
    bool showPhoneOrderCount = phoneOrderCount == 0 ? false : true;
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 50,
              width: width / 1.03,
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              margin: const EdgeInsets.symmetric(vertical: 13, horizontal: 13),
              decoration: BoxDecoration(
                border: Border.all(color: whiteE6E6, width: 0.5),
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Consumer2<MainProvider,SalesExecutiveProvider>(
                  builder: (context56, value,saleExecutiveProvider, child) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    value.currentTabHome == 'Enquiries'
                        ? FittedBox(
                            child: CustomButton(
                              height: 35,
                              text: 'Enquiries',
                              text1: '11',
                              fontSize: 12,
                              radius: 13,
                              backgroundColor:
                                  value.currentTabHome == 'Enquiries'
                                      ? blue3F9D
                                      : greyF3F3,
                              textColor: value.currentTabHome == 'Enquiries'
                                  ? whiteFFFF
                                  : black0000,
                              onPressed: () {
                                value.updateTabHome('Enquiries');
                                saleExecutiveProvider.fetchEnquiry(userId,"SAVED");

                              },
                            ),
                          )
                        : Expanded(
                            child: CustomButton(
                              height: 35,
                              fontSize: 12,
                              text: 'Enquiries',
                              text1: '11',
                              radius: 13,
                              backgroundColor:
                                  value.currentTabHome == 'Enquiries'
                                      ? blue3F9D
                                      : greyF3F3,
                              textColor: value.currentTabHome == 'Enquiries'
                                  ? whiteFFFF
                                  : black0000,
                              onPressed: () {
                                value.updateTabHome('Enquiries');
                                saleExecutiveProvider.fetchEnquiry(userId,"SAVED");

                              },
                            ),
                          ),
                    sizedBoxWT10,
                    value.currentTabHome == 'Sales'
                        ? FittedBox(
                            child: CustomButton(
                              text: 'Sales',
                              fontSize: 12,
                              height: 35,
                              text1: '12',
                              radius: 13,
                              backgroundColor: value.currentTabHome == 'Sales'
                                  ? blue3F9D
                                  : greyF3F3,
                              textColor: value.currentTabHome == 'Sales'
                                  ? whiteFFFF
                                  : black0000,
                              onPressed: () {
                                value.updateTabHome('Sales');
                                saleExecutiveProvider.fetchEnquiry(userId,"SALE");

                              },
                            ),
                          )
                        : Expanded(
                            child: CustomButton(
                              text: 'Sales',
                              fontSize: 12,
                              height: 35,
                              text1: '12',
                              radius: 13,
                              backgroundColor: value.currentTabHome == 'Sales'
                                  ? blue3F9D
                                  : greyF3F3,
                              textColor: value.currentTabHome == 'Sales'
                                  ? whiteFFFF
                                  : black0000,
                              onPressed: () {
                                value.updateTabHome('Sales');
                                saleExecutiveProvider.fetchEnquiry(userId,"SALE");

                              },
                            ),
                          ),
                    sizedBoxWT10,
                    value.currentTabHome == 'Follow-Up'
                        ? FittedBox(
                            child: CustomButton(
                              text: 'Follow-Up',
                              text1: '13',
                              fontSize: 12,
                              radius: 13,
                              height: 35,
                              backgroundColor:
                                  value.currentTabHome == 'Follow-Up'
                                      ? blue3F9D
                                      : greyF3F3,
                              textColor: value.currentTabHome == 'Follow-Up'
                                  ? whiteFFFF
                                  : black0000,
                              onPressed: () {
                                value.updateTabHome('Follow-Up');
                                saleExecutiveProvider.fetchEnquiry(userId,"FOLLOWUP");

                              },
                            ),
                          )
                        : Expanded(
                            child: CustomButton(
                              text: 'Follow-Up',
                              text1: '13',
                              radius: 13,
                              fontSize: 12,
                              height: 35,
                              backgroundColor:
                                  value.currentTabHome == 'Follow-Up'
                                      ? blue3F9D
                                      : greyF3F3,
                              textColor: value.currentTabHome == 'Follow-Up'
                                  ? whiteFFFF
                                  : black0000,
                              onPressed: () {
                                value.updateTabHome('Follow-Up');
                                saleExecutiveProvider.fetchEnquiry(userId,"FOLLOWUP");
                              },
                            ),
                          ),


                  ],
                );
              }),
            ),
            Consumer<SalesExecutiveHomeScreenProvider>(
              builder: (context, mainProvider, child) {
                return Padding(
                  padding: const EdgeInsets.only(right: 13, left: 13),
                  child: SizedBox(
                    height: 50,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          flex: 2,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            width: mainProvider.isTextFieldNotEmpty
                                ? width * 0.75
                                : width * 0.56,
                            child: SearchBar_Widget(
                              controller: mainProvider.textController,
                              fontSize: 11,
                              label: "Search Building Name & Customer Name",
                              length: width / 1.3,
                              onChanged: (text) {
                                mainProvider.updateTextField(text);
                              },
                              suffixIcon: mainProvider.isTextFieldNotEmpty
                                  ? IconButton(
                                      icon: const Icon(Icons.close),
                                      onPressed: () {
                                        mainProvider.clearTextField();
                                      },
                                    )
                                  : null,
                            ),
                          ),
                        ),
                        sizedBoxWT5,
                        Expanded(
                          flex: 1,
                          child: AnimatedContainer(
                              duration: Duration(milliseconds: 300),
                              // width: mainProvider.isTextFieldNotEmpty ? 40 : 120,
                              child: const CalenderBoxWithDate_Widget(
                                  iconColor: blue3F9D)
                              // Hide when text field is empty
                              ),
                        ),

                      ],
                    ),
                  ),
                );
              },
            ),
            sizedBoxHT10,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      sizedBoxWT3,
                      SizedBox(
                        child: Row(
                          children: [
                            const Icon(
                              Icons.corporate_fare_outlined,
                              size: 12,
                              color: black0000,
                            ),
                            sizedBoxWT3,
                            Text_Widget(
                              text: 'Building',
                              fontSize: font12,
                              color: grey8181,
                            ),
                          ],
                        ),
                      ),
                      sizedBoxWT3,
                      SizedBox(
                        child: Row(
                          children: [
                            const Image(
                              image: AssetImage('assets/icons/stackIcon.png'),
                              width: 12,
                              color: black0000,
                            ),
                            sizedBoxWT3,
                            Text_Widget(
                              text: 'floor',
                              fontSize: font12,
                              color: grey8181,
                            ),
                          ],
                        ),
                      ),
                      // SizedBox(
                      //   child: Row(
                      //     children: [
                      //       const Icon(
                      //         Icons.circle,
                      //         size: 12,
                      //         color: greenCF08,
                      //       ),
                      //       sizedBoxWT3,
                      //       Text_Widget(
                      //         text: 'New',
                      //         fontSize: font12,
                      //         color: grey8181,
                      //       ),
                      //     ],
                      //   ),
                      // ),
                      sizedBoxWT3,
                      SizedBox(
                          child: Row(
                        children: [
                          const Icon(
                            Icons.remove_circle,
                            size: 12,
                            color: red30000,
                          ),
                          sizedBoxWT3,
                          Text_Widget(
                            text: 'DND',
                            fontSize: font12,
                            color: grey8181,
                          ),
                        ],
                      )),
                    ],
                  ),
                  Row(
                    children: [
                      Stack(
                        children: [
                          Container(
                            padding: EdgeInsets.only(
                              top: 5,
                            ),
                            child: IconTextButton_Widget(
                                image: 'assets/icons/order.png',
                                label: 'Phone Orders',
                                height: height / 24.7,
                                width: width / 3.5,
                                backgroundColor: blue8ED0,
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              PhoneOrder2Screen()));
                                }),
                          ),
                          showPhoneOrderCount == true
                              ? Positioned(
                                  right: 0,
                                  top: 0,
                                  child: CircleAvatar(
                                    backgroundColor:
                                        const Color.fromARGB(255, 250, 78, 78),
                                    radius: 8.5,
                                    child: Text(
                                      phoneOrderCount.toString(),
                                      style: const TextStyle(
                                          color: whiteFFFF, fontSize: 10),
                                    ),
                                  ),
                                )
                              : SizedBox()
                        ],
                      ),
                    ],
                  )
                ],
              ),
            ),
            Consumer<MainProvider>(builder: (context56, value, child) {
              return  value.currentTabHome == 'Follow-Up'?
              const FollowUpHomeScreen_salesExecutive():
                EnquiryHomeScreen_salesExecutive();
                // value.currentTabHome == 'Enquiries'
                //   ? EnquiryHomeScreen_salesExecutive()
                //   : value.currentTabHome == 'Sales'
                //       ? SalesHomeScreen_salesExecutive()
                //       : FollowUpHomeScreen_salesExecutive();
            }),
            sizedBoxHT10
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.miniEndFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 10.0, right: 10),
        child: Consumer<SalesExecutiveProvider>(
          builder: (context2,provider,child) {
            return FloatingActionButton(
              shape: CircleBorder(),
              backgroundColor: blue3F9D,
              onPressed: () {
                provider.fetchLocation();
                provider.fetchBuildings();
                provider.fetchSuppliers();
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => EnquiryButtonTabScreen(userId: userId, userName: userName, userPhone: userPhone, region: region, regionId: regionId,)),
                );
              },
              child: Icon(
                Icons.add,
                color: whiteFFFF,
              ),
            );
          }
        ),
      ),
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
  double? width;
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
              val.currentTabHome == text
                  ? Row(
                      children: [
                        Text_Widget(
                          text: text,
                          fontSize: fontSize ?? font13,
                          fontweight: fontweight,
                          color: textColor,
                        ),
                        Padding(
                          padding:
                              const EdgeInsets.only(left: 3, bottom: 4, top: 4),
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
