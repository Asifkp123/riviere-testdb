import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/shareToDriverScreen.dart/shareToDriverScreen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/orderCardLIst.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class DeliveryInfoCardWidgets extends StatelessWidget {
  const DeliveryInfoCardWidgets({
    super.key,
    required this.locationName,
    required this.bottleCount,
    required this.showDeliveryButton,
    required this.showFloorToggleButton,
  });
  final String locationName;
  final String bottleCount;
  final bool showDeliveryButton;
  final bool showFloorToggleButton;

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    final deliveryInfoProvider =
        Provider.of<Salesmanhomescreencontroller>(context);

    double floorListItemHeight = 50;
    double baseHeight = 87;
    double orderListExpandedHeight = deliveryInfoProvider.isOrderListVisible
        ? 2 * 250 + floorListItemHeight
        : 0;
    double expandedHeight =
        deliveryInfoProvider.isFloorListVisible ? (1 * floorListItemHeight) : 0;

    return SizedBox(
      height: baseHeight + expandedHeight + orderListExpandedHeight,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 19),
            height: 87,
            width: double.infinity,
            decoration: BoxDecoration(
              color: blue3F9D,
              borderRadius: BorderRadius.circular(20),
              image: const DecorationImage(
                image: AssetImage("assets/deliverInfoCardBgImage.png"),
              ),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundImage: AssetImage('assets/icons/buildingIcon.png'),
                  radius: 23.64,
                ),
                const SizedBox(width: 15.6),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text_Widget(
                        text: locationName,
                        fontSize: 15,
                        fontweight: FontWeight.w700,
                        color: whiteFFFF,
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                'assets/icons/waterBottleIcon.png',
                                color: whiteFFFF,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                bottleCount,
                                style: const TextStyle(
                                  color: whiteFFFF,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                              )
                            ],
                          ),
                          const Spacer(),
                          if (showDeliveryButton)
                            IconTextButton_Widget(
                              backgroundColor: whiteFFFF,
                              borderRadius: 10,
                              fontSize: 15,
                              height: 31,
                              width: 150,
                              scale: 1,
                              iconColor: blue3F9D,
                              labelColor: blue3F9D,
                              image: "assets/icons/shareDeliverIcon.png",
                              label: 'Share to Driver',
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ShareToDriverScreen(),
                                  ),
                                );
                              },
                            ),
                          const SizedBox(width: 10),
                          if (showFloorToggleButton)
                            FloorToggleButton(
                              onToggle: deliveryInfoProvider
                                  .toggleFloorListVisibility,
                              isVisible:
                                  deliveryInfoProvider.isFloorListVisible,
                            )
                        ],
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          if (deliveryInfoProvider.isFloorListVisible)
            SizedBox(
              height: expandedHeight,
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) => Column(
                  children: [
                    sizedBoxHT10,
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(13.6),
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
                        children: [
                          const Icon(Icons.layers_outlined, color: blue3F9D),
                          sizedBoxWT10,
                          Text(
                            "Floor 01",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: blue3F9D,
                            ),
                          ),
                          sizedBoxWT20,
                          Image.asset(
                            'assets/icons/waterBottleIcon.png',
                            color: blue3F9D,
                          ),
                          const SizedBox(width: 5),
                          const Text(
                            '60',
                            style: TextStyle(
                              color: blue3F9D,
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                          const Spacer(),
                          OrderToggleButton(
                            onToggle:
                                deliveryInfoProvider.toggleOrderListVisibility,
                            isVisible: deliveryInfoProvider.isOrderListVisible,
                          )
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    if (deliveryInfoProvider.isOrderListVisible)
                      SizedBox(
                        height: orderListExpandedHeight,
                        child: OrderCardList(),
                      ),
                  ],
                ),
                itemCount: 1, // Your FloorList widget
              ),
            ),
          if (deliveryInfoProvider.isOrderListVisible)
            SizedBox(
              height: orderListExpandedHeight,
              child: OrderCardList(),
            ),
        ],
      ),
    );
  }
}

class FloorToggleButton extends StatelessWidget {
  final bool isVisible; // Track the visibility of the floor list
  final VoidCallback onToggle; // Callback to toggle the floor list

  const FloorToggleButton(
      {super.key, required this.isVisible, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onToggle, // Call the toggle function when tapped
      child: Container(
        height: 31,
        width: 31,
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Icon(
            isVisible
                ? Icons.keyboard_arrow_up
                : Icons.keyboard_arrow_down, // Conditional icon
            color: blue3F9D,
            size: 30,
          ),
        ),
      ),
    );
  }
}

class OrderToggleButton extends StatelessWidget {
  final bool isVisible;
  final VoidCallback onToggle;

  const OrderToggleButton(
      {super.key, required this.isVisible, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onToggle,
      child: Container(
        height: 31,
        width: 31,
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Icon(
            isVisible ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
            color: blue3F9D,
            size: 30,
          ),
        ),
      ),
    );
  }
}
