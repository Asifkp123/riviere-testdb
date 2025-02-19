import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Constants/SizedBox.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Modules/Sales Executive/controller/salesExecutiveHomeScreenProvider.dart';
import '../textWidget/texts_Widget.dart';

class petbottlesDropdownContainerTransfer_To extends StatelessWidget {
  final String imageicon_1;
  final String data1;

  petbottlesDropdownContainerTransfer_To({
    super.key,
    required this.imageicon_1,
    required this.data1,
  });
  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<SalesExecutiveHomeScreenProvider>(context);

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
      "Tissue 1*5 150 double",
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 13),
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
                                  controller.decrementPetBottlesTo(index);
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
                                text: controller.itemCountsPetBottlesTo[index]
                                    .toString(),
                                fontSize: font22,
                                fontweight: wt500,
                                color: black1111,
                              ),
                              sizedBoxWT10,
                              InkWell(
                                onTap: () {
                                  controller.incrementPetBottlesTo(index);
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
                          Flexible(
                            child: Row(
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
                                Expanded(
                                  child: Text_Widget(
                                    text: accessories[index],
                                    fontSize: font15,
                                    fontweight: wt600,
                                    color: black1111,
                                    textOverflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          sizedBoxWT5,
                          FittedBox(
                            child: Row(
                              children: [
                                InkWell(
                                  onTap: () {
                                    controller.decrementAccessoriesTo(index);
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
                                  text: controller
                                      .itemCountsAccessoriesTo[index]
                                      .toString(),
                                  fontSize: font22,
                                  fontweight: wt500,
                                  color: black1111,
                                ),
                                sizedBoxWT10,
                                InkWell(
                                  onTap: () {
                                    controller.incrementAccessoriesTo(index);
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

class PetBottlesDropdownContainerTransfer extends StatelessWidget {
  final String imageicon_1;
  final List<PetBottleItem> items;
  final List<AccessoryItem> accessories;
  final Function(int, int) onItemQuantityChanged;
  final Function(int, int) onAccessoryQuantityChanged;

  const PetBottlesDropdownContainerTransfer({
    super.key,
    required this.imageicon_1,
    required this.items,
    required this.accessories,
    required this.onItemQuantityChanged,
    required this.onAccessoryQuantityChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(13),
      child: Column(
        children: [
          // Items ListView
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListView.builder(
              itemCount: items.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (BuildContext context, int index) {
                return _buildItemContainer(
                  context,
                  text: items[index].name,
                  quantity: items[index].quantity,
                  onIncrement: () => onItemQuantityChanged(index, 1),
                  onDecrement: () => onItemQuantityChanged(index, -1),
                  iconColor: green80FFBA,
                  iconData: Icons.arrow_upward,
                );
              },
            ),
          ),

          // Accessories section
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
                return _buildItemContainer(
                  context,
                  text: accessories[index].name,
                  quantity: accessories[index].quantity,
                  onIncrement: () => onAccessoryQuantityChanged(index, 1),
                  onDecrement: () => onAccessoryQuantityChanged(index, -1),
                  iconColor: redD0CA,
                  iconData: Icons.arrow_downward,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildItemContainer(
    BuildContext context, {
    required String text,
    required int quantity,
    required VoidCallback onIncrement,
    required VoidCallback onDecrement,
    required Color iconColor,
    required IconData iconData,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                CircleAvatar(
                  backgroundColor: iconColor,
                  radius: 13,
                  child: Icon(
                    iconData,
                    size: 15,
                  ),
                ),
                sizedBoxWT10,
                Text_Widget(
                  text: text,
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
                // Decrement button
                InkWell(
                  onTap: onDecrement,
                  child: const CircleAvatar(
                    radius: 12,
                    backgroundColor: blueE9FF,
                    child: Center(
                      child: Icon(
                        Icons.remove,
                        color: blue96E3,
                      ),
                    ),
                  ),
                ),
                sizedBoxWT10,
                // Quantity display
                Text_Widget(
                  text: quantity.toString(),
                  fontSize: font22,
                  fontweight: wt500,
                  color: black1111,
                ),
                sizedBoxWT10,
                // Increment button
                InkWell(
                  onTap: onIncrement,
                  child: const CircleAvatar(
                    radius: 12,
                    backgroundColor: blueE9FF,
                    child: Center(
                      child: Icon(
                        Icons.add,
                        color: blue96E3,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Helper classes to manage item and accessory data
class PetBottleItem {
  final String name;
  int quantity;

  PetBottleItem({
    required this.name,
    this.quantity = 0,
  });
}

class AccessoryItem {
  final String name;
  int quantity;

  AccessoryItem({
    required this.name,
    this.quantity = 0,
  });
}
