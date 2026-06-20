import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerDetailsScreen/customerDetailsScreen_ForSalesman.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/deliveryInfoCard_Widgets.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/expandedModePendingDeliveryList.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/saleCancelPage.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Sales Executive/models/customerDetailsModel.dart';

class ExpandedModeCancelDeliveryList extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  ExpandedModeCancelDeliveryList(
      {super.key,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone});
  List<String> customerType = ["Residence Customer", "Corporate Customer"];
  List<String> customerType2 = ["Shop", "WatchMan"];
  final List<String> demoImage = [
    'assets/icons/person.png',
    'assets/icons/corporate.png',
  ];
  final List<String> demoImage2 = [
    'assets/icons/shop.png',
    'assets/icons/watchman.png',
  ];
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
                  addedByPhone: addedByPhone,
                  addedById: addedById,
                  addedByName: addedByName,
                ),
                sizedBoxHT10,
                FloorCard(floorCount: "1", bottleCount: "60"),
                sizedBoxHT10,
                ListView.separated(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) => InkWell(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      CancelSalesDetailsScreen(
                                    addedByPhone: addedByPhone,
                                    addedById: addedById,
                                    addedByName: addedByName,
                                  ),
                                ));
                          },
                          child: CancelledOrderDetailCard2(
                            image: demoImage[index],
                            customerType: customerType[index],
                          ),
                        ),
                    separatorBuilder: (context, index) => sizedBoxHT10,
                    itemCount: 2),
                sizedBoxHT10,
                FloorCard(floorCount: "1", bottleCount: "60"),
                sizedBoxHT10,
                ListView.separated(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) => InkWell(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      CustomerDetailsScreenForSalesman(
                                    customerData: CustomerDetailsModel.dummy(),
                                    addedByName: addedByName,
                                    addedById: addedById,
                                    addedByPhone: addedByPhone,
                                    fromWhere: '',
                                  ),
                                ));
                          },
                          child: CancelledOrderDetailCard2(
                            customerType: customerType2[index],
                            image: demoImage2[index],
                          ),
                        ),
                    separatorBuilder: (context, index) => sizedBoxHT10,
                    itemCount: 2),
              ],
            ),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: 3);
  }
}

class CancelledOrderDetailCard2 extends StatelessWidget {
  const CancelledOrderDetailCard2(
      {super.key, required this.customerType, required this.image});
  final String customerType;
  final String image;
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      width: width / 1.08,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: Text_Widget(
              text: "Cancelled Reason",
              fontSize: 9,
              fontweight: FontWeight.w400,
              color: grey5454,
            ),
          ),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text_Widget(
              text: "The product failed quality check before dispatch",
              fontSize: 9,
              fontweight: FontWeight.w400,
              color: redF0303,
            ),
          ),
          sizedBoxHT5,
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
              const Stack(
                children: [
                  SizedBox(
                    width: 30,
                    child: Icon(
                      Icons.circle,
                      size: 14,
                      color: greenCF08,
                    ),
                  ),
                  Positioned(
                    right: 0,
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
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
            ],
          ),
          CustomerCardWidget()
        ],
      ),
    );
  }
}
