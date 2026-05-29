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
                  return salesExPro.shiftedCustomerLoader?const Center(child: CircularProgressIndicator(color: blue3598,strokeWidth: 3,)):
                  salesExPro.shiftedLocationTasks.isEmpty?const Center(child:  Text('Shifted Customers is empty')):ListView.builder(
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
                                  IntrinsicWidth(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8),
                                      decoration: BoxDecoration(
                                        color: blueF3FF,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min, // Important!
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
                                            padding: const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                                            child: Text_Widget(
                                              text: items.customerCategory,
                                              fontSize: font11,
                                              color: blue3F9D,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  sizedBoxHT5,
                                  SizedBox(
                                    width: context.width/1.1,
                                    child: Text_Widget(
                                      text: items.customerName,
                                      fontSize: font15,
                                      color: Colors.black,
                                    ),
                                  ),
                                  sizedBoxHT5,
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: 'Previous Location : ',
                                        fontSize: font13,
                                        color: clr818181,
                                      ),
                                      SizedBox(
                                        width: context.width/2,
                                        child: Text_Widget(
                                          text: items.location,
                                          fontSize: font13,
                                          color: clr818181,
                                        ),
                                      ),
                                    ],
                                  ),
                                  sizedBoxHT5,
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: 'Shifted Location : ',
                                        fontSize: font13,
                                        color: clr818181,
                                      ),
                                      SizedBox(
                                        width: context.width/2,
                                        child: Text_Widget(
                                          text: items.shiftedLocation ?? '',
                                          fontSize: font13,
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
