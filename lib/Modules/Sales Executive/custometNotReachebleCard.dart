import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Widgets/buttonWidgets/containerButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/myColors.dart';
import '../../roomClipper.dart';

class CustomerNotReachablecard extends StatelessWidget {
  final VoidCallback? onPressed;
  const CustomerNotReachablecard({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      margin: const EdgeInsets.only(left: 16, right: 16, top: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                //  constraints: BoxConstraints(maxWidth: width/1.8,),
                decoration: BoxDecoration(
                  color: blueF3FF,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 3),
                      child: Icon(
                        CupertinoIcons.person,
                        color: blue3F9D,
                        size: 13,
                      ),
                    ),
                    Padding(
                      padding:
                          const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                      child: Text_Widget(
                        text: 'Residence Customer',
                        fontSize: font11,
                        color: blue3F9D,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                    color: Color(0xFFFFD8D8),
                    borderRadius: BorderRadius.circular(18)),
                child: Text_Widget(
                  text: 'Call Is Not Answered',
                  fontSize: font11,
                  color: black0000,
                ),
              )

              // SizedBox(
              //   height: 24,
              //   width: 43,
              //   child: ContainerButton_Widget(
              //     label: 'Edit',
              //     backgroundColor: blue3F9D,
              //     fontSize: font10,

              //     onPressed: onPressed ?? () {},
              //     // width: width/5.5,
              //   ),
              // )
              // height: height/100,)
            ],
          ),
          // sizedBoxHT8,
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     Container(
          //       padding:
          //           const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
          //       decoration: BoxDecoration(
          //         borderRadius: BorderRadius.circular(18),
          //         color: greyF3F3,
          //       ),
          //       child: Row(
          //         children: [
          //           Text_Widget(text: 'Enquiry: ', fontSize: font10),
          //           Text_Widget(text: "05-07-2024", fontSize: font10)
          //         ],
          //       ),
          //     ),
          //     Container(
          //       padding:
          //           const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
          //       decoration: BoxDecoration(
          //         borderRadius: BorderRadius.circular(18),
          //         color: greyF3F3,
          //       ),
          //       child: Row(
          //         children: [
          //           Text_Widget(text: 'Follow Up: ', fontSize: font10),
          //           Text_Widget(text: "05-07-2024", fontSize: font10)
          //         ],
          //       ),
          //     )
          //   ],
          // ),
          sizedBoxHT8,
          Row(
            children: [
              const Icon(
                Icons.corporate_fare_outlined,
                color: black0000,
                size: 24,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 8),
                child: Text_Widget(
                  text: 'Demo Building Name',
                  fontSize: font14,
                  fontweight: wt500,
                ),
              )
            ],
          ),
          sizedBoxHT15,
          CustomerCardWidget()
        ],
      ),
    );
  }
}
