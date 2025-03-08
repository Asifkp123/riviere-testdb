import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/views/vehicleStatusScreen/productionDistributionReport.dart';
import 'package:riviere/Modules/Sales%20Executive/views/vehicleStatusScreen/productionDistributionScreen.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/containerWidgets/bottleStatus_Widgets.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/Widgets/showBottomSheet/showBottomSheetSalesManager.dart';
import '../../Inventory_Screen.dart';

class VehicleStatusScreen extends StatelessWidget {
  VehicleStatusScreen({super.key});
  List<String> petbottlesName = [
    "220 ml x 1 Carton",
    "330 ml x 24 Pcs",
    "500 ml x 24 Pcs",
    "1.5 Ltr x 12 Pcs",
  ];
  List<double> petbottlesScale = [3.6, 3.4, 3.2, 3];
  List<String> petbottlesImg = [
    'assets/petBottles/220ml.png',
    'assets/petBottles/220ml.png',
    'assets/petBottles/220ml.png',
    'assets/petBottles/220ml.png',
  ];
  List<String> accessoriesName = [
    "Hot & Cool Dispenser",
    "Bottle Rak",
    "Mini Water Dispenser",
    "Manual Pump",
    "Tissue 1*5 150 double ply",
  ];
  List<String> accessoriesImg = [
    'assets/hot&Cool Dispenser.png',
    "assets/images/bottle rak.png",
    "assets/miniwaterdispenser.png",
    "assets/manual pump.png",
    "assets/Tissue.png"
  ];
  @override
  Widget build(BuildContext context) {
    CustomAlertDialogNewScreen.show(
      context: context,
      message: "This section will commence only after the successful completion of all tasks and functionalities related to the Store module, ensuring that all required processes are fully implemented and operational",
      buttonColor: violet3F9D,
      buttonText: "OK",
      onPressed: () {
        // Code to execute when the button is pressed
        print("User acknowledged the message");
      },
    );

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(13),
                margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: whiteFFFF,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text_Widget(
                      text: 'Daily Closing Status : ',
                      fontSize: font14,
                    ),
                    Text_Widget(
                      text: 'Pending',
                      color: orange9500,
                      fontSize: font14,
                      fontweight: wt600,
                    ),
                  ],
                ),
              ),
              Bottlestatus_Widget(
                  showDamagedSection: false,
                  title: '5 Gallon Bottles - 50',
                  filledCount: '30',
                  emptyCount: '20',
                  damagedCount: '0'),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text_Widget(
                  text: 'Pet Bottles',
                  fontSize: font14,
                  fontweight: wt600,
                ),
              ),
              ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: petbottlesImg.length,
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 10),
                        margin: const EdgeInsets.symmetric(vertical: 5),
                        width: width / 1.1,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: whiteFFFF,
                        ),
                        child: Row(
                          children: [
                            Container(
                                height: height / 19,
                                width: width / 8,
                                margin: const EdgeInsets.only(right: 10),
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: grey0D0D,
                                      blurRadius: 1,
                                      spreadRadius: 1,
                                    ),
                                  ],
                                  color: whiteFFFF,
                                ),
                                child: Image.asset(
                                  petbottlesImg[index],
                                  scale: petbottlesScale[index],
                                )),
                            Text_Widget(
                              text: petbottlesName[index],
                              fontSize: font14,
                            ),
                            const Spacer(),
                            Text_Widget(
                              text: '5',
                              fontSize: font16,
                              fontweight: wt600,
                            )
                          ],
                        ));
                  }),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text_Widget(
                  text: 'Accessories',
                  fontSize: font14,
                  fontweight: wt600,
                ),
              ),
              ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: accessoriesName.length,
                  shrinkWrap: true,
                  itemBuilder: (BuildContext context, int index) {
                    return Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 10),
                        margin: const EdgeInsets.symmetric(vertical: 5),
                        width: width / 1.1,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: whiteFFFF,
                        ),
                        child: Row(
                          children: [
                            Container(
                                height: height / 19,
                                width: width / 8,
                                margin: const EdgeInsets.only(right: 10),
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: const [
                                    BoxShadow(
                                      color: grey0D0D,
                                      blurRadius: 1,
                                      spreadRadius: 1,
                                    ),
                                  ],
                                  color: whiteFFFF,
                                ),
                                child: Image.asset(accessoriesImg[index])),
                            Text_Widget(
                              text: accessoriesName[index],
                              fontSize: font14,
                            ),
                            const Spacer(),
                            Text_Widget(
                              text: '1',
                              fontSize: font16,
                              fontweight: wt600,
                            )
                          ],
                        ));
                  }),
              SizedBox(
                height: 10,
              ),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => InventoryScreen()),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.only(left: 15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: blue8ED0,
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/icons/inventory_Icon.png',
                        scale: 2.5,
                      ),
                      sizedBoxWT10,
                      Text_Widget(
                        text: 'Inventory',
                        fontSize: font14,
                        fontweight: wt500,
                        color: whiteFFFF,
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () {
                          callNext(InventoryScreen(), context);
                        },
                        icon: Icon(Icons.navigate_next_outlined,
                            color: whiteFFFF, size: 17),
                      ),
                    ],
                  ),
                ),
              ),
              sizedBoxHT15,
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => ProductDistributionScreen()),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.only(left: 15),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: blueF3FF,
                      border: Border.all(
                        color: blue3F9D,
                      )),
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/icons/production_distribution.png',
                        scale: 4.5,
                        color: blue3F9D,
                      ),
                      sizedBoxWT10,
                      Text_Widget(
                        text: 'Product Distribution',
                        fontSize: font14,
                        fontweight: wt500,
                        color: blue3F9D,
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () {
                          callNext(ProductDistributionScreen(), context);
                        },
                        icon: Icon(Icons.navigate_next_outlined,
                            color: blue3F9D, size: 17),
                      ),
                    ],
                  ),
                ),
              ),
              sizedBoxHT15,
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => ProductionDistributionReport()),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.only(left: 15),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: blueF3FF,
                      border: Border.all(
                        color: blue3F9D,
                      )),
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/icons/production_distribution_report.png',
                        scale: 4.5,
                        color: blue3F9D,
                      ),
                      sizedBoxWT10,
                      Text_Widget(
                        text: 'Product Distribution Report',
                        fontSize: font14,
                        fontweight: wt500,
                        color: blue3F9D,
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () {
                          callNext(ProductionDistributionReport(), context);
                        },
                        icon: Icon(Icons.navigate_next_outlined,
                            color: blue3F9D, size: 17),
                      ),
                    ],
                  ),
                ),
              ),
              sizedBoxHT20,
            ],
          ),
        ),
      ),
    );
  }
}
