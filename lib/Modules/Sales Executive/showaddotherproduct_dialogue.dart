import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/salesDetails_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/serviceAgreements_Screen.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/widgets/service_agreement_subscreen.dart';

import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';

void showAddOtherProductDialogExecutive(
  BuildContext context,
) {
  final homeProvider =
      Provider.of<SalesmenHomescreenProvider>(context, listen: false);

  List<String> productimage = [
    'assets/hot&Cool Dispenser.png',
    "assets/images/bottle rak.png",
    "assets/miniwaterdispenser.png",
    "assets/manual pump.png",
    "assets/Tissue.png"
  ];
  List<String> petbottleimage = [
    'assets/petBottles/b330ml.png',
    "assets/petBottles/b500ml.png",
    "assets/petBottles/b1.5l.png",
  ];
  List<String> bottlename = [
    '350 Ml',
    "500 Ml",
    "1 L",
  ];
  List<String> productAmount = ["350", "20", "30", "15", "9"];
  List<String> productename = [
    "Hot & Cool Dispenser",
    "Bottle Rak",
    "Mini Water Dispenser",
    "Manual Pump",
    "Tissue 1*5 150 double ply"
  ];
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 15),
          backgroundColor: whiteF7F7,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Stack(
            children: [
              Container(
                width: 500,
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                decoration: BoxDecoration(
                  color: whiteF7F7,
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text_Widget(
                            text: 'Pet Bottles',
                            fontSize: font12,
                            color: grey5454,
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          homeProvider.select200ml();
                          Navigator.pop(context);
                        },
                        child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 10),
                            margin: EdgeInsets.symmetric(
                                horizontal: 16, vertical: 5),
                            width: width / 1.1,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              children: [
                                Container(
                                    height: height / 19,
                                    width: width / 8,
                                    margin: EdgeInsets.only(right: 10),
                                    padding: EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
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
                                        'assets/petBottles/b330ml.png')),
                                Text_Widget(
                                  text: '220 ml x 1 Carton',
                                  fontSize: font12,
                                ),
                                Spacer(),
                                Text_Widget(
                                  text: '10 AED',
                                  fontSize: font12,
                                )
                              ],
                            )),
                      ),
                      InkWell(
                        onTap: () {
                          homeProvider.select300ml();
                          Navigator.pop(context);
                        },
                        child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 10),
                            margin: EdgeInsets.symmetric(
                                horizontal: 16, vertical: 5),
                            width: width / 1.1,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              children: [
                                Container(
                                    height: height / 19,
                                    width: width / 8,
                                    margin: EdgeInsets.only(right: 10),
                                    padding: EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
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
                                        'assets/petBottles/b330ml.png')),
                                Text_Widget(
                                  text: '330 ml x 24 Pcs',
                                  fontSize: font12,
                                ),
                                Spacer(),
                                Text_Widget(
                                  text: '10 AED',
                                  fontSize: font12,
                                )
                              ],
                            )),
                      ),

                      InkWell(
                        onTap: () {
                          homeProvider.select500ml();
                          Navigator.pop(context);
                        },
                        child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 10),
                            margin: EdgeInsets.symmetric(
                                horizontal: 16, vertical: 5),
                            width: width / 1.1,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              children: [
                                Container(
                                    height: height / 19,
                                    width: width / 8,
                                    margin: EdgeInsets.only(right: 10),
                                    padding: EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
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
                                        "assets/petBottles/b500ml.png")),
                                Text_Widget(
                                  text: '500 ml x 24 Pcs',
                                  fontSize: font12,
                                ),
                                Spacer(),
                                Text_Widget(
                                  text: '10 AED',
                                  fontSize: font12,
                                )
                              ],
                            )),
                      ),
                      InkWell(
                        onTap: () {
                          homeProvider.select1L();
                          Navigator.pop(context);
                        },
                        child: Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 10),
                            margin: EdgeInsets.symmetric(
                                horizontal: 16, vertical: 5),
                            width: width / 1.1,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              children: [
                                Container(
                                    height: height / 19,
                                    width: width / 8,
                                    margin: EdgeInsets.only(right: 10),
                                    padding: EdgeInsets.all(6),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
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
                                        "assets/petBottles/b1.5l.png")),
                                Text_Widget(
                                  text: '1.5 Ltr x 12 Pcs',
                                  fontSize: font12,
                                ),
                                Spacer(),
                                Text_Widget(
                                  text: '10 AED',
                                  fontSize: font12,
                                )
                              ],
                            )),
                      ),

                      // ListView.builder(
                      //     itemCount: bottlename.length,
                      //     shrinkWrap: true,
                      //     physics: NeverScrollableScrollPhysics(),
                      //     itemBuilder: (BuildContext context, int index) {
                      //       return InkWell(onTap: (){},
                      //         child:
                      //       );
                      //     }),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text_Widget(
                            text: 'Accessories',
                            fontSize: font12,
                            color: grey5454,
                          ),
                        ),
                      ),
                      ListView.builder(
                          physics: NeverScrollableScrollPhysics(),
                          itemCount: productename.length,
                          shrinkWrap: true,
                          itemBuilder: (BuildContext context, int index) {
                            return InkWell(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          salesDetailsScreen(),
                                    ));
                              },
                              child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 10, horizontal: 10),
                                  margin: EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 5),
                                  width: width / 1.1,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color: whiteFFFF,
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                          height: height / 19,
                                          width: width / 8,
                                          margin: EdgeInsets.only(right: 10),
                                          padding: EdgeInsets.all(6),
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
                                          child:
                                              Image.asset(productimage[index])),
                                      Text_Widget(
                                        text: productename[index],
                                        fontSize: font12,
                                      ),
                                      Spacer(),
                                      Text_Widget(
                                        text: '${productAmount[index]} AED',
                                        fontSize: font12,
                                      )
                                    ],
                                  )),
                            );
                          }),
                    ],
                  ),
                ),
              ),
              Positioned(
                  top: 0,
                  right: 0,
                  child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(Icons.close)))
            ],
          ),
        );
      });
}
