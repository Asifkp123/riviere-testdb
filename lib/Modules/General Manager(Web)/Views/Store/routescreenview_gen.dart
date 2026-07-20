import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/containerWidgets/bottleStatus_Widgets.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class RoutescreenviewGen extends StatelessWidget {
  RoutescreenviewGen({super.key});

  List<String> petbottlesImg = [
    'assets/petBottles/220ml.png',
    'assets/petBottles/220ml.png',
    'assets/petBottles/220ml.png',
    'assets/petBottles/220ml.png',
  ];

  List<double> petbottlesScale = [4.8, 4.6, 4.4, 4];
  List<String> petbottlesName = [
    '220 ml x 1 Carton',
    '330 ml x 24 Pcs',
    '500 ml x 24 Pcs',
    '1.5 Ltr x 12 Pcs',
  ];

  List<String> accessoriesName = [
    'Hot&Cool Dispenser',
    'Mini Water Dispenser',
    'Manual Pump',
    'Tissue 1x5 150 Doubly ply',
    'Bottle Rak',
  ];
  List<String> accessoriesImg = [
    'assets/hot&Cool Dispenser.png',
    'assets/dispenser_Img.png',
    'assets/manual pump.png',
    'assets/Tissue.png',
    'assets/bottleRak.png'
  ];

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
        backgroundColor: whiteFFFF,
        body: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: whiteEBEB)),
                child: Row(
                  children: [
                    Consumer<DashboardScreenProviderForGM>(
                      builder: (_, provider, __) {
                        return InkWell(
                          onTap: () {
                            provider.backToPreviousScreen();
                          },
                          child: Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                border: Border.all(color: greyF4F5),
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: whiteEBEB.withOpacity(0.2),
                                    spreadRadius: 1,
                                    blurRadius: 2,
                                    offset: const Offset(
                                        1, 1), // Changes position of shadow
                                  ),
                                ]),
                            child: Icon(
                              CupertinoIcons.back,
                              size: 25,
                              color: black0000,
                            ),
                          ),
                        );
                      },
                    ),
                    sizedBoxWT25,
                    Text_Widget(
                      text: 'Route',
                      fontSize: font18,
                      fontweight: wt500,
                      color: black0000,
                    )
                  ],
                ),
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: whiteEBEB)),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: whiteF4F4,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text_Widget(
                              text: 'Route -105',
                              fontSize: font16,
                              fontweight: wt600,
                            ),
                          ),
                        ),
                        Expanded(child: sizedBoxWT5)
                      ],
                    ),
                    sizedBoxHT40,
                    Bottlestatus_Widget(
                        showDamagedSection: true,
                        title: '5 Gallon Bottles - 50',
                        filledCount: '30',
                        emptyCount: '20',
                        damagedCount: '0'),
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: whiteEBEB)),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text_Widget(
                                text: 'Pet Bottles',
                                fontSize: font14,
                                fontweight: wt600,
                              ),
                            ),
                          ),
                          ListView.builder(
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: 4,
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context, int index) {
                                return Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 10, horizontal: 10),
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 5),
                                    width: width / 1.1,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      color: whiteFFFF,
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                            height: 37,
                                            width: 37,
                                            margin: const EdgeInsets.only(
                                                right: 10),
                                            padding: const EdgeInsets.all(6),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              boxShadow: const [
                                                BoxShadow(
                                                  color: grey0D0D,
                                                  blurRadius: 1,
                                                  spreadRadius: 1,
                                                ),
                                              ],
                                              color: whiteFFFF,
                                            ),
                                            child: Image.asset(
                                              petbottlesImg[index],
                                              scale: petbottlesScale[index],
                                            )),
                                        Text_Widget(
                                          text: petbottlesName[index],
                                          fontSize: font14,
                                        ),
                                        const Spacer(),
                                        Text_Widget(
                                          text: '20',
                                          fontSize: font16,
                                          fontweight: wt600,
                                        )
                                      ],
                                    ));
                              }),
                        ],
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(vertical: 14),
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: whiteEBEB)),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text_Widget(
                                text: 'Accessories',
                                fontSize: font14,
                                fontweight: wt600,
                              ),
                            ),
                          ),
                          ListView.builder(
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: accessoriesName.length,
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context, int index) {
                                return Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 10, horizontal: 10),
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 5),
                                    width: width / 1.1,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      color: whiteFFFF,
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                            height: 37,
                                            width: 37,
                                            margin: const EdgeInsets.only(
                                                right: 10),
                                            padding: const EdgeInsets.all(6),
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              boxShadow: const [
                                                BoxShadow(
                                                  color: grey0D0D,
                                                  blurRadius: 1,
                                                  spreadRadius: 1,
                                                ),
                                              ],
                                              color: whiteFFFF,
                                            ),
                                            child: Image.asset(
                                                accessoriesImg[index])),
                                        Text_Widget(
                                          text: accessoriesName[index],
                                          fontSize: font14,
                                        ),
                                        const Spacer(),
                                        Text_Widget(
                                          text: '2',
                                          fontSize: font16,
                                          fontweight: wt600,
                                        )
                                      ],
                                    ));
                              }),
                        ],
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(vertical: 10),
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: whiteEBEB)),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              SvgPicture.asset('assets/web/icons/shortageIcon.svg'),
                              sizedBoxHT16,
                              Text_Widget(
                                text: 'Shortage',
                                fontSize: font14,
                                fontweight: wt600,
                              )
                            ],
                          ),
                          sizedBoxHT16,
                          Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: redD0CA,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      children: [
                                        Text_Widget(
                                          text: '5 Gallon Bottle',
                                          fontSize: font14,
                                          fontweight: wt500,
                                        ),
                                        sizedBoxWT5,
                                        Text_Widget(
                                          text: '3',
                                          fontSize: font14,
                                          fontweight: wt500,
                                        ),
                                      ],
                                    ),
                                  ),
                                  sizedBoxWT8,
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      children: [
                                        Text_Widget(
                                          text: 'Dispenser',
                                          fontSize: font14,
                                          fontweight: wt500,
                                        ),
                                        sizedBoxWT5,
                                        Text_Widget(
                                          text: '1',
                                          fontSize: font14,
                                          fontweight: wt500,
                                        ),
                                      ],
                                    ),
                                  ),
                                  sizedBoxWT8,
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Row(
                                      children: [
                                        Text_Widget(
                                          text: ' 330 ml',
                                          fontSize: font14,
                                          fontweight: wt500,
                                        ),
                                        sizedBoxWT5,
                                        Text_Widget(
                                          text: '3',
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
                    )
                  ],
                ),
              ),
            ],
          ),
        ));
  }
}
