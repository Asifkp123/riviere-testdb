import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/my_functions.dart';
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
                  builder: (context56, value,saleExProvider, child) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    value.currentTabHome == 'Enquiries'
                        ? FittedBox(
                            child: CustomButton(
                              height: 35,
                              text: 'Enquiries',
                              text1: saleExProvider.filterEnquiriesList.length.toString(),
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
                                saleExProvider.clearCalenderController();
                                value.updateTabHome('Enquiries');
                                DateTime day = DateTime.now();
                                DateTime firstDate = DateTime(day.year, day.month, day.day);
                                DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                saleExProvider.fetchEnquiries(userId,"SAVED",regionId,saleExProvider.selectedRoute,firstDate,endDate);

                              },
                            ),
                          )
                        : Expanded(
                            child: CustomButton(
                              height: 35,
                              fontSize: 12,
                              text: 'Enquiries',
                              text1:saleExProvider.filterEnquiriesList.length.toString(),
                              radius: 13,
                              backgroundColor:
                                  value.currentTabHome == 'Enquiries'
                                      ? blue3F9D
                                      : greyF3F3,
                              textColor: value.currentTabHome == 'Enquiries'
                                  ? whiteFFFF
                                  : black0000,
                              onPressed: () {
                                saleExProvider.clearCalenderController();
                                value.updateTabHome('Enquiries');
                                DateTime day = DateTime.now();
                                DateTime firstDate = DateTime(day.year, day.month, day.day);
                                DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                saleExProvider.fetchEnquiries(userId,"SAVED",regionId,saleExProvider.selectedRoute,firstDate,endDate);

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
                              text1: saleExProvider.filterEnquiriesList.length.toString(),
                              radius: 13,
                              backgroundColor: value.currentTabHome == 'Sales'
                                  ? blue3F9D
                                  : greyF3F3,
                              textColor: value.currentTabHome == 'Sales'
                                  ? whiteFFFF
                                  : black0000,
                              onPressed: () {
                                saleExProvider.clearCalenderController();
                                value.updateTabHome('Enquiries');
                                DateTime day = DateTime.now();
                                DateTime firstDate = DateTime(day.year, day.month, day.day);
                                DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                saleExProvider.fetchEnquiries(userId,"SALE",regionId,saleExProvider.selectedRoute,firstDate,endDate);

                              },
                            ),
                          )
                        : Expanded(
                            child: CustomButton(
                              text: 'Sales',
                              fontSize: 12,
                              height: 35,
                              text1: saleExProvider.filterEnquiriesList.length.toString(),
                              radius: 13,
                              backgroundColor: value.currentTabHome == 'Sales'
                                  ? blue3F9D
                                  : greyF3F3,
                              textColor: value.currentTabHome == 'Sales'
                                  ? whiteFFFF
                                  : black0000,
                              onPressed: () {
                                saleExProvider.clearCalenderController();
                                value.updateTabHome('Enquiries');
                                DateTime day = DateTime.now();
                                DateTime firstDate = DateTime(day.year, day.month, day.day);
                                DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                saleExProvider.fetchEnquiries(userId,"SALE",regionId,saleExProvider.selectedRoute,firstDate,endDate);

                              },
                            ),
                          ),
                    sizedBoxWT10,
                    value.currentTabHome == 'Follow-Up'
                        ? FittedBox(
                            child: CustomButton(
                              text: 'Follow-Up',
                              text1:(saleExProvider.filterEnquiriesList.length+saleExProvider.followedUpEnquiriesList.length).toString(),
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
                                saleExProvider.clearCalenderController();
                                value.updateTabHome('Follow-Up');
                                DateTime now = DateTime.now();
                                final todayStart = DateTime(now.year, now.month, now.day); // Today at 12:00 AM
                                final tomorrowEnd = DateTime(now.year, now.month, now.day + 1, 23, 59, 59);
                                saleExProvider.fetchEnquiries(userId,"FOLLOW_UP",regionId,saleExProvider.selectedRoute,todayStart,tomorrowEnd);

                              },
                            ),
                          )
                        : Expanded(
                            child: CustomButton(
                              text: 'Follow-Up',
                              text1: saleExProvider.filterEnquiriesList.length.toString(),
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

                                saleExProvider.clearCalenderController();
                                value.updateTabHome('Follow-Up');
                                DateTime now = DateTime.now();
                                final todayStart = DateTime(now.year, now.month, now.day); // Today at 12:00 AM
                                final tomorrowEnd = DateTime(now.year, now.month, now.day + 1, 23, 59, 59);
                                saleExProvider.fetchEnquiries(userId,"FOLLOW_UP",regionId,saleExProvider.selectedRoute,todayStart,tomorrowEnd);
                              },
                            ),
                          ),


                  ],
                );
              }),
            ),
            Consumer<SalesExecutiveProvider>(
              builder: (context58,salesExProvider,child) {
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
                            width: salesExProvider.homeSearchController.text.isNotEmpty
                                ? width * 0.75
                                : width * 0.56,
                            child: SearchBar_Widget(
                              controller: salesExProvider.homeSearchController,
                              fontSize: 11,
                              label: "Search Building Name & Customer Name",
                              length: width / 1.3,
                              onSubmitted: (text){
                                salesExProvider.searchEnquiriesList(text);
                              },
                              onChanged: (text) {
                                salesExProvider.searchEnquiriesList(text);
                              },
                              suffixIcon: salesExProvider.homeSearchController.text.isNotEmpty
                                  ? IconButton(
                                      icon: const Icon(Icons.close),
                                      onPressed: () {
                                        salesExProvider.clearTextField();
                                      },
                                    )
                                  : null,
                            ),
                          ),
                        ),
                        sizedBoxWT5,
                        Expanded(
                          flex: 1,
                          child: Consumer2<SalesExecutiveProvider,MainProvider>(
                            builder: (context22,provider,mainPro,child) {
                              return AnimatedContainer(
                                  duration: const Duration(milliseconds: 300),
                                  child:  CalenderBoxWithDate_Widget(
                                      iconColor: blue3F9D, userId: userId,regionId:regionId, route:provider.selectedRoute ,enquiryStatus: provider.enquiryStatusName(mainPro.currentTabHome),)
                                  // Hide when text field is empty
                                  );
                            }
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
                  // Row(
                  //   children: [
                  //     Stack(
                  //       children: [
                  //         Container(
                  //           padding: const EdgeInsets.only(
                  //             top: 5,
                  //           ),
                  //           child: IconTextButton_Widget(
                  //               image: 'assets/icons/order.png',
                  //               label: 'Phone Orders',
                  //               height: height / 24.7,
                  //               width: width / 3.5,
                  //               backgroundColor: blue8ED0,
                  //               onPressed: () {
                  //                 Navigator.push(
                  //                     context,
                  //                     MaterialPageRoute(
                  //                         builder: (context) =>
                  //                             PhoneOrder2Screen()));
                  //               }),
                  //         ),
                  //         showPhoneOrderCount == true
                  //             ? Positioned(
                  //                 right: 0,
                  //                 top: 0,
                  //                 child: CircleAvatar(
                  //                   backgroundColor:
                  //                       const Color.fromARGB(255, 250, 78, 78),
                  //                   radius: 8.5,
                  //                   child: Text(
                  //                     phoneOrderCount.toString(),
                  //                     style: const TextStyle(
                  //                         color: whiteFFFF, fontSize: 10),
                  //                   ),
                  //                 ),
                  //               )
                  //             : SizedBox()
                  //       ],
                  //     ),
                  //   ],
                  // )
                ],
              ),
            ),
            Consumer<MainProvider>(builder: (context56, value, child) {
              return  value.currentTabHome == 'Follow-Up'?
               FollowUpHomeScreen_salesExecutive(userId: userId, userName: userName, userPhone: userPhone, region: region, regionId: regionId,):
                     EnquiryHomeScreen_salesExecutive(userId: userId, userName: userName, userPhone: userPhone, region: region, regionId: regionId,);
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
              shape: const CircleBorder(),
              backgroundColor: blue3F9D,
              onPressed: () {
                provider.clearCalenderController();
                provider.selectRoute(0);
                provider.clearAddEnquiryControllers();
                provider.fetchCouponRegionWise(region);
                // provider.fetchPetBottlesAndAccessories(region);
                provider.fetchPetBottlesAndAccessories(region);
                provider.fetchLocation(provider.selectedRoute,region);
                print('clicked');
               callNext(EnquiryButtonTabScreen(userId: userId, userName: userName, userPhone: userPhone, region: region,
                 regionId: regionId, fromWhere: 'NEW', enquiryId: ''), context);
              },
              child: const Icon(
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
