import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../textWidget/texts_Widget.dart';
import '../../Modules/Sales Executive/controller/salesExecutiveHomeScreenProvider.dart';

class petbottlesDropdownContainerTransfer_From extends StatelessWidget {
  final String imageicon_1;
  final String data1;

  petbottlesDropdownContainerTransfer_From({
    super.key,
    required this.imageicon_1,
    required this.data1,
  });
  @override
  Widget build(BuildContext context) {
    final controllerFrom =
        Provider.of<SalesExecutiveHomeScreenProvider>(context);

    List<String> items = [
      '220 ml x 1 Carton',
      '330 ml x 24 Pcs',
      '500 ml x 24 Pcs',
      '1.5 Ltr x 12 Pcs',
    ];

    List<String> accessories = [
      "Hot & Cool Dispenser",
      "Bottle Rak",
      "Mini Water Dispenser",
      "Manual Pump",
      "Tissue 1*5 150 double ply",
    ];

    return Padding(
      padding: const EdgeInsets.all(13),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListView.builder(
                itemCount: 4,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (BuildContext context, int index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      // height:height/15,
                      // width: width/1.1,
                      // margin:  EdgeInsets.only(top: 5,left: 16,right: 16),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(color: blueE9FF),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const CircleAvatar(
                                backgroundColor: green80FFBA,
                                child: Icon(
                                  Icons.arrow_upward,
                                  size: 15,
                                ),
                                radius: 13,
                              ),
                              sizedBoxWT10,
                              Text_Widget(
                                text: items[index],
                                fontSize: font15,
                                fontweight: wt600,
                                color: black1111,
                              ),
                            ],
                          ),
                          sizedBoxWT5,
                          Row(
                            children: [
                              InkWell(
                                onTap: () {
                                  controllerFrom.decrementPetBottlesFrom(index);
                                },
                                child: const CircleAvatar(
                                  radius: 12,
                                  backgroundColor: blueE9FF,
                                  child: Center(
                                      child: Icon(
                                    Icons.remove,
                                    color: blue96E3,
                                  )),
                                ),
                              ),
                              sizedBoxWT10,
                              Text_Widget(
                                text: controllerFrom
                                    .itemCountsPetBottlesFrom[index]
                                    .toString(),
                                fontSize: font22,
                                fontweight: wt500,
                                color: black1111,
                              ),
                              sizedBoxWT10,
                              InkWell(
                                onTap: () {
                                  controllerFrom.incrementPetBottlesFrom(index);
                                },
                                child: const CircleAvatar(
                                  radius: 12,
                                  backgroundColor: blueE9FF,
                                  child: Center(
                                      child: Icon(
                                    Icons.add,
                                    color: blue96E3,
                                  )),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Row(
              children: [
                Text_Widget(
                  text: "Accessories",
                  fontSize: font16,
                  fontweight: wt400,
                  color: black1111,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListView.builder(
                itemCount: accessories.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (BuildContext context, int index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 10),
                      // height:height/15,
                      // width: width/1.1,
                      // margin:  EdgeInsets.only(top: 5,left: 16,right: 16),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(color: blueE9FF),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const CircleAvatar(
                                backgroundColor: redD0CA,
                                child: Icon(
                                  Icons.arrow_downward,
                                  size: 15,
                                ),
                                radius: 13,
                              ),
                              sizedBoxWT10,
                              Text_Widget(
                                text: accessories[index],
                                fontSize: font15,
                                fontweight: wt600,
                                color: black1111,
                                textOverflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                          sizedBoxWT5,
                          Row(
                            children: [
                              InkWell(
                                onTap: () {
                                  controllerFrom
                                      .decrementAccessoriesFrom(index);
                                },
                                child: CircleAvatar(
                                  radius: 12,
                                  backgroundColor: blueE9FF,
                                  child: Center(
                                      child: Icon(
                                    Icons.remove,
                                    color: blue96E3,
                                  )),
                                ),
                              ),
                              sizedBoxWT10,
                              Text_Widget(
                                text: controllerFrom
                                    .itemCountsAccessoriesFrom[index]
                                    .toString(),
                                fontSize: font22,
                                fontweight: wt500,
                                color: black1111,
                              ),
                              sizedBoxWT10,
                              InkWell(
                                onTap: () {
                                  controllerFrom
                                      .incrementAccessoriesFrom(index);
                                },
                                child: CircleAvatar(
                                  radius: 12,
                                  backgroundColor: blueE9FF,
                                  child: Center(
                                      child: Icon(
                                    Icons.add,
                                    color: blue96E3,
                                  )),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                }),
          ),
        ],
      ),
    );
  }
}
