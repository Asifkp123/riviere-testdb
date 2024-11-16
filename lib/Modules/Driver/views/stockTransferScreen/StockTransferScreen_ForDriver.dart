
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/appbarWidgets/driverAppbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButtonWithIcon_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Transfer.dart';
import 'StockTransferApprovedScreen_ForDriver.dart';
import 'StockTransferPendingScreen_ForDriver.dart';

class StockTransferScreenForDriver extends StatelessWidget {
  const StockTransferScreenForDriver({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      // appBar:
      //     DriverAppBarWidget
      //       (title: 'Muhammed Naushad Para...',
      //         subtitle: '+971 2-8765432',
      //         height: height/13),

      body:
      SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 10),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SearchBar_Widget(
                    length: width/1.7,
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => Transfer(),));
                    },
                    child: PrimaryButtonWithIcon_Widget(
                      onPressed: (){},
                      text: 'Transfer',
                    ),
                  )
                ],
              ),
            ),
            Consumer<MainProvider>(
                builder: (context,value,child) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32,vertical: 8.0),
                    child: Row(
                      children: [
                        Column(
                          children: [
                            InkWell(
                              child: Text_Widget(text: 'Pending',
                                fontSize:value.currentItem=='Pending'?font22:font14,
                                fontweight: wt500,),
                              onTap: (){
                                value.updateString('Pending');
                              },
                            ),
                            if(value.currentItem=='Pending')
                              Container(
                                margin: const EdgeInsets.only(top: 4),
                                height: 3,
                                width: 90,
                                color: blue8ED0,

                              ),
                          ],
                        ),
                        sizedBoxWT20,
                        Column(
                          children: [
                            InkWell(
                              child: Text_Widget(text: 'Approved',
                                  fontweight: wt500,
                                  fontSize: value.currentItem=='Approved'?font22:font14),
                              onTap: (){
                                value.updateString('Approved');
                              },
                            ),
                            if(value.currentItem=='Approved')
                              Container(
                                margin: const EdgeInsets.only(top: 4),
                                height: 3,
                                width: 110,
                                color: blue8ED0,

                              ),
                          ],
                        ),
                      ],
                    ),
                  );
                }
            ),
            sizedBoxHT20,
            Consumer<MainProvider>(
                builder: (context,value,child) {
                  return value.currentItem=='Pending'?
                  StockTransferPendingScreenForDriver():
                  StockTransferApprovedScreenForDriver();

                }),
          ],
        ),
      ),



    );
  }
}
