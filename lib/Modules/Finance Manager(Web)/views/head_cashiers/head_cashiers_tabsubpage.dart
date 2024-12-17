import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import 'head_cashiers_info.dart';

class HeadCashiersTabsubpage extends StatelessWidget {
  const HeadCashiersTabsubpage({super.key});

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        sizedBoxHT20,
        GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            childAspectRatio: 4,
            crossAxisSpacing: 14,
            crossAxisCount: 2,
            mainAxisSpacing: 14,
          ),
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 6,
          shrinkWrap: true,
          itemBuilder: (BuildContext context, int index) {
            return InkWell(
              onTap: () {
                callNext(HeadCashiersInfo(), context);
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 13.5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Image.asset(
                          "assets/images/ariffkhanimage.png",
                          scale: 2,
                        ),
                        sizedBoxWT8,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: "Ariff Muhammed Khan",
                              fontSize: 14,
                              fontweight: FontWeight.w500,
                              color: Colors.black,
                            ),
                            sizedBoxHT5,
                            Text_Widget(
                              text: "EMP ID : 1256",
                              fontSize: 14,
                              fontweight: FontWeight.w400,
                              color: grey5454,
                            ),
                            sizedBoxHT5,
                            Text_Widget(
                              text: "Attended",
                              fontSize: 14,
                              fontweight: FontWeight.w400,
                              color: grey5454,
                            ),
                            sizedBoxHT8,
                            Text_Widget(
                              text: "Today Closed Amount",
                              fontSize: 14,
                              fontweight: FontWeight.w400,
                              color: grey5454,
                            ),
                          ],
                        ),
                      ],
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircleAvatar(
                            backgroundColor: blue8ED0,
                            radius: 17,
                            child: Icon(Icons.more_vert, color: Colors.white),
                          ),
                          sizedBoxHT12,
                          Text_Widget(
                            text: "32 Salesman",
                            fontSize: 10,
                            fontweight: FontWeight.w500,
                            color: Colors.black,
                          ),
                          sizedBoxHT8,
                          Text_Widget(
                            text: "AED 12532",
                            fontSize: 15,
                            fontweight: FontWeight.w500,
                            color: blue3F9D,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );

  }
}
