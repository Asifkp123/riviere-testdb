import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/Store%20Operator/stockTransfer1_ForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/stockTransfer3_ForStoreOperator.dart';
import 'package:riviere/Modules/Store%20Operator/views/stockTransferScreen/stockTransferApproved.dart';
import 'package:riviere/Modules/Store%20Operator/views/stockTransferScreen/stockTransterScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/AccessoriesWidget.dart';
import '../../../../../../Widgets/containerWidgets/bottleStatus_Widgets.dart';
import '../../../../../../Widgets/petBottlesWidget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Store Manager/views/navBar_storeOparator/navBar_StoreManager.dart';
import '../../../../Route_ForStoreOperator.dart';
import '../../../navBar_StoreOperator/navBar_storeOperator.dart';
import '../../routeHomeScreen_storeOperator.dart';

class RouteScreen_StoreOperator extends StatelessWidget {
  const RouteScreen_StoreOperator({super.key});
  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {"label": "5 Gallon Bottle", "count": 3},
      {"label": "Dispenser", "count": 1},
      {"label": "330 ml", "count": 5},
    ];
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
          title: 'Route',
          onBackPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => NavBar_storeOparator()),
            );
          },
          height: height / 12.7),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: whiteFFFF,
                ),
                child: Text_Widget(
                  text: 'Route -105',
                  fontSize: font16,
                  fontweight: wt600,
                ),
              ),
              sizedBoxHT10,
              Bottlestatus_Widget(
                  title: '5 Gallon Bottles - 100',
                  filledCount: '60',
                  emptyCount: '27',
                  damagedCount: '13'),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text_Widget(
                  text: 'Pet Bottles',
                  fontSize: font14,
                  fontweight: wt600,
                ),
              ),
              PetBottlesWidget(),
              Text_Widget(
                text: 'Accessories',
                fontSize: font14,
                fontweight: wt600,
              ),
              sizedBoxHT16,
              AccessoriesWidget(),
              Row(
                children: [
                  Image(
                    image: AssetImage('assets/icons/shortege_Icon.png'),
                    width: 20,
                  ),
                  sizedBoxWT5,
                  Text_Widget(
                    text: 'Shortage',
                    fontSize: font14,
                    fontweight: wt600,
                  ),
                ],
              ),
              Container(
                width: width,
                height: height/13.5,
                padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: redFD0CA,
                ),
                child: Wrap(
                  spacing: 6.5, // Horizontal spacing between containers
                  children: items.map((item) {
                    return Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text_Widget(
                        fontSize: font14,
                        text: '${item["label"]}  ${item["count"]}',
                        fontweight: wt500,
                      ),
                    );
                  }).toList(),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: PrimaryButton_Widget(
                    text: 'Daily Closing',
                    width: width / 1.1,
                    height: height / 16,
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                             backgroundColor: whiteFFFF,
                            title: Text_Widget(text: 'Stock Transfer', fontSize: font16,fontweight: wt500,),
                            content: Text_Widget(text: 'Do you Want to Transfer Stock Now?', fontSize: font12,fontweight: wt400),
                            actions: [
                              InkWell(
                                onTap: () {
                                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>NavBar_storeOparator()));
                                },
                                child: Container(
                                  height: height/23,
                                  width: width/5,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: greyF4F4,
                                  ),
                                  child: Center(child: Text_Widget(text: "Cancel", fontSize: font14,fontweight: wt600,color: black1111,)),
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>Route_ForStoreOperator()));
                                },
                                child: Container(
                                  height: height/23,
                                  width: width/5,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: blue3F9D,
                                  ),
                                  child: Center(child: Text_Widget(text: "Transfer", fontSize: font14,fontweight: wt600,color: whiteFFFF,)),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    }
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: SecondaryButton_Widget(
                    text: 'Stock Transfer',
                    width: width / 1.1,
                    height: height / 16,
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                stockTransfer3_ForStoreOperator(),
                          ));
                    }),
              ),
              sizedBoxHT20,
            ],
          ),
        ),
      ),
    );
  }
}
