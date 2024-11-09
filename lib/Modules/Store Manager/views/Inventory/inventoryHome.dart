import 'package:flutter/material.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/driverAppbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/Inventory_Screen.dart';

class InventoryHome extends StatelessWidget {
  const InventoryHome({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: DriverAppBarWidget(title: 'Store Operator', subtitle: 'Abu Dhabi', height: height/13,),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 20),
        child: Column(
          children: [
            Container(
             padding: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: blue8ED0,
              ),

              child:
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                    decoration: const BoxDecoration(
                        image: DecorationImage(
                          image:  AssetImage('assets/icons/inventory_Icon.png'),
                          fit:BoxFit.cover,
                        )
                    ),
                  ),
                  sizedBoxWT10,

                  Text_Widget(text: 'Inventory Report',
                    fontSize: font14,
                    fontweight: wt500,
                    color: whiteFFFF,),
                  const Spacer(),
                  IconButton(
                    onPressed: () {
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(builder: (context) =>InventoryScreen()),
                      // );
                    },
                    icon: const Icon(Icons.navigate_next_outlined, color: whiteFFFF,size: 15),
                  ),

                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
