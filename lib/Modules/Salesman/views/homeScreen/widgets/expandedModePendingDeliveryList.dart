import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/sales_details_screen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/floorListViewSection.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/orderCardLIst.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrdersList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/deliveryInfoCard_Widgets.dart';

class ExpandedModePendingDeliveryList extends StatelessWidget {
  const ExpandedModePendingDeliveryList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) => Column(
              children: [
                const DeliveryInfoCardWidgets(
                    showFloorToggleButton: false,
                    showDeliveryButton: true,
                    locationName: "name",
                    bottleCount: '100'),
                sizedBoxHT10,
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
                      const Text(
                        '1',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: blue3F9D),
                      ),
                      //sizedBoxWT20,
                      const Spacer(),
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
                      //Spacer(),
                      // InkWell(
                      //     onTap: () {},
                      //     child: Icon(Icons.expand_more_outlined,
                      //         color: blue3F9D)),
                      // OrderToggleButton(
                      //     isVisible: _isOrderListVisible,
                      //     onToggle: _toggleOrderList)
                    ],
                  ),
                ),
                sizedBoxHT10,
                InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SalesDetailsScreen(),
                          ));
                    },
                    child: const PendingOrderDetailCard())
              ],
            ),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 3);
  }
}
