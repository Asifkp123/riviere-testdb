import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class SettledScreen extends StatelessWidget {
  const SettledScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Container(
          height: height / 8.3,
          width: width / 1.1,
          margin: const EdgeInsets.only(top: 16, left: 16, right: 16),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: whiteFFFF,
              boxShadow: [
                BoxShadow(
                  color: grey.withOpacity(0.3),
                  spreadRadius: 0.6,
                  blurRadius: 2,
                  offset: const Offset(0, 1),
                ),
              ]),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text_Widget(
                text: '1,360 AED',
                fontSize: font32,
                fontweight: wt800,
                color: blue3F9D,
              ),
              Text_Widget(
                text: 'Credit payable',
                fontSize: font14,
                fontweight: wt500,
                color: blue3F9D,
              ),
            ],
          ),
        ),
        ListView.builder(
            itemCount: 6,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (BuildContext context, int index) {
              return Container(
                width: width / 1.1,
                margin: const EdgeInsets.only(top: 16, left: 16, right: 16),
                padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: whiteFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: grey.withOpacity(0.3),
                        spreadRadius: 0.6,
                        blurRadius: 2,
                        offset: const Offset(0, 1),
                      ),
                    ]),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        // mainAxisAlignment:MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            child: Row(
                              children: [
                                Image(
                                  image: AssetImage(
                                      'assets/icons/person2_Icon.png'),
                                  width: 13,
                                ),
                                sizedBoxWT8,
                                Text_Widget(
                                    text: 'Muhammed Irfan', fontSize: font12),
                              ],
                            ),
                          ),
                          sizedBoxHT10,
                          Row(
                            children: [
                              Icon(
                                Icons.phone_outlined,
                                size: 12,
                                color: black0000,
                              ),
                              sizedBoxWT8,
                              Text_Widget(
                                text: '055 748 3347',
                                fontSize: font12,
                              )
                            ],
                          ),
                          sizedBoxHT10,
                          Row(
                            children: [
                              Icon(
                                Icons.corporate_fare_outlined,
                                color: black0000,
                                size: 15,
                              ),
                              sizedBoxWT8,
                              Text_Widget(
                                  text: 'Shadiya Buliding - 101 A',
                                  fontSize: font12)
                            ],
                          ),
                          sizedBoxHT10,
                          SizedBox(
                            width: width / 3,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Image(
                                        image: AssetImage(
                                            'assets/icons/bottleOutlined.png'),
                                        width: 8,
                                      ),
                                      sizedBoxWT5,
                                      Text_Widget(text: '2', fontSize: font12)
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  child: Row(
                                    children: [
                                      Icon(
                                        CupertinoIcons.square_stack_3d_up,
                                        color: black0000,
                                        size: 15,
                                      ),
                                      sizedBoxWT3,
                                      Text_Widget(text: '2', fontSize: font12),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.bed_outlined,
                                        color: black0000,
                                        size: 18,
                                      ),
                                      sizedBoxWT3,
                                      Text_Widget(text: '306', fontSize: font12)
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text_Widget(
                                        text: 'Settled : ', fontSize: font12),
                                    Text_Widget(
                                      text: '15 AED',
                                      fontSize: font12,
                                      color: greenC500,
                                    )
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text_Widget(
                                        text: 'Credit : ', fontSize: font12),
                                    Text_Widget(text: '20 AED', fontSize: font12)
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text_Widget(
                                        text: 'Balance : ', fontSize: font12),
                                    Text_Widget(text: '0 AED', fontSize: font12)
                                  ],
                                ),
                              ],
                            ),
                          ),
                          sizedBoxHT25,
                          SizedBox(
                            // width: width / 4,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                    text: '12-08-2024',
                                    color: grey8585,
                                    fontSize: font12),
                                // sizedBoxWT10,
                                Text_Widget(
                                  text: '12:40 PM',
                                  fontSize: font12,
                                  color: grey8585,
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              );
            }),
      ],
    );
  }
}
