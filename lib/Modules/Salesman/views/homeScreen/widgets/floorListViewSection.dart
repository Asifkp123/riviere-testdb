import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/home_Screen.dart';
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
      _isOrderListVisible = !_isOrderListVisible; 
    });
  }

  // @override
  final List<String> floors = ["Floor 01", "Floor 02", "Floor 03"];

  @override
  Widget build(BuildContext context) {
    double baseHeight = 50.0;
    
    double floorItemHeight = 200.0; 
    double expandedHeight = _isOrderListVisible
        ? FloorList().length * floorItemHeight
        : 0; 
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: widget.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(top: 10.0),
          child: SizedBox(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  height: 35,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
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
                        floors[index],
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, color: blue3F9D),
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
                      // InkWell(onTap:(){},
                      //     child: Icon(Icons.expand_more_outlined, color: blue3F9D)),
                      OrderToggleButton(
                          isVisible: _isOrderListVisible,
                          onToggle: _toggleOrderList)
                    ],
                  ),
                ),
                if (_isOrderListVisible)
                  SizedBox(
                    height:
                        expandedHeight, 
                    child: OrderCardList(), 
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
            isVisible
                ? Icons.keyboard_arrow_up
                : Icons.keyboard_arrow_down, 
            color: blue3F9D,
            size: 30,
          ),
        ),
      ),
    );
  }
}
