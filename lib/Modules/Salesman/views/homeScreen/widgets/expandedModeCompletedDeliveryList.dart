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
import 'package:riviere/Modules/Salesman/widgets/completedSalesDetails.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class ExpandedModeCompletedDeliveryList extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  ExpandedModeCompletedDeliveryList({
    super.key,
    required this.addedById,required this.addedByName,required this.addedByPhone
  });
  final List<String> demoImage = [
    'assets/icons/person.png',
    'assets/icons/corporate.png',
  ];
  final List<String> demoImage2 = [
    'assets/icons/shop.png',
    'assets/icons/watchman.png',
  ];
  List<String> customerType = ["Residence Customer", "Corporate Customer"];
  List<String> customerType2 = ["Shop", "WatchMan"];
  final List<String> buildingNames = [
    'Building Name 1',
    'Building Name 2',
    'Building Name 3',
    'Building Name 4',
    'Building Name 5',
  ];
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        shrinkWrap: true,
        physics: NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) => Column(
              children: [
                DeliveryInfoCardWidgets(
                    showFloorToggleButton: false,
                    showDeliveryButton: false,
                    locationName: buildingNames[index],
                    bottleCount: '100',
                  addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,
                ),
                sizedBoxHT10,
                FloorCard(floorCount: "1", bottleCount: "50"),
                sizedBoxHT10,
                ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) => InkWell(
                        onTap: () {
                          // Navigator.push(
                          //     context,
                          //     MaterialPageRoute(
                          //       builder: (context) =>
                          //           CompletedSalesDetailsScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,),
                          //     ));
                        },
                        child: CompletedOrderDetailCard2(
                            image: demoImage[index],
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
                          // Navigator.push(
                          //     context,
                          //     MaterialPageRoute(
                          //       builder: (context) =>
                          //           CompletedSalesDetailsScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,),
                          //     ));
                        },
                        child: CompletedOrderDetailCard2(
                            image: demoImage2[index],
                            customerType: customerType2[index])),
                    separatorBuilder: (context, index) => sizedBoxHT10,
                    itemCount: 2),
              ],
            ),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 5);
  }
}

class CompletedOrderDetailCard2 extends StatelessWidget {
  const CompletedOrderDetailCard2(
      {super.key, required this.customerType, required this.image});
  final String customerType;
  final String image;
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
                    Image.asset(
                      image,
                      scale: 2.5,
                      color: blue3F9D,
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
