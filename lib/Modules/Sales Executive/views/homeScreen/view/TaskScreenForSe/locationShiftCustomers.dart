import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';

class LocationShiftCustomers extends StatelessWidget {
  const LocationShiftCustomers({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Location Shifted Customers ',
        fontSize: font16,
        fontWeight: wt600,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
        body: SafeArea(
      child: Column(
        children: [
          Expanded(
            child: Consumer<SalesManProvider>(
                builder: (context4,salesExPro,child) {
                  return salesExPro.shiftedLocationTasks.isEmpty?const Center(child:  Text('Cancelled Deliveries is empty')):ListView.builder(
                      shrinkWrap: true,
                      physics: ScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 15),
                      itemCount: salesExPro.shiftedLocationTasks.length,
                      itemBuilder: (BuildContext context,int index){
                        var items=salesExPro.shiftedLocationTasks[index];
                        return   Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: clFFFFFF,
                                borderRadius: BorderRadius.circular(13),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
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
                                            Padding(
                                              padding: const EdgeInsets.symmetric(vertical: 3),
                                              child: items.customerCategory == 'Residence Customer'
                                                  ? const ImageIcon(
                                                AssetImage('assets/icons/person.png'),
                                                color: blue3F9D,
                                                size: 13,
                                              )
                                                  : items.customerCategory == 'Corporate Customer'
                                                  ? const ImageIcon(
                                                AssetImage('assets/icons/corporate.png'),
                                                color: blue3F9D,
                                                size: 13,
                                              )
                                                  : items.customerCategory == 'Shop'
                                                  ? const ImageIcon(
                                                AssetImage('assets/icons/shop.png'),
                                                color: blue3F9D,
                                                size: 13,
                                              )
                                                  : const ImageIcon(
                                                AssetImage('assets/icons/watchman.png'),
                                                color: blue3F9D,
                                                size: 13,
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                              const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                                              child: Text_Widget(
                                                text: items.customerCategory,
                                                fontSize: font11,
                                                color: blue3F9D,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                  sizedBoxHT10,
                                  Text_Widget(
                                    text: items.customerName,
                                    fontSize: font14,
                                    color: Colors.black,
                                  ),
                                  sizedBoxHT10,
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: 'Previous Location : ',
                                        fontSize: font12,
                                        color: clr818181,
                                      ),
                                      SizedBox(
                                        width: context.width/1.8,
                                        child: Text_Widget(
                                          text: items.location,
                                          fontSize: font12,
                                          color: clr818181,
                                        ),
                                      ),
                                    ],
                                  ),
                                  sizedBoxHT10,
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: 'Shift Location : ',
                                        fontSize: font12,
                                        color: clr818181,
                                      ),
                                      SizedBox(
                                        width: context.width/1.8,
                                        child: Text_Widget(
                                          text: items.shiftedLocation!,
                                          fontSize: font12,
                                          color: clr818181,
                                        ),
                                      ),
                                    ],
                                  ),


                                ],
                              ),
                            ),
                          );

                      });
                }
            ),
          ),
        ],
      ),
    ));
  }
}
