import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/shareToDriverScreen.dart/shareToDriverScreen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/floorListViewSection.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/orderCardLIst.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
// for Pending
class DeliveryInfoCardWidgets extends StatefulWidget {
   DeliveryInfoCardWidgets({
    super.key,
    required this.locationName,
    required this.bottleCount,
    required this.showDeliveryButton,
    required this.showFloorToggleButton,
    this.sharetoDrivebuttonName,
    this.sharetoDrivebuttonColor,
    this.sharetoDrivebuttontextColor,
    this.sharetoDrivebuttonIconColor,
    required this.addedById,required this.addedByName,required this.addedByPhone
  });
  final String locationName;
  final String bottleCount;
  final bool showDeliveryButton;
  final bool showFloorToggleButton;
  final String? sharetoDrivebuttonName;
  final Color? sharetoDrivebuttonColor;
  final Color? sharetoDrivebuttontextColor;
  final Color? sharetoDrivebuttonIconColor;
  String addedById;
  String addedByName;
  String addedByPhone;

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
      (_isFloorListVisible = !_isFloorListVisible);

      // Toggle the visibility
    });
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    double floorListitenHeight = 50;
    double baseHeight = 87;
    double orderListexpandedHeight =
        _isOrderListVisible ? 2 * 190 + floorListitenHeight : 0;
    double expandedHeight = _isFloorListVisible ? (1 * floorListitenHeight) : 0;

    bool _showDeliveryButton = widget.showDeliveryButton;
    bool _showFloorToggleButton = widget.showFloorToggleButton;
    return SizedBox(
      height: baseHeight + expandedHeight + orderListexpandedHeight,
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
                                'assets/icons/water_bottle.png',
                                color: whiteFFFF,
                                scale: 3,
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
                          const SizedBox(
                            width: 0,
                          ),
                          Spacer(),
                          Row(
                            children: [
                              _showDeliveryButton
                                  ? IconTextButton_Widget(
                                      backgroundColor:
                                          widget.sharetoDrivebuttonColor ??
                                              whiteFFFF,
                                      borderRadius: 10,
                                      fontSize: 15,
                                      height: 31,
                                      width: 130,
                                      scale: 4,
                                      iconColor:
                                          widget.sharetoDrivebuttonIconColor ??
                                              blue3F9D,
                                      labelColor:
                                          widget.sharetoDrivebuttontextColor ??
                                              blue3F9D,
                                      image:
                                          "assets/icons/shareDeliverIcon (2).png",
                                      label: widget.sharetoDrivebuttonName ??
                                          'Share to Driver',
                                      onPressed: () {
                                        // Navigator.push(
                                        //     context,
                                        //     MaterialPageRoute(
                                        //       builder: (context) =>
                                        //           ShareToDriverScreen(addedByPhone: widget.addedByPhone,addedById: widget.addedById,addedByName: widget.addedByName,),
                                        //     ));
                                      },
                                    )
                                  : SizedBox.shrink(),
                              const SizedBox(width: 10),
                              _showFloorToggleButton
                                  ? FloorToggleButton(
                                      onToggle: _toggleFloorList,
                                      isVisible: _isFloorListVisible)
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
                  itemBuilder: (context, index) => SizedBox(
                        height: baseHeight + orderListexpandedHeight,
                        child: Column(
                          children: [
                            sizedBoxHT10,
                            Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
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
                                  const Icon(Icons.layers_outlined,
                                      color: blue3F9D),
                                  sizedBoxWT10,
                                  Text(
                                    "Floor 01",
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: blue3F9D),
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
                                    onToggle: _toggleOrderList,
                                    isVisible: _isOrderListVisible,
                                  )
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 14,
                            ),
                            if (_isOrderListVisible)
                              SizedBox(
                                height: orderListexpandedHeight,
                                child: OrderCardList(addedByPhone: widget.addedByPhone,addedById: widget.addedById,addedByName: widget.addedByName,orders: [],),
                              ),
                          ],
                        ),
                      ),
                  itemCount: 1), // Your FloorList widget
            ),
          if (_isOrderListVisible)
            SizedBox(
              height: orderListexpandedHeight,
              child: OrderCardList(addedByPhone: widget.addedByPhone,addedById: widget.addedById,addedByName: widget.addedByName,orders: [],),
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


//For Complete

class DeliveryInfoCardWidgetsComplete extends StatefulWidget {
   DeliveryInfoCardWidgetsComplete({
    super.key,
    required this.locationName,
    required this.bottleCount,
    required this.showDeliveryButton,
    required this.showFloorToggleButton,
    this.sharetoDrivebuttonName,
    this.sharetoDrivebuttonColor,
    this.sharetoDrivebuttontextColor,
    this.sharetoDrivebuttonIconColor,
    required this.addedById,required this.addedByName,required this.addedByPhone
  });
  final String locationName;
  final String bottleCount;
  final bool showDeliveryButton;
  final bool showFloorToggleButton;
  final String? sharetoDrivebuttonName;
  final Color? sharetoDrivebuttonColor;
  final Color? sharetoDrivebuttontextColor;
  final Color? sharetoDrivebuttonIconColor;
  String addedById;
  String addedByName;
  String addedByPhone;

  @override
  _DeliveryInfoCardWidgetsCompleteState createState() =>
      _DeliveryInfoCardWidgetsCompleteState();
}

class _DeliveryInfoCardWidgetsCompleteState extends State<DeliveryInfoCardWidgetsComplete> {
  bool _isFloorListVisible = false;
  bool _isOrderListVisible = false;
  void _toggleOrderList() {
    setState(() {
      _isOrderListVisible = !_isOrderListVisible;
    });
  }

  void _toggleFloorList() {
    setState(() {
      (_isFloorListVisible = !_isFloorListVisible);

      // Toggle the visibility
    });
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    double floorListitenHeight = 50;
    double baseHeight = 87;
    double orderListexpandedHeight =
        _isOrderListVisible ? 2 * 190 + floorListitenHeight : 0;
    double expandedHeight = _isFloorListVisible ? (1 * floorListitenHeight) : 0;

    bool _showDeliveryButton = widget.showDeliveryButton;
    bool _showFloorToggleButton = widget.showFloorToggleButton;
    return SizedBox(
      height: baseHeight + expandedHeight + orderListexpandedHeight,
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
                                'assets/icons/water_bottle.png',
                                color: whiteFFFF,
                                scale: 3,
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
                                      backgroundColor:
                                          widget.sharetoDrivebuttonColor ??
                                              whiteFFFF,
                                      borderRadius: 10,
                                      fontSize: 15,
                                      height: 31,
                                      width: 130,
                                      scale: 4,
                                      iconColor:
                                          widget.sharetoDrivebuttonIconColor ??
                                              blue3F9D,
                                      labelColor:
                                          widget.sharetoDrivebuttontextColor ??
                                              blue3F9D,
                                      image:
                                          "assets/icons/shareDeliverIcon (2).png",
                                      label: widget.sharetoDrivebuttonName ??
                                          'Share to Driver',
                                      onPressed: () {
                                        // Navigator.push(
                                        //     context,
                                        //     MaterialPageRoute(
                                        //       builder: (context) =>
                                        //           ShareToDriverScreen(addedByPhone: widget.addedByPhone,addedById: widget.addedById,addedByName: widget.addedByName,),
                                        //     ));
                                      },
                                    )
                                  : SizedBox.shrink(),
                              const SizedBox(width: 10),
                              _showFloorToggleButton
                                  ? FloorToggleButton(
                                      onToggle: _toggleFloorList,
                                      isVisible: _isFloorListVisible)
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
                  itemBuilder: (context, index) => SizedBox(
                        height: baseHeight + orderListexpandedHeight,
                        child: Column(
                          children: [
                            sizedBoxHT10,
                            Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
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
                                  const Icon(Icons.layers_outlined,
                                      color: blue3F9D),
                                  sizedBoxWT10,
                                  Text(
                                    "Floor 01",
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: blue3F9D),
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
                                    onToggle: _toggleOrderList,
                                    isVisible: _isOrderListVisible,
                                  )
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 14,
                            ),
                            if (_isOrderListVisible)
                              SizedBox(
                                height: orderListexpandedHeight,
                                child: OrderCardList_Complete(addedByPhone: widget.addedByPhone,addedById: widget.addedById,addedByName: widget.addedByName,),
                              ),
                          ],
                        ),
                      ),
                  itemCount: 1), // Your FloorList widget
            ),
          if (_isOrderListVisible)
            SizedBox(
              height: orderListexpandedHeight,
              child: OrderCardList_Complete(addedByPhone: widget.addedByPhone,addedById: widget.addedById,addedByName: widget.addedByName,),
            ),
        ],
      ),
    );
  }
}

