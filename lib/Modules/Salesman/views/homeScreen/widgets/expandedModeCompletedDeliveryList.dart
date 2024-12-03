import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/sales_details_screen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/completedOrderDetailCard.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/deliveryInfoCard_Widgets.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/expandedModePendingDeliveryList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/pendingOrderDetailCard.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class ExpandedModeCompletedDeliveryList extends StatelessWidget {
  ExpandedModeCompletedDeliveryList({
    super.key,
  });
  List<String> customerType = ["Residence Customer", "Corporate Customer"];
  List<String> customerType2 = ["Shop", "WatchMan"];
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) => Column(
              children: [
                DeliveryInfoCardWidgets(
                    showFloorToggleButton: false,
                    showDeliveryButton: true,
                    locationName: "Building Name",
                    bottleCount: '100'),
                sizedBoxHT10,
                FloorCard(floorCount: "1", bottleCount: "50"),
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
                        child: CompletedOrderDetailCard2(
                            customerType: customerType[index])),
                    separatorBuilder: (context, index) => sizedBoxHT10,
                    itemCount: 2),
                sizedBoxHT10,
                FloorCard(floorCount: "2", bottleCount: "50"),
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
                        child: CompletedOrderDetailCard2(
                            customerType: customerType2[index])),
                    separatorBuilder: (context, index) => sizedBoxHT10,
                    itemCount: 2),
                    
              ],
            ),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 3);
  }
}

class CompletedOrderDetailCard2 extends StatelessWidget {
  const CompletedOrderDetailCard2({super.key, required this.customerType});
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
                    width: 40,
                    child: Icon(
                      Icons.circle,
                      size: 14,
                      color: greenCF08,
                    ),
                  ),
                  const Positioned(
                    right: 3,
                    child: Icon(
                      Icons.remove_circle,
                      size: 14,
                      color: red30000,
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
