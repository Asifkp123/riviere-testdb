import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/shareToDriverScreen.dart/shareToDriverScreen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/floorListViewSection.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/orderCardLIst.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class DeliveryInfoCardWidgets extends StatefulWidget {
  const DeliveryInfoCardWidgets(
      {super.key,
      required this.locationName,
      required this.bottleCount,
      required this.showDeliveryButton,
      required this.showFloorToggleButton});
  final String locationName;
  final String bottleCount;
  final bool showDeliveryButton;
  final bool showFloorToggleButton;
  @override
  _DeliveryInfoCardWidgetsState createState() =>
      _DeliveryInfoCardWidgetsState();
}

class _DeliveryInfoCardWidgetsState extends State<DeliveryInfoCardWidgets> {
  bool _isFloorListVisible = false;
  bool _isOrderListVisible = false;
  void _toggleOrderList() {
    setState(() {
      _isOrderListVisible = !_isOrderListVisible;
    });
  }

  void _toggleFloorList() {
    setState(() {
      _isFloorListVisible = !_isFloorListVisible; // Toggle the visibility
    });
  }

  @override
  Widget build(BuildContext context) {
    double baseHeight = 87;

    double expandedHeight = _isFloorListVisible ? (1 * 45) + (2 * 300) : 0;

    bool _showDeliveryButton = widget.showDeliveryButton;
    bool _showFloorToggleButton = widget.showFloorToggleButton;
    return SizedBox(
      height: baseHeight + expandedHeight,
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
                        text: widget.locationName,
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
                                widget.bottleCount,
                                style: const TextStyle(
                                  color: whiteFFFF,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            width: 0,
                          ),
                          Spacer(),
                          Row(
                            children: [
                              _showDeliveryButton
                                  ? IconTextButton_Widget(
                                      backgroundColor: whiteFFFF,
                                      borderRadius: 10,
                                      fontSize: 15,
                                      height: 31,
                                      width: 120,
                                      scale: 1,
                                      iconColor: blue3F9D,
                                      labelColor: blue3F9D,
                                      image:
                                          "assets/icons/shareDeliverIcon.png",
                                      label: 'Share Deliver',
                                      onPressed: () {
                                        Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  ShareToDriverScreen(),
                                            ));
                                      },
                                    )
                                  : SizedBox.shrink(),
                              const SizedBox(width: 10),
                              _showFloorToggleButton
                                  ? FloorToggleButton(
                                      onToggle: _toggleFloorList,
                                      isVisible: _isFloorListVisible,
                                    )
                                  : SizedBox.shrink()
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
          if (_isFloorListVisible) // Show the FloorList if visible
            SizedBox(
              height: expandedHeight,
              // Set a height for the FloorList container
              child: ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) => Floorlistviewsection(),
                  itemCount: 1), // Your FloorList widget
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
