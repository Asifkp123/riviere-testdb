import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Salesman/controllers/serviceAgreementController.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';

class ServiceAgrementExtra extends StatelessWidget {
  ServiceAgrementExtra({super.key});
  List<String> Servicename = [
    "Deposit",
    "Facilities",
    "Facilities",
    "Deposit",
  ];
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 1, vertical: 8),
      child: SingleChildScrollView(
        child: Column(children: [
          Container(
            height: height / 14,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {},
              child: Row(
                // mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.calendar_month_outlined, color: Colors.black),
                  const SizedBox(width: 8.0),
                  Text(
                    '10/12/2024',
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                ],
              ),
            ),
          ),
          sizedBoxHT10,
          Consumer<ServiceAgreementController>(
              builder: (context, provider, child) {
            return ListView.builder(
                itemCount: Servicename.length,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      provider.toggleExtra(index); // Toggle the specific index
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      margin: EdgeInsets.only(bottom: 15),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(7),
                        boxShadow: [
                          BoxShadow(
                            color: grey.withOpacity(0.2),
                            spreadRadius: 1,
                            blurRadius: 2,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                  text: "Five Gallon Bottle",
                                  fontSize: font14,
                                  fontweight: wt500,
                                  color: blue3F9D),
                              Text_Widget(
                                  text: "6.5 AED / Bottle",
                                  fontSize: font14,
                                  fontweight: wt500,
                                  color: blue3F9D),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 6),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                    text: Servicename[index],
                                    fontSize: font14,
                                    fontweight: wt600,
                                    color: Colors.black),
                                Row(
                                  children: [
                                    Text_Widget(
                                        text: '2',
                                        fontSize: font14,
                                        fontweight: wt600,
                                        color: Colors.black),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    const Text(" | ",
                                        style: TextStyle(color: Colors.grey)),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    Text_Widget(
                                        text: '13 AED',
                                        fontSize: font14,
                                        fontweight: wt600,
                                        color: Colors.black),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          // Expanded content
                          if (provider.isExtraExpanded(index))
                            Column(
                              children: [
                                sizedBoxHT10,
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/user.png",
                                      scale: 4,
                                    ),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    Text_Widget(
                                      text: "Rahman Ali",
                                      fontSize: font12,
                                      color: Colors.black,
                                    )
                                  ],
                                ),
                                Divider(
                                  color: Colors.grey,
                                  endIndent: 3,
                                  indent: 3,
                                  thickness: 0.5,
                                ),
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/user 2.png",
                                      scale: 3,
                                    ),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    Text_Widget(
                                      text: "Muhammed Irfan",
                                      fontSize: font12,
                                      color: Colors.black,
                                    )
                                  ],
                                ),
                                sizedBoxHT5,
                                Row(
                                  children: [
                                    Icon(
                                      Icons.call_outlined,
                                      size: 18,
                                    ),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    Text_Widget(
                                      text: "7896755432",
                                      fontSize: font12,
                                      color: Colors.black,
                                    )
                                  ],
                                ),
                                sizedBoxHT5,
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/corporate_fare.png",
                                      scale: 3,
                                    ),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    Text_Widget(
                                      text: "Shadiya building - 101 A",
                                      fontSize: font12,
                                      color: Colors.black,
                                      fontweight: wt400,
                                    )
                                  ],
                                ),
                                sizedBoxHT5,
                                Row(
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/Frame 15893.png",
                                          scale: 4,
                                        ),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: "109",
                                          fontSize: font12,
                                          color: Colors.black,
                                          fontweight: wt400,
                                        )
                                      ],
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/iconservice.png",
                                          scale: 4,
                                        ),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: "5",
                                          fontSize: font12,
                                          color: Colors.black,
                                          fontweight: wt400,
                                        )
                                      ],
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/bed.png",
                                          scale: 4,
                                        ),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: "306",
                                          fontSize: font12,
                                          color: Colors.black,
                                          fontweight: wt400,
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                                sizedBoxHT16,
                                Container(
                                  height: height / 19,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                        color: Colors.black, width: 0.5),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        "assets/images/export.png",
                                        scale: 3,
                                      ),
                                      SizedBox(
                                        width: 7,
                                      ),
                                      Text_Widget(
                                        text: "Agrement PDF",
                                        fontSize: 13,
                                        fontweight: wt500,
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                          sizedBoxHT10,
                          // InkWell(
                          //   onTap: () {
                          //     value.toggle();
                          //   },
                          //   child: Container(
                          //       margin: EdgeInsets.only(top: 8),
                          //       padding: const EdgeInsets.all(4),
                          //       width: width / 1.2,
                          //       alignment: Alignment.center,
                          //       decoration: BoxDecoration(
                          //         borderRadius: BorderRadius.circular(16),
                          //         color: whitebar,
                          //       ),
                          //       child: Text_Widget(
                          //         text: value.isExpanded
                          //             ? 'Show Less'
                          //             : 'Show More',
                          //         fontSize: font9,
                          //         color: Colors.black,
                          //         fontweight: wt500,
                          //       )),
                          // ),
                        ],
                      ),
                    ),
                  );
                });
          }),
        ]),
      ),
    );
  }
}
