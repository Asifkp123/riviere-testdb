import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/views_serviceAgreements/cancellServiceAgreement_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/views_serviceAgreements/extraServiceAgriment_for_admin.dart';
import 'package:riviere/Modules/Admin(web)/views/routes/views_serviceAgreements/returnServiceAgreement_for_admin.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import 'lostServiceAgreement_for_admin.dart';
import 'newServiceAgreements_for_admin.dart';

class ServiceAgreementScreenForAdmin extends StatelessWidget {
  const ServiceAgreementScreenForAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    final provider = Provider.of<DashboardScreenControllerForAdmin>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            provider.backToRoutScreen();
          },
          icon: Icon(CupertinoIcons.back),
          color: black0000,
          iconSize: width / 60,
        ),
        title: Text_Widget(
          text: 'Service Agreements',
          fontSize: width / 87,
          fontweight: wt500,
        ),
      ),
      body: Container(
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
                    ? NewServiceAgreementsForAdmin()
                    : provider.currentServiceTab == 'Extra'
                        ? ExtraserviceagrimentForAdmin()
                        : provider.currentServiceTab == 'Return'
                            ? ReturnServiceAgreementsForAdmin()
                            : provider.currentServiceTab == 'Lost'
                                ? LostServiceAgreementsForAdmin()
                                : CancelServiceAgreementsForAdmin()
              ],
            ),
          ),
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

    final filterProvider =
        Provider.of<DashboardScreenControllerForAdmin>(context);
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
              val.currentServiceTab == text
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
