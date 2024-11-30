import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Sales%20Executive/customerDetails_Screen.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Providers/MainProvider.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/buttonWidgets/basicButton_Widget.dart';
import '../../Widgets/calendarWidgets/rightCalendarTextfield_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';

class ServiceAgreementsScreen extends StatelessWidget {
  const ServiceAgreementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Service Agreements',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: Column(
        children: [
          Container(
            height: height / 16.86,
            width: width / 1.0,
            margin: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Consumer<MainProvider>(builder: (context, value, child) {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    sizedBoxWT10,
                    BasicButton_Widget(
                        text: 'New',
                        text1: '',
                        radius: 13,
                        backgroundColor:
                            value.currentItem == 'New' ? blue3F9D : greyF3F3,
                        textColor:
                            value.currentItem == 'New' ? whiteFFFF : grey5454,
                        width: width / 5.1,
                        onPressed: () {
                          value.updateString('New');
                        }),
                    sizedBoxWT10,
                    BasicButton_Widget(
                        text: 'Existing',
                        text1: '',
                        radius: 13,
                        width: width / 4.2,
                        backgroundColor: value.currentItem == 'Existing'
                            ? blue3F9D
                            : greyF3F3,
                        textColor: value.currentItem == 'Existing'
                            ? whiteFFFF
                            : grey5454,
                        onPressed: () {
                          value.updateString('Existing');
                        }),
                    sizedBoxWT10,
                    BasicButton_Widget(
                        text: 'Return',
                        text1: '',
                        radius: 13,
                        width: width / 4.3,
                        backgroundColor:
                            value.currentItem == 'Return' ? blue3F9D : greyF3F3,
                        textColor: value.currentItem == 'Return'
                            ? whiteFFFF
                            : grey5454,
                        onPressed: () {
                          value.updateString('Return');
                        }),
                    sizedBoxWT10,
                    BasicButton_Widget(
                        text: 'Lost',
                        text1: '',
                        radius: 13,
                        width: width / 5.1,
                        backgroundColor:
                            value.currentItem == 'Lost' ? blue3F9D : greyF3F3,
                        textColor:
                            value.currentItem == 'Lost' ? whiteFFFF : grey5454,
                        onPressed: () {
                          value.updateString('Lost');
                        }),
                    sizedBoxWT10,
                    BasicButton_Widget(
                        text: 'Cancel',
                        text1: '',
                        radius: 13,
                        width: width / 4.3,
                        backgroundColor:
                            value.currentItem == 'Cancel' ? blue3F9D : greyF3F3,
                        textColor: value.currentItem == 'Cancel'
                            ? whiteFFFF
                            : grey5454,
                        onPressed: () {
                          value.updateString('Cancel');
                        }),
                    sizedBoxWT10,
                  ],
                ),
              );
            }),
          ),
          Container(
              padding: const EdgeInsets.only(left: 12, top: 2),
              height: height / 18.7,
              width: width / 1.1,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: whiteFFFF,
              ),
              child: const CalendarTextfield_WidgetToDate(
                iconColor: black0000,
              )),
          Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              width: width / 1.1,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: whiteFFFF,
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: 'Five Gallon Bottle ',
                        fontSize: font16,
                        fontweight: wt500,
                        color: blue3F9D,
                      ),
                      Text_Widget(
                        text: '20 AED / Bottle ',
                        fontSize: font16,
                        fontweight: wt500,
                        color: blue3F9D,
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: 'Sales ',
                        fontSize: font16,
                        fontweight: wt600,
                      ),
                      SizedBox(
                        child: Row(
                          children: [
                            Text_Widget(
                              text: '2',
                              fontSize: font16,
                              fontweight: wt500,
                            ),
                            sizedBoxWT10,
                            Container(
                              height: 15,
                              width: 1,
                              color: black0000,
                            ),
                            sizedBoxWT10,
                            Text_Widget(
                              text: '40 AED ',
                              fontSize: font16,
                              fontweight: wt500,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    children: [
                      const Icon(
                        Icons.person_outline,
                        color: grey5454,
                      ),
                      sizedBoxWT3,
                      Text_Widget(text: 'Rahman Ali', fontSize: font14),
                    ],
                  ),
                  sizedBoxHT10,
                  Container(
                    padding: const EdgeInsets.only(left: 12, top: 2),
                    height: height / 18.7,
                    width: width / 1.1,
                    decoration: BoxDecoration(
                      border: Border.all(color: black0000),
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image(
                          image: AssetImage('assets/images/pdf_Img.png'),
                          color: redF0000,
                          width: 15,
                        ),
                        sizedBoxWT5,
                        Text_Widget(
                          text: 'Agreement PDF',
                          fontSize: font14,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                  ),
                ],
              )),
        ],
      ),
    );
  }
}
