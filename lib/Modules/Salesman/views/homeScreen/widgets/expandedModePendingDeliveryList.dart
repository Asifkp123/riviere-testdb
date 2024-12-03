import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/sales_details_screen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/floorListViewSection.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/orderCardLIst.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrdersList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/deliveryInfoCard_Widgets.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class ExpandedModePendingDeliveryList extends StatelessWidget {
  ExpandedModePendingDeliveryList({
    super.key,
  });
  List<String> customerType = ["Residence Customer", "Corporate Customer"];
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
                    locationName: "Building Name",
                    bottleCount: '100'),
                sizedBoxHT10,
                FloorCard(floorCount: '1', bottleCount: '60'),
                sizedBoxHT10,
                ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) => InkWell(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SalesDetailsScreen(),
                              ));
                        },
                        child: PendingOrderDetailCard2(
                            customerType: customerType[index])),
                    separatorBuilder: (context, index) => sizedBoxHT10,
                    itemCount: 2),
                sizedBoxHT10,
                sizedBoxHT10,
                FloorCard(floorCount: '2', bottleCount: '60'),
                sizedBoxHT10,
                InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SalesDetailsScreen(),
                          ));
                    },
                    child: const PendingOrderDetailCard2(
                      customerType: "Shop",
                    )),
                sizedBoxHT10,
                InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SalesDetailsScreen(),
                          ));
                    },
                    child: const PendingOrderDetailCard2(
                      customerType: "WatchMan",
                    )),
                sizedBoxHT10,
              ],
            ),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 5);
  }
}

class FloorCard extends StatelessWidget {
  const FloorCard(
      {super.key, required this.floorCount, required this.bottleCount});
  final String floorCount;
  final String bottleCount;

  @override
  Widget build(BuildContext context) {
    return Container(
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
            "Floor $floorCount",
            style: TextStyle(fontWeight: FontWeight.bold, color: blue3F9D),
          ),
          //sizedBoxWT20,
          const Spacer(),
          Image.asset(
            'assets/icons/waterBottleIcon.png',
            color: blue3F9D,
          ),
          const SizedBox(width: 5),
          Text(
            "Bottles $bottleCount",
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
    );
  }
}

class PendingOrderDetailCard2 extends StatelessWidget {
  const PendingOrderDetailCard2({super.key, required this.customerType});
  final String customerType;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                //  constraints: BoxConstraints(maxWidth: width/1.8,),
                decoration: BoxDecoration(
                  color: blueF3FF,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Icon(
                      CupertinoIcons.person,
                      color: blue3F9D,
                      size: 13,
                    ),
                    Padding(
                      padding:
                          const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                      child: Text_Widget(
                        text: customerType,
                        fontSize: font11,
                        color: blue3F9D,
                      ),
                    ),
                  ],
                ),
              ),
              Spacer(),
              Stack(
                children: [
                  const SizedBox(
                    width: 50,
                    child: Icon(
                      Icons.circle,
                      size: 14,
                      color: greenCF08,
                    ),
                  ),
                  const Positioned(
                    right: 9,
                    child: Icon(
                      Icons.remove_circle,
                      size: 14,
                      color: red30000,
                    ),
                  ),
                  Positioned(
                    right: 1,
                    top: 1,
                    child: CircleAvatar(
                      radius: 5.9,
                      backgroundColor: yellowD200,
                      child: Center(
                        child: Image.asset(
                          'assets/icons/markVacation_Img.png',
                          color: whiteFFFF,
                          scale: 8,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.corporate_fare_outlined,
                    color: black0000,
                    size: 24,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Text_Widget(
                      text: 'Demo Building Name',
                      fontSize: font14,
                      fontweight: wt500,
                    ),
                  )
                ],
              ),
              Spacer(),
            ],
          ),
          CustomerCardWidget()
        ],
      ),
    );
  }
}
