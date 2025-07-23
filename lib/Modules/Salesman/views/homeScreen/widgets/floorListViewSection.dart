import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/home_Screen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/orderCardLIst.dart';

class Floorlistviewsection extends StatefulWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   Floorlistviewsection({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  State<Floorlistviewsection> createState() => _FloorlistviewsectionState();
}

class _FloorlistviewsectionState extends State<Floorlistviewsection> {

  bool _isOrderListVisible = false;
  void _toggleOrderList() {
    setState(() {
      _isOrderListVisible = !_isOrderListVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    double baseHeight = 55;

    double orderListexpandedHeight =
        _isOrderListVisible ? 2 * 220 + baseHeight : 0;
    return Padding(
      padding: const EdgeInsets.only(
        top: 8.0,
      ),
      child: SizedBox(
        height: baseHeight + orderListexpandedHeight,
        child: Column(
          children: [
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
