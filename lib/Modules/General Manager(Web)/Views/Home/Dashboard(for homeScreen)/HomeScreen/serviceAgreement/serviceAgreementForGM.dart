import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/Dashboard(for%20homeScreen)/Views/serviceAgreement/cancelServiceAgreementGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/Dashboard(for%20homeScreen)/Views/serviceAgreement/extraServiceAgreementGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/Dashboard(for%20homeScreen)/Views/serviceAgreement/newServiceAgreementGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Home/Dashboard(for%20homeScreen)/Views/serviceAgreement/returnServiceAgreementGM.dart';

import '../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../Constants/myColors.dart';
import '../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Views/serviceAgreement/lostServiceAgreementGM.dart';

class ServiceAgreementForGM extends StatelessWidget {
  const ServiceAgreementForGM({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForGM>(context);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: whiteFFFF,
      // appBar: AppBar(
      //   backgroundColor: whiteFFFF,
      //   elevation: 0,
      //   leading: IconButton(
      //     onPressed: () {
      //       provider.backToRoutScreen();
      //     },
      //     icon: Icon(CupertinoIcons.back),
      //     color: black0000,
      //     iconSize: width / 60,
      //   ),
      //   title: Text_Widget(
      //     text: 'Service Agreements',
      //     fontSize: width / 87,
      //     fontweight: wt500,
      //   ),
      // ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            sizedBoxHT16,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 13),
              child: Container(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 17),
                  child: Container(
                    height: 60,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: CupertinoColors.inactiveGray
                                .withOpacity(0.34))),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: () {
                            provider.backToPreviousScreen();
                          },
                          child: Container(
                            height: 30,
                            width: 30,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                    color: CupertinoColors.inactiveGray
                                        .withOpacity(0.34)),
                                shape: BoxShape.circle),
                            child: Icon(
                              Icons.arrow_back_ios_new,
                              color: grey4F4F,
                              size: 16,
                            ),
                          ),
                        ),
                        sizedBoxWT15,
                        Text_Widget(
                          text: "Service Agreements",
                          fontSize: 18,
                          fontweight: FontWeight.w500,
                          color: black1111,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(width / 106.66),
                  border: Border.all(color: whiteEBEB)),
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      SizedBox(
                        height: height / 29,
                      ),
                      FilterButtons(),
                      provider.currentServiceTab == 'New'
                          ? NewServiceAgreementGM()
                          : provider.currentServiceTab == 'Extra'
                              ? ExtraServiceAgreementGM()
                              : provider.currentServiceTab == 'Return'
                                  ? ReturnServiceAgreementGM()
                                  : provider.currentServiceTab == 'Lost'
                                      ? LostServiceAgreementGM()
                                      : CancelServiceAgreementGM()
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FilterButtons extends StatelessWidget {
  FilterButtons({
    Key? key,
  }) : super(key: key);

  final List<String> categories = ['New', 'Extra', 'Return', 'Lost', 'Cancel'];

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    final filterProvider = Provider.of<DashboardScreenControllerForGM>(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: categories.map((category) {
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: GestureDetector(
            onTap: () {
              filterProvider.updateServiceTab(category);
            },
            child: Container(
              padding: EdgeInsets.symmetric(
                  horizontal: width / 20, vertical: height / 94),
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: whiteEBEB,
                    spreadRadius: 0.5,
                    blurRadius: 1,
                    offset: Offset(1, 1),
                  )
                ],
                borderRadius: BorderRadius.circular(width / 20),
                color: filterProvider.currentServiceTab == category
                    ? blue8ED0
                    : Colors.white,
              ),
              child: Center(
                child: Row(
                  children: [
                    Image(
                      image: AssetImage('assets/icons/documentSign.png'),
                      width: width / 180,
                      color: filterProvider.currentServiceTab == category
                          ? Colors.white
                          : Colors.black,
                    ),
                    SizedBox(width: width / 192),
                    Text_Widget(
                      text: category,
                      fontSize: width / 130,
                      color: filterProvider.currentServiceTab == category
                          ? Colors.white
                          : Colors.black,
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 10),
                      decoration: BoxDecoration(
                          color: filterProvider.currentServiceTab == category
                              ? whiteop2FF
                              : whiteF5F5,
                          borderRadius: BorderRadius.circular(15)),
                      padding: EdgeInsets.symmetric(vertical: 3, horizontal: 8),
                      child: Center(
                        child: Text_Widget(
                          text: '10',
                          fontSize: width / 130,
                          color: filterProvider.currentServiceTab == category
                              ? Colors.white
                              : Colors.black,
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
    );
  }
}
