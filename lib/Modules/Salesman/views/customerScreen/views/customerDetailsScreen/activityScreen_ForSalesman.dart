import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/calendarTextfield_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Sales Executive/models/customerDetailsModel.dart';
import 'customerDetailsScreen_ForSalesman.dart';

class ActivityScreenForSalesman extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   ActivityScreenForSalesman({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Activity',
        onBackPressed: (){
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) =>CustomerDetailsScreenForSalesman(customerData: CustomerDetailsModel.dummy(), addedById: addedById, addedByName: addedByName, addedByPhone: addedByPhone,)),
          );
        },
        height: height/12.7,),

      body:
      SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    padding: const EdgeInsets.only(left: 12,top: 2),
                    height:height/17.5,
                    width: width/2.2,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color:whiteFFFF,
                    ),
        
                    child: CalendarTextfield_Widget(
                      label: 'From Date',
                      iconColor: black0000,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.only(left: 12,top: 2),
                    height:height/17.5,
                    width: width/2.2,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color:whiteFFFF,
                    ),
        
                    child: CalendarTextfield_Widget(
                      label: 'To Date',
                      iconColor: black0000,
                    ),
                  )
        
                ],
              ),
            ),
            ListView.builder(
                itemCount: 6,
                shrinkWrap: true,
                itemBuilder: (BuildContext context, int index) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 15, horizontal: 17),
                    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                    width: width / 1.1,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
        
                    child:
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(text: 'Dissatisfied with delivery time',
                          fontSize: font14,
                          fontweight: wt500,),
                        Row(
                          children: [
                            Text_Widget(text: '06-07-2024',
                              fontSize: font14,
                              fontweight: wt500,
                              color: grey5454,),
                            sizedBoxWT10,
                            Text_Widget(text: '04:37 PM',
                              fontSize: font14,
                              fontweight: wt500,
                              color: grey5454,),
                          ],
                        ),
                      ],
                    ),
        
                  );
                }
            ),
        
          ],
        ),
      )
      ,

    );
  }
}
