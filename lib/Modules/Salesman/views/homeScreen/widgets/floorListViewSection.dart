import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/home_Screen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/orderCardLIst.dart';
import 'package:riviere/Widgets/deliveryInfoCard_Widgets.dart';

class FloorList extends StatefulWidget {
  FloorList({
    super.key,
  });
  var length = 3;

  @override
  State<FloorList> createState() => _FloorListState();
}

class _FloorListState extends State<FloorList> {
  bool _isOrderListVisible = false;

  void _toggleOrderList() {
    setState(() {
      _isOrderListVisible = !_isOrderListVisible; // Toggle the visibility
    });
  }

  // @override
  final List<String> floors = ["Floor 01", "Floor 02", "Floor 03"];

  @override
  Widget build(BuildContext context) {
    double baseHeight = 50.0;
    // Calculate height based on the number of floors
    double floorItemHeight = 200.0; // Height for each floor item
    double expandedHeight = _isOrderListVisible
        ? FloorList().length * floorItemHeight
        : 0; // Total height for floors
    return ListView.builder(
      physics: NeverScrollableScrollPhysics(),
      itemCount: widget.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(top: 10.0),
          child: SizedBox(
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  height: 35,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.2),
                        spreadRadius: 2,
                        blurRadius: 13.5,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.layers_outlined, color: blue3F9D),
                      sizedBoxWT10,
                      Text(
                        floors[index],
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: blue3F9D),
                      ),
                      sizedBoxWT20,
                      Image.asset(
                        'assets/icons/waterBottleIcon.png',
                        color: blue3F9D,
                      ),
                      SizedBox(width: 5),
                      Text(
                        '60',
                        style: TextStyle(
                          color: blue3F9D,
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                      Spacer(),
                      // InkWell(onTap:(){},
                      //     child: Icon(Icons.expand_more_outlined, color: blue3F9D)),
                      OrderToggleButton(
                          isVisible: _isOrderListVisible,
                          onToggle: _toggleOrderList)
                    ],
                  ),
                ),
                if (_isOrderListVisible) // Show the FloorList if visible
                  Container(
                    height:
                        expandedHeight, // Set a height for the FloorList container
                    child: OrderCardList(), // Your FloorList widget
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class OrderToggleButton extends StatelessWidget {
  final bool isVisible; // Track the visibility of the floor list
  final VoidCallback onToggle; // Callback to toggle the floor list

  const OrderToggleButton(
      {Key? key, required this.isVisible, required this.onToggle})
      : super(key: key);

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