class FloorToggleButtonComplete extends StatelessWidget {
  final bool isVisible; // Track the visibility of the floor list
  final VoidCallback onToggle; // Callback to toggle the floor list

  const FloorToggleButtonComplete(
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

class OrderToggleButtonComplete extends StatelessWidget {
  final bool isVisible;
  final VoidCallback onToggle;

  const OrderToggleButtonComplete(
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



//For Cancel

class DeliveryInfoCardWidgetsCancel extends StatefulWidget {
   DeliveryInfoCardWidgetsCancel({
    super.key,
    required this.locationName,
    required this.bottleCount,
    required this.showDeliveryButton,
    required this.showFloorToggleButton,
    this.sharetoDrivebuttonName,
    this.sharetoDrivebuttonColor,
    this.sharetoDrivebuttontextColor,
    this.sharetoDrivebuttonIconColor,
    required this.addedById,required this.addedByName,required this.addedByPhone
  });
  final String locationName;
  final String bottleCount;
  final bool showDeliveryButton;
  final bool showFloorToggleButton;
  final String? sharetoDrivebuttonName;
  final Color? sharetoDrivebuttonColor;
  final Color? sharetoDrivebuttontextColor;
  final Color? sharetoDrivebuttonIconColor;
  String addedById;
  String addedByName;
  String addedByPhone;

  @override
  _DeliveryInfoCardWidgetsCanceleState createState() =>
      _DeliveryInfoCardWidgetsCanceleState();
}

class _DeliveryInfoCardWidgetsCanceleState extends State<DeliveryInfoCardWidgetsCancel> {
  bool _isFloorListVisible = false;
  bool _isOrderListVisible = false;
  void _toggleOrderList() {
    setState(() {
      _isOrderListVisible = !_isOrderListVisible;
    });
  }

  void _toggleFloorList() {
    setState(() {
      (_isFloorListVisible = !_isFloorListVisible);

      // Toggle the visibility
    });
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    double floorListitenHeight = 50;
    double baseHeight = 87;
    double orderListexpandedHeight =
        _isOrderListVisible ? 2 * 190 + floorListitenHeight : 0;
    double expandedHeight = _isFloorListVisible ? (1 * floorListitenHeight) : 0;

    bool _showDeliveryButton = widget.showDeliveryButton;
    bool _showFloorToggleButton = widget.showFloorToggleButton;
    return SizedBox(
      height: baseHeight + expandedHeight + orderListexpandedHeight,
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
                                'assets/icons/water_bottle.png',
                                color: whiteFFFF,
                                scale: 3,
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
                                      backgroundColor:
                                          widget.sharetoDrivebuttonColor ??
                                              whiteFFFF,
                                      borderRadius: 10,
                                      fontSize: 15,
                                      height: 31,
                                      width: 130,
                                      scale: 4,
                                      iconColor:
                                          widget.sharetoDrivebuttonIconColor ??
                                              blue3F9D,
                                      labelColor:
                                          widget.sharetoDrivebuttontextColor ??
                                              blue3F9D,
                                      image:
                                          "assets/icons/shareDeliverIcon (2).png",
                                      label: widget.sharetoDrivebuttonName ??
                                          'Share to Driver',
                                      onPressed: () {
                                        // Navigator.push(
                                        //     context,
                                        //     MaterialPageRoute(
                                        //       builder: (context) =>
                                        //           ShareToDriverScreen(addedByPhone: widget.addedByPhone,addedById: widget.addedById,addedByName: widget.addedByName,),
                                        //     ));
                                      },
                                    )
                                  : SizedBox.shrink(),
                              const SizedBox(width: 10),
                              _showFloorToggleButton
                                  ? FloorToggleButton(
                                      onToggle: _toggleFloorList,
                                      isVisible: _isFloorListVisible)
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
                  itemBuilder: (context, index) => SizedBox(
                        height: baseHeight + orderListexpandedHeight,
                        child: Column(
                          children: [
                            sizedBoxHT10,
                            Container(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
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
                                  const Icon(Icons.layers_outlined,
                                      color: blue3F9D),
                                  sizedBoxWT10,
                                  Text(
                                    "Floor 01",
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: blue3F9D),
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
                                    onToggle: _toggleOrderList,
                                    isVisible: _isOrderListVisible,
                                  )
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 14,
                            ),
                            if (_isOrderListVisible)
                              SizedBox(
                                height: orderListexpandedHeight,
                                child: OrderCardList_Cancel(addedByPhone: widget.addedByPhone,addedById: widget.addedById,addedByName: widget.addedByName,),
                              ),
                          ],
                        ),
                      ),
                  itemCount: 1), // Your FloorList widget
            ),
          if (_isOrderListVisible)
            SizedBox(
              height: orderListexpandedHeight,
              child: OrderCardList_Cancel(addedByPhone: widget.addedByPhone,addedById: widget.addedById,addedByName: widget.addedByName,),
            ),
        ],
      ),
    );
  }
}

class FloorToggleButtonCancel extends StatelessWidget {
  final bool isVisible; // Track the visibility of the floor list
  final VoidCallback onToggle; // Callback to toggle the floor list

  const FloorToggleButtonCancel(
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

class OrderToggleButtonCancel extends StatelessWidget {
  final bool isVisible;
  final VoidCallback onToggle;

  const OrderToggleButtonCancel(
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
