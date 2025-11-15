import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import 'addBannerScreen.dart';

class BannersScreen extends StatelessWidget {
   BannersScreen({super.key});

  List<String> offerList = [
    'assets/adminImages/offercard1.png',
    'assets/adminImages/offercard2.png',
    'assets/adminImages/offercard3.png',
    'assets/adminImages/offercard4.png',
    'assets/adminImages/offercard5.png',
    'assets/adminImages/offercard6.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              decoration: BoxDecoration(
                color: whiteFFFF,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 4), // changes position of shadow
                  ),
                ],
              ),
              child: Row(
                children: [
                  Text_Widget(
                    text: "Banners",
                    fontSize: 22,
                    fontweight: wt500,
                  ),
                  Spacer(),
                  PrimaryButton_Widget(
                    text: 'Add Banner',
                    fontSize: 19,
                    fontweight: wt500,
                    onPressed: () {
                      callNext(AddBannerScreen(), context);
                    },
                    height: 50,
                  )
                ],
              ),
            ),
            sizedBoxHT15,

            GridView.builder(
              shrinkWrap: true,
              itemCount: offerList.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  mainAxisExtent: 150,
                  crossAxisCount: 3,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16),
              itemBuilder: (context, index) =>

              //  Image.asset(
              //       offerList[index],
              //       scale: 4,
              //     )

              Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    image: DecorationImage(
                        image: AssetImage(offerList[index]), fit: BoxFit.fill)),
              ),
            )
            // : _buildDataTable(allColumns, allRows, context)
          ],
        ),
      ),
    );
  }
}
