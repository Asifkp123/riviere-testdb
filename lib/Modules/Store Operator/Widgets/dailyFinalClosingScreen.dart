import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Store%20Operator/Widgets/alertBoxForProcessCompletedForStoreOperator.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';

import '../../../Constants/SizedBox.dart';
import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Constants/myColors.dart';
import '../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../Widgets/textWidget/texts_Widget.dart';

class Dailyfinalclosingscreen extends StatelessWidget {
  const Dailyfinalclosingscreen({super.key, this.routeName});
  final String? routeName;

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {"label": "Mini Water Dispenser", "count": 3},
      {"label": "Bottle Rak", "count": 1},
      {"label": "330 ml x 24 Pcs", "count": 5},
    ];

    final List<String> gallonBottleImg = [
      'assets/bottleFilled_Img.png',
      'assets/bottleEmpty_Img.png'
    ];
    final List<String> gallonBottleName = [
      'Filled Five Gallon',
      'Empty Five Gallon'
    ];
    final List<int> gallonBottleUnloadCount = [5, 595];
    final List<int> gallonBottleLoadCount = [600, 0];
    final List<String> petBottleName = [
      "220 ml x 1 Carton",
      "330 ml x 24 Pcs",
      "500 ml x 24 Pcs",
      "1.5 Ltr x 12 Pcs",
    ];
    final List<String> petBottleImg = [
      "assets/petBottles/220ml.png",
      "assets/petBottles/b330ml.png",
      "assets/petBottles/b500ml.png",
      //"assets/petBottles/b1.5l.png",
      'assets/petBottles/petBottle.png'
    ];
    final List<int> petBottleUnloadCount = [5, 4, 3, 8];
    final List<int> petBottleLoadCount = [10, 10, 10, 10];
    final List<String> accessoriesImg = [
      "assets/hot&Cool Dispenser.png",
      "assets/dispenser_Img.png",
      "assets/manual pump.png",
      "assets/Tissue.png",
      "assets/bottleRak.png",
    ];
    final List<String> accessoriesName = [
      "Hot&Cool Dispenser",
      "Mini Water Dispenser",
      "Manual Pump",
      "Tissue 1x5 150 Doubly",
      "Bottle Rak",
    ];
    final List<int> accessoriesUnloadCount = [2, 1, 1, 0, 0];
    final List<int> accessoriesLoadCount = [2, 2, 2, 10, 10];

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
            title: "Daily Final Closing",
            onBackPressed: () {
              Navigator.pop(
                context,
              );
            },
            height: height / 12.7),
        body: SingleChildScrollView(
            child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text_Widget(
                text: 'Transfer Log',
                fontSize: font22,
                fontweight: wt500,
              ),
              sizedBoxHT10,
              Row(
                children: [
                  Icon(
                    CupertinoIcons.arrow_up_circle_fill,
                    color: greenA140,
                    size: 20,
                  ),
                  Text_Widget(
                    text: 'Loaded',
                    fontSize: font11,
                    color: grey5454,
                    fontweight: wt400,
                  ),
                  sizedBoxWT5,
                  Icon(
                    CupertinoIcons.arrow_down_circle_fill,
                    size: 20,
                    color: grey5D5D,
                  ),
                  Text_Widget(
                    text: 'UnLoaded',
                    color: grey5454,
                    fontSize: font11,
                    fontweight: wt400,
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Text_Widget(
                  text: '5 Gallon Bottles',
                  fontSize: font14,
                  fontweight: wt600,
                ),
              ),
              ListView.separated(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) => ProductCard(
                      productName: gallonBottleName[index],
                      productImage: gallonBottleImg[index],
                      loadedCount: gallonBottleLoadCount[index],
                      unloadedCount: gallonBottleUnloadCount[index]),
                  separatorBuilder: (context, index) => sizedBoxHT10,
                  itemCount: gallonBottleImg.length),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Text_Widget(
                  text: 'Pet Bottles',
                  fontSize: font14,
                  fontweight: wt600,
                ),
              ),
              ListView.separated(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) => ProductCard(
                      productName: petBottleName[index],
                      productImage: petBottleImg[index],
                      loadedCount: petBottleLoadCount[index],
                      unloadedCount: petBottleUnloadCount[index]),
                  separatorBuilder: (context, index) => sizedBoxHT10,
                  itemCount: petBottleImg.length),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: Text_Widget(
                  text: 'Accessories',
                  fontSize: font14,
                  fontweight: wt600,
                ),
              ),
              ListView.separated(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) => ProductCard(
                      productName: accessoriesName[index],
                      productImage: accessoriesImg[index],
                      loadedCount: accessoriesLoadCount[index],
                      unloadedCount: accessoriesUnloadCount[index]),
                  separatorBuilder: (context, index) => sizedBoxHT10,
                  itemCount: accessoriesName.length),
              sizedBoxHT15,
              Container(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                //margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: grey.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 4,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: routeName ?? "Route Name",
                                fontSize: font16,
                                fontweight: wt500,
                              ),
                              Text_Widget(
                                text: '08/12/2024',
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text_Widget(
                                text: 'Approved',
                                fontSize: font14,
                                fontweight: wt500,
                                color: greenB315,
                              ),
                              Text_Widget(
                                text: '09:00 AM',
                                fontSize: font14,
                                fontweight: wt500,
                                color: grey5454,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    StockTransferContainer_Widget(
                      title: 'Loaded',
                      filledCount: 10,
                      emptyCount: 20,
                      items: [
                        {'label': 'Cooler', 'count': '3'},
                        {'label': 'Dispenser', 'count': '4'},
                        {'label': 'Bottle Rak', 'count': '4'},
                        {'label': '330 ml Bottle', 'count': '100'},
                      ],
                      icon: CupertinoIcons.arrow_up_circle_fill,
                      color: greenA140,
                      backgroundColor: Color.fromRGBO(186, 255, 186, 0.5),
                    ),
                  ],
                ),
              ),
              sizedBoxHT10,
              Container(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                //margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: grey.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 4,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: routeName ?? "Route Name",
                                fontSize: font16,
                                fontweight: wt500,
                              ),
                              Text_Widget(
                                text: '08/12/2024',
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text_Widget(
                                text: 'Approved',
                                fontSize: font14,
                                fontweight: wt500,
                                color: greenB315,
                              ),
                              Text_Widget(
                                text: '11:30 AM',
                                fontSize: font14,
                                fontweight: wt500,
                                color: grey5454,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    StockTransferContainer_Widget(
                      title: 'UnLoaded',
                      filledCount: 10,
                      emptyCount: 20,
                      items: [
                        // {'label': 'Cooler', 'count': '3'},
                        // {'label': 'Dispenser', 'count': '4'},
                        // {'label': 'Bottle Rak', 'count': '4'},
                        // {'label': '330 ml Bottle', 'count': '100'},
                      ],
                      icon: CupertinoIcons.arrow_down_circle_fill,
                      color: grey5454,
                      backgroundColor: Color.fromRGBO(255, 208, 202, 0.5),
                    ),
                    StockTransferContainer_Widget(
                      title: 'Loaded',
                      filledCount: 10,
                      emptyCount: 20,
                      items: [
                        // {'label': 'Cooler', 'count': '3'},
                        // {'label': 'Dispenser', 'count': '4'},
                        // {'label': 'Bottle Rak', 'count': '4'},
                        // {'label': '330 ml Bottle', 'count': '100'},
                      ],
                      icon: CupertinoIcons.arrow_up_circle_fill,
                      color: greenA140,
                      backgroundColor: Color.fromRGBO(186, 255, 186, 0.5),
                    ),
                  ],
                ),
              ),
              sizedBoxHT10,
              Container(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                //margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: grey.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 4,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: routeName ?? "Route Name",
                                fontSize: font16,
                                fontweight: wt500,
                              ),
                              Text_Widget(
                                text: '08/12/2024',
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text_Widget(
                                text: 'Approved',
                                fontSize: font14,
                                fontweight: wt500,
                                color: greenB315,
                              ),
                              Text_Widget(
                                text: '2:00 PM',
                                fontSize: font14,
                                fontweight: wt500,
                                color: grey5454,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    StockTransferContainer_Widget(
                      title: 'UnLoaded',
                      filledCount: 10,
                      emptyCount: 20,
                      items: [
                        // {'label': 'Cooler', 'count': '3'},
                        // {'label': 'Dispenser', 'count': '4'},
                        // {'label': 'Bottle Rak', 'count': '4'},
                        // {'label': '330 ml Bottle', 'count': '100'},
                      ],
                      icon: CupertinoIcons.arrow_down_circle_fill,
                      color: grey5454,
                      backgroundColor: Color.fromRGBO(255, 208, 202, 0.5),
                    ),
                    StockTransferContainer_Widget(
                      title: 'Loaded',
                      filledCount: 10,
                      emptyCount: 20,
                      items: [
                        // {'label': 'Cooler', 'count': '3'},
                        // {'label': 'Dispenser', 'count': '4'},
                        // {'label': 'Bottle Rak', 'count': '4'},
                        // {'label': '330 ml Bottle', 'count': '100'},
                      ],
                      icon: CupertinoIcons.arrow_up_circle_fill,
                      color: greenA140,
                      backgroundColor: Color.fromRGBO(186, 255, 186, 0.5),
                    ),
                  ],
                ),
              ),
              sizedBoxHT10,
              Container(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                //margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: grey.withOpacity(0.2),
                      spreadRadius: 1,
                      blurRadius: 4,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: routeName ?? "Route Name",
                                fontSize: font16,
                                fontweight: wt500,
                              ),
                              Text_Widget(
                                text: '08/12/2024',
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text_Widget(
                                text: 'Approved',
                                fontSize: font14,
                                fontweight: wt500,
                                color: greenB315,
                              ),
                              Text_Widget(
                                text: '06:00 PM',
                                fontSize: font14,
                                fontweight: wt500,
                                color: grey5454,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    StockTransferContainer_Widget(
                      title: 'UnLoaded',
                      filledCount: 10,
                      emptyCount: 20,
                      items: [
                        {'label': 'Cooler', 'count': '3'},
                        {'label': 'Dispenser', 'count': '4'},
                        {'label': 'Bottle Rak', 'count': '4'},
                        {'label': '330 ml Bottle', 'count': '100'},
                      ],
                      icon: CupertinoIcons.arrow_down_circle_fill,
                      color: grey5454,
                      backgroundColor: Color.fromRGBO(255, 208, 202, 0.5),
                    ),
                  ],
                ),
              ),
            ],
          ),
        )),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(10.0),
          child: PrimaryButton_Widget(
              text: "Daily Final Closing",
              onPressed: () => showDialog(
                    context: context,
                    builder: (context) =>
                        AlertBox_ProcessCompletedForStoreOperator(),
                  )),
        ));
  }
}

class ProductCard extends StatelessWidget {
  const ProductCard(
      {super.key,
      required this.productName,
      required this.productImage,
      required this.loadedCount,
      required this.unloadedCount});
  final String productName;
  final String productImage;
  final int loadedCount;
  final int unloadedCount;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      //margin: EdgeInsets.symmetric(horizontal: 3, vertical: 8),
      width: width / 1.1,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Row(
        children: [
          Flexible(
            flex: 5,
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
                  child: Image(
                    image: AssetImage(productImage),
                  ),
                ),
                Text_Widget(
                  text: productName,
                  fontSize: font14,
                ),
              ],
            ),
          ),
          //const Spacer(),
          Flexible(
            flex: 3,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        CupertinoIcons.arrow_up_circle_fill,
                        size: 24,
                        color: greenA140,
                      ),
                      Text_Widget(
                        text: loadedCount.toString(),
                        fontSize: font16,
                        fontweight: wt600,
                      ),
                    ],
                  ),
                ),
                sizedBoxWT5,
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Icon(
                        CupertinoIcons.arrow_down_circle_fill,
                        size: 24,
                        color: grey5D5D,
                      ),
                      Text_Widget(
                        text: unloadedCount.toString(),
                        fontSize: font16,
                        fontweight: wt600,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
