
import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/AlertBoxes/AlertBox_ClosingCompleted.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../Widgets/containerWidgets/bottleStatus_Widgets.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Inventory ReportHome/inventory_reporthome.dart';
import 'Route_ForStoreManager.dart';


class RouteScreenStoreManager extends StatelessWidget {
  final String routeName;
  String addedById;
  String addedByName;
  String addedByPhone;

   RouteScreenStoreManager({super.key,required this.routeName, required this.addedByPhone,
    required this.addedById,
    required this.addedByName,});
  @override
  Widget build(BuildContext context) {

    final List<Map<String, dynamic>> items = [
      {"label": "5 Gallon Bottle", "count": 3},
      {"label": "330 ml", "count": 5},
    ];
    final List<Map<String, dynamic>> petBottlesData = [
      {
        "image": 'assets/petBottles/petBottle.png',
        "text": '220 ml x 1 Carton',
        "count": '80'
      },
      {
        "image": 'assets/petBottles/petBottle.png',
        "text": '330 ml x 24 Pcs',
        "count": '60'
      },
      {
        "image": 'assets/petBottles/petBottle.png',
        "text": '500 ml x 24 Pcs',
        "count": '40'
      },
      {
        "image": 'assets/petBottles/petBottle.png',
        "text": '1.5 Ltr x 12 Pcs',
        "count": '10'
      },
    ];
    final List<Map<String, dynamic>> accessoriesData = [
      {
        "image": 'assets/hot&Cool Dispenser.png',
        "text": 'Hot & Cool Dispenser',
        "count": '350'
      },
      {
        "image": 'assets/bottleRak.png',
        "text": 'Bottle Rak',
        "count": '20'
      },
      {
        "image": 'assets/icons/miniwaterdispenser.png',
        "text": 'Mini Water Dispenser',
        "count": '30'
      },
      {
        "image": 'assets/manual pump.png',
        "text": 'Manual Pump',
        "count": '15'
      },
      {
        "image": 'assets/Tissue.png',
        "text": 'Tissue 1*5 150 double ply',
        "count": '9'
      },

    ];

    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(title: ' $routeName',
          onBackPressed: (){
            back(context);
          },
          ),
      body:
      SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 4),
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: whiteFFFF,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text_Widget(text: 'Mohammed Noushad',
                      fontSize: font16,
                      fontweight: wt600,),
                    Text_Widget(text: '+91 2323 2432 78', fontSize: font12)
                  ],
                ),
              ),
              const Bottlestatus_Widget(showDamagedSection: true,
                  title: '5 Gallon Bottles - 50',
                  filledCount: '30',
                  emptyCount: '20',
                  damagedCount: '0'),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text_Widget(text: 'Pet Bottles',
                  fontSize: font14,
                  fontweight: wt600,),
              ),
              ListView.builder(
                  itemCount: petBottlesData.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    final petBottleItems = petBottlesData[index];
                    return Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 10),
                        margin: const EdgeInsets.symmetric(vertical: 5),
                        width: width / 1.1,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: whiteFFFF,
                        ),

                        child:
                        Row(
                          children: [
                            Container(
                              height:height/19,
                              width: width/8,
                              margin: const EdgeInsets.only(right: 10),
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: const [BoxShadow(
                                  color:grey0D0D,
                                  blurRadius:1,
                                  spreadRadius: 1,
                                ),] ,
                                color:whiteFFFF,
                              ),
                              child: Image.asset(petBottleItems['image'],fit: BoxFit.contain,)),
                            Text_Widget(text: petBottleItems['text'],
                              fontSize: font14,),
                            const Spacer(),
                            Text_Widget(text: petBottleItems['count'],
                              fontSize: font16,
                              fontweight: wt600,)
                          ],
                        )

                    );
                  }
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text_Widget(text: 'Accessories',
                  fontSize: font14,
                  fontweight: wt600,),
              ),
              ListView.builder(
                  itemCount: accessoriesData.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    final accessoriesItems = accessoriesData[index];
                    return InkWell(
                      onTap: (){
                        callNext(InventoryReport(), context);
                      },
                      child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 10),
                          margin: const EdgeInsets.symmetric(vertical: 5),
                          width: width / 1.1,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: whiteFFFF,
                          ),
                      
                          child:
                          Row(
                            children: [
                              Container(
                                height:height/19,
                                width: width/8,
                                margin: const EdgeInsets.only(right: 10),
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  boxShadow: const [BoxShadow(
                                    color:grey0D0D,
                                    blurRadius:1,
                                    spreadRadius: 1,
                                  ),] ,
                                  color:whiteFFFF,
                                ),
                                child:  Image.asset( accessoriesItems['image'],fit: BoxFit.contain,),),
                              Text_Widget(text: accessoriesItems['text'],
                                fontSize: font14,),
                              const Spacer(),
                              Text_Widget(text: accessoriesItems['count'],
                                fontSize: font16,
                                fontweight: wt600,)
                            ],
                          )
                      
                      ),
                    );
                  }
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  children: [
                    const Image(image: AssetImage('assets/icons/shortege_Icon.png'),width: 20,),
                    sizedBoxWT5,

                    Text_Widget(text: 'Shortage',
                      fontSize: font14,
                      fontweight: wt600,),
                  ],
                ),
              ),
              Container(
                width: width,
                padding: const EdgeInsets.all(10),
                margin: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: redFD0CA,
                ),
                child: Wrap(
                  spacing: 6.9,
                  children: items.map((item) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text_Widget(
                          fontSize: font14,
                          text: '${item["label"]}  ${item["count"]}',
                          fontweight: wt500,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: PrimaryButton_Widget(text: 'Daily Closing',width: width/1.1,
                    height: height/16,
                    onPressed: (){
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          // return AlertBox_ProcessCompleted();
                          return  AlertBox_ClosingCompleted(fromRouteScreen: true,addedByPhone:addedByPhone,addedById: addedById,addedByName: addedByName,);
                        },
                      );
                    }),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: SecondaryButton_Widget(text: 'Stock Transfer',width: width/1.1,
                    height:height/16,
                    onPressed: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) =>  Route_ForStoreManager(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,),));
                  // callNext(Route_ForStoreManager, context);
                    }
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
