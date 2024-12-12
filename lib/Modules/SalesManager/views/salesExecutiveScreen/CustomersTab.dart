import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/filter_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CustomersTab extends StatelessWidget {
  const CustomersTab({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Column(
      children: [
        Row(
          children: [
            SearchBar_Widget(
              length: width / 1.3,
              label: "Search Customer",
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 10, left: 10),
              child: Filter_Widget(onPressed: () {}),
            )
          ],
        ),
        ListView.builder(
            shrinkWrap: true,
            itemCount: 4,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.symmetric(vertical: 8),
                width: width / 1,
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.business),
                        sizedBoxWT5,
                        Text_Widget(
                          text: "Shadhiya STC Building",
                          fontSize: font14,
                          fontweight: wt500,
                          color: black1111,
                        )
                      ],
                    ),
                    sizedBoxHT5,
                    Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      width: width / 0.4,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(27),
                        color: whiteF7F7,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                "assets/icons/person2_Icon.png",
                                scale: 2.8,
                              ),
                              sizedBoxWT10,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Customer Name",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: black1111,
                                  ),
                                  sizedBoxHT3,
                                  Text_Widget(
                                    text: "055 7483347",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: black1111,
                                  ),
                                  sizedBoxHT3,
                                  Text_Widget(
                                    text: "J14602",
                                    fontSize: font10,
                                    fontweight: wt400,
                                    color: black1111,
                                  ),
                                ],
                              )
                            ],
                          ),
                          Row(
                            children: [
                              Image.asset(
                                "assets/mapButton.png",
                                scale: 3,
                              ),
                              sizedBoxWT8,
                              Image.asset(
                                "assets/whatsAppButton.png",
                                scale: 3,
                              ),
                              sizedBoxWT8,
                              Image.asset(
                                "assets/icons/phonelogo.png",
                                scale: 3,
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                    sizedBoxHT10,
                    Row(
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              "assets/icons/routeIcon.png",
                              scale: 3,
                            ),
                            sizedBoxWT5,
                            Text_Widget(
                              text: "109",
                              fontSize: font16,
                              fontweight: wt600,
                              color: black1111,
                            )
                          ],
                        ),
                        sizedBoxWT10,
                        Container(
                          color: grey9B9B,
                          height: height / 78,
                          width: width / 258,
                        ),
                        sizedBoxWT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/buildings.png",
                              scale: 6,
                              color: black1111,
                            ),
                            sizedBoxWT5,
                            Text_Widget(
                              text: "01",
                              fontSize: font16,
                              fontweight: wt600,
                              color: black1111,
                            )
                          ],
                        ),
                        sizedBoxWT10,
                        Container(
                          color: grey9B9B,
                          height: height / 78,
                          width: width / 258,
                        ),
                        sizedBoxWT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/icons/Frame 15909.png",
                              scale: 4,
                            ),
                            sizedBoxWT5,
                            Text_Widget(
                              text: "5",
                              fontSize: font16,
                              fontweight: wt600,
                              color: black1111,
                            )
                          ],
                        ),
                        sizedBoxWT10,
                        Container(
                          color: grey9B9B,
                          height: height / 78,
                          width: width / 258,
                        ),
                        sizedBoxWT10,
                        Row(
                          children: [
                            Icon(
                              Icons.bed_outlined,
                              size: 18,
                            ),
                            sizedBoxWT5,
                            Text_Widget(
                              text: "306",
                              fontSize: font16,
                              fontweight: wt600,
                              color: black1111,
                            )
                          ],
                        ),
                        sizedBoxWT10,
                        Container(
                          color: grey9B9B,
                          height: height / 78,
                          width: width / 258,
                        ),
                        sizedBoxWT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/icons/water_bottle.png",
                              color: blue8ED0,
                              scale: 2.5,
                            ),
                            sizedBoxWT5,
                            Text_Widget(
                              text: "20",
                              fontSize: font16,
                              fontweight: wt600,
                              color: blue8ED0,
                            )
                          ],
                        ),
                        sizedBoxWT10,
                        Image.asset(
                          "assets/greenred.png",
                          scale: 4,
                        ),
                        sizedBoxWT20,
                        Icon(
                          Icons.arrow_forward_ios,
                          color: blue3F9D,
                          size: 13,
                        )
                      ],
                    ),
                  ],
                ),
              );
            })
      ],
    );
  }
}
