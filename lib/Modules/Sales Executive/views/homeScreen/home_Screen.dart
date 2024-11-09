import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Modules/Sales%20Executive/phoneOrder_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/enquiryButtonTab_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/informationScreen/information_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/phoneOrderScreen_salesExecutive.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/addButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/basicButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/calendarWidgets/calendarBox_Widget.dart';
import '../../../../Widgets/containerWidgets/homeContainer_Widget.dart';
//import '../../../Salesman/views/customerScreen/views/customerAddEnquiryScreen/salesDetailsScreen.dart';
import '../../salesDetails_Screen.dart';


class HomeScreenForSalesExecutive extends StatelessWidget {
  const HomeScreenForSalesExecutive({super.key});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return  Scaffold(
       backgroundColor: whiteF7F7,
       appBar:
       AppBar(
        backgroundColor:whiteFFFF,
        toolbarHeight:height/22,
       elevation: 0,
        leading:  const CircleAvatar(
          radius: 0.1,
          backgroundColor:whiteFFFF,
          child: CircleAvatar(
            radius: 15,
            backgroundColor:whiteFFFF,
            backgroundImage:AssetImage('assets/person.png') ,
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text_Widget(text: 'Muhammed Naushad Para...',
                fontSize: font14,
            color: blue3F9D,
            fontweight: wt600,),
            Text_Widget(text: '+971 2-8765432',
              fontSize: font14,
              color: grey5454,
              fontweight: wt600,),
          ],
        ),
        actions: [
          IconButton(
              onPressed: (){
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) =>const Information_Screen()),
                );

              },
              icon: const Icon(Icons.info_outline, color:blue3F9D,
              size:24 ,) ,),
        ],
      ),

      body:
      Column(
        children: [
          Container(
            height: height/18,
            width: width,
            color: whiteFFFF,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Consumer<MainProvider>(
                builder: (context,value,child) {
                  return ListView.builder(
                    itemCount: 4,
                   shrinkWrap: true,
                   scrollDirection: Axis.horizontal,
                   itemBuilder: (BuildContext context, int index) {
                     return Container(
                       margin: const EdgeInsets.symmetric(horizontal: 6),
                       padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 5),
                       decoration: BoxDecoration(
                         borderRadius: BorderRadius.circular(23),
                         color: greyF4F5,
                       ),
                       child:
                       Text_Widget(text: '108', fontSize: font14),
                     );
                   }
                  );
                }
              ),
            ),
          ),

          Container(
            height:height/16.86 ,
            width: width/1.03,
            margin: const EdgeInsets.symmetric(vertical: 16,horizontal: 15),
            decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(16),),
            child:
            Consumer<MainProvider>(
              builder: (context,value,child) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    BasicButton_Widget(
                        text: 'Enquiries',
                        text1: '15',
                        radius: 13,
                        backgroundColor: value.currentItem=='Enquiries'?blue3F9D:greyF3F3,
                        textColor:  value.currentItem=='Enquiries'?whiteFFFF:black0000,
                        onPressed: (){
                      value.updateString('Enquiries');

                    }),
                    BasicButton_Widget(
                        text: 'Sales',
                        text1: '4',
                        radius: 13,
                        backgroundColor: value.currentItem=='Sales'?blue3F9D:greyF3F3,
                        textColor:  value.currentItem=='Sales'?whiteFFFF:black0000 ,
                        onPressed: (){
                          value.updateString('Sales');

                        }),
                    BasicButton_Widget(
                        text:'Follow-Up',text1: '16',
                        radius: 13,
                        backgroundColor: value.currentItem=='Follow-Up'?blue3F9D:greyF3F3,
                        textColor:  value.currentItem=='Follow-Up'?whiteFFFF:black0000 ,
                        onPressed: (){
                          value.updateString('Follow-Up');

                        }),
                  ],
                );
              }
            ),
          ),


          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SearchBar_Widget(
                  length: width/1.3,
                ),
                const CalenderBox_Widget(
                  iconColor: blue3F9D,

                ),
              ],
            ),
          ),
          SizedBox(
            width: width/1.08,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  child: Row(
                    children: [
                      const Icon(Icons.corporate_fare_outlined,size: 12,color: black0000,),
                      sizedBoxWT3,
                      Text_Widget(text: 'Building', fontSize: font12,color: grey8181,),
                    ],
                  ),
                ),
                SizedBox(
                  child: Row(
                    children: [
                      const Image(image: AssetImage('assets/icons/stackIcon.png'),
                        width: 12,color: black0000,),
                      sizedBoxWT3,
                      Text_Widget(text: 'floor', fontSize: font12,color: grey8181,),
                    ],
                  ),
                ),
                SizedBox(
                  child: Row(
                    children: [
                      const Icon(Icons.circle,size: 12,color: greenCF08,),
                      sizedBoxWT3,
                      Text_Widget(text: 'New', fontSize: font12,color: grey8181,),

                    ],
                  ),
                ),
                SizedBox(child: Row(
                  children: [
                    const Icon(Icons.remove_circle,size: 12,color: red30000,),
                    sizedBoxWT3,
                    Text_Widget(text: 'DND', fontSize: font12,color: grey8181,),
                  ],
                )),
                sizedBoxWT10,
                IconTextButton_Widget(
                    image: 'assets/icons/order.png',
                    label: 'Phone Orders',
                    height: height/24.7,
                    width: width/2.9,
                    backgroundColor: blue8ED0,
                    onPressed: (){
                      Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) =>phoneOrdersScreen_salesExecutive()));
                    })

              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
                itemCount: 5,
                shrinkWrap: true,
                itemBuilder: (context, index) {
                    return  InkWell(
                        onTap: (){
                          Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) =>salesDetailsScreen()));
                        },

                        child: const HomeContainer_Widget());
                }
                 ),
          ),

        ],
      ) ,floatingActionButtonLocation: FloatingActionButtonLocation.miniEndFloat,
      floatingActionButton:
      Padding(
        padding: const EdgeInsets.only(bottom: 30,right: 14),
        child: AddButton_Widget(onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) =>EnquiryButtonTabScreen()),
          );

        },),
      ),

    );
  }
}
