import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/containerWidgets/stockTransferContainer_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../stockTransferScreen/view/StockTrandfer_StoreManager.dart';
import '../Add Store Operator/add_storeOperators.dart';

// ignore: camel_case_types
class storeOperatorDetail_storeManager extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   storeOperatorDetail_storeManager({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});


  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
          title: 'Store Operator',
          height: height/12.7),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
           children: [
             Container(
                 padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                 decoration: BoxDecoration(
                   color: whiteFFFF,
                   borderRadius: BorderRadius.circular(12),
                 ),
                 child:Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Container(
                       height: 80,
                       width: 80,
                       decoration: BoxDecoration(
                         color: const Color(0xff26008ED0),
                         borderRadius: BorderRadius.circular(12),
                         image: const DecorationImage(
                           image: AssetImage("assets/images/personimg.png"),
                           fit: BoxFit.cover,
                         ),
                       ),
                     ),
                     const SizedBox(width: 10),
                     Expanded(  // Wrap Column in Expanded
                       child: Column(
                         crossAxisAlignment: CrossAxisAlignment.start,
                         children: [
                           Text_Widget(
                             text: 'Ahsan Abdullah',
                             fontSize: font14,
                             fontweight: FontWeight.w500,
                           ),
                           RichText(
                             text: TextSpan(
                               children: [
                                 TextSpan(
                                   text: 'EMP ID ',
                                   style: TextStyle(
                                     fontSize: font10,
                                     fontWeight: FontWeight.w400,
                                     color: grey5454,
                                   ),
                                 ),
                                 TextSpan(
                                   text: '1030',
                                   style: TextStyle(
                                     fontSize: font12,
                                     fontWeight: FontWeight.w600,
                                     color: blue8ED0,
                                   ),
                                 ),
                               ],
                             ),
                           ),
                           const SizedBox(height: 4),
                           Text_Widget(text: '055 7483347', fontSize: font10, fontweight: FontWeight.w400, color: grey5454,),
                           const SizedBox(height: 4),
                           Text_Widget(
                             text: 'EID 784 9876 1234567 1',
                             fontSize: font10,
                             fontweight: FontWeight.w400,
                           ),
                         ],
                       ),
                     ),
                     // Remaining children
                     Column(
                       crossAxisAlignment: CrossAxisAlignment.end,
                       children: [
                         InkWell(
                           onTap: (){
                             callNext( AddStoreOperators(from:  'Edit',addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,), context);
                           },
                           child: Container(
                             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                             decoration: BoxDecoration(
                               shape: BoxShape.circle,
                              border: Border.all(color: blue3F9D)
                             ),
                             child: const Icon(Icons.edit, color: blue3F9D,size: 17,),
                           ),
                         ),
                         const SizedBox(height: 20,),
          
                       ],
                     ),
                   ],
                 )
          
             ),
             Padding(
               padding: const EdgeInsets.symmetric(vertical: 16),
               child: Align(
                 alignment: Alignment.centerLeft,
                 child: Text_Widget(text: 'Stock Transfers',
                     fontSize:font14,
                 fontweight: wt500,),
               ),
             ),
             Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: [
                 Container(
                   padding: const EdgeInsets.only(left: 10,top: 2),
                   //height:height/17.5,
                   width: width/2.3,
                   decoration: BoxDecoration(
                     borderRadius: BorderRadius.circular(14),
                     color:whiteFFFF,
                   ),
          
                   child: const LeftCalendarTextFieldWidget(
                     label: 'From Date',
                     iconColor: black0000,
                   ),
                 ),
                 Container(
                   padding: const EdgeInsets.only(left: 10,top: 2),
                  // height:height/17.5,
                   width: width/2.3,
                   decoration: BoxDecoration(
                     borderRadius: BorderRadius.circular(14),
                     color:whiteFFFF,
                   ),
          
                   child: const LeftCalendarTextFieldWidget(
                     label: 'To Date',
                     iconColor: black0000,
                   ),
                 )
          
               ],
             ),
             Padding(
               padding: const EdgeInsets.symmetric(vertical: 14),
               child: Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   Container(
                     padding: const EdgeInsets.only(left: 10,top: 2),
                     //height:height/17.5,
                     width: width/2.3,
                     decoration: BoxDecoration(
                       borderRadius: BorderRadius.circular(14),
                       color:whiteFFFF,
                     ),

                     child: const DropDownButton_Widget(label: 'Select Route',
                         items: ['A','B','C','D'])
                   ),
                   Container(
                     padding: const EdgeInsets.only(left: 10,top: 2),
                     // height:height/17.5,
                     width: width/2.3,
                     decoration: BoxDecoration(
                       borderRadius: BorderRadius.circular(14),
                       color:whiteFFFF,
                     ),

                     child: const DropDownButton_Widget(label: 'Select Product',
                         items: ['A','B','C','D'])
                   )
                 ],
               ),
             ),

             IconTextButton_Widget(
                 image: 'assets/icons/search_Icon.png',
                 label: 'Search',
                 backgroundColor: blue3F9D,
                 width: width,
                 borderRadius: 8,
                 onPressed: (){}),
             sizedBoxHT5,
             Padding(
               padding: const EdgeInsets.symmetric(vertical: 16),
               child: Container(
                 padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                 decoration:  BoxDecoration(
                   borderRadius: BorderRadius.circular(8),
                   image: const DecorationImage(image: AssetImage('assets/images/routesBG.png'),fit: BoxFit.cover),
                   color: Colors.white,
                 ),
                 child: Row(
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         Text_Widget(text: "Total Routes", fontSize: font14,fontweight: FontWeight.w500,),
                         const SizedBox(height: 2,),
                         Text_Widget(text: "Closed", fontSize: font14,color: greenB315,fontweight: FontWeight.w500,),
                         const SizedBox(height: 2,),
                         Text_Widget(text: "Pending", fontSize: font14,color: orange9500,fontweight: FontWeight.w500,),

                       ],
                     ),
                     Column(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         Text_Widget(text: "62", fontSize: font14,fontweight: FontWeight.w500,),
                         const SizedBox(height: 2,),
                         Text_Widget(text: "40", fontSize: font14,color: greenB315,fontweight: FontWeight.w500,),
                         const SizedBox(height: 2,),
                         Text_Widget(text: "22", fontSize: font14,color: orange9500,fontweight: FontWeight.w500,),
                       ],
                     )
                   ],
                 ),
               ),
             ),
             ListView.builder(
                 itemCount: 2,
                 shrinkWrap: true,
                 physics: const NeverScrollableScrollPhysics(),
                 itemBuilder: (BuildContext context, int index) {
                   return Container(
                     padding: const EdgeInsets.symmetric(vertical: 16,horizontal: 8),
                     margin: const EdgeInsets.symmetric(vertical: 8),
                     decoration: BoxDecoration(
                       color: whiteFFFF,
                       borderRadius: BorderRadius.circular(16),
                       boxShadow: [
                         BoxShadow(
                           color:grey.withOpacity(0.1),
                           spreadRadius: 0.8,
                           blurRadius: 1.8,
                           offset: const Offset(0, 1),
                         ),
                       ],
                     ),
                     child: Column(
                       children: [
                         Row(
                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                           children: [
                             SizedBox(
                               child: Column(
                                 crossAxisAlignment: CrossAxisAlignment.start,
                                 children: [
                                   Row(
                                     children: [
                                       Text_Widget(text: 'Route : ',
                                         fontSize: font16,
                                         fontweight: wt500,),
                                       Text_Widget(text: '121',
                                         fontSize: font16,
                                         fontweight: wt500,),
                                     ],
                                   ),
                                   Text_Widget(text: '08/12/2024',
                                     fontSize: font14,
                                     fontweight: wt500,),
                                 ],
                               ),
                             ),
                             SizedBox(
                               child: Column(
                                 crossAxisAlignment: CrossAxisAlignment.end,
                                 children: [
                                   Text_Widget(text: 'Pending',
                                     fontSize: font14,
                                     fontweight: wt500,
                                     color: red30000,),
                                   Text_Widget(text: '10:00 AM',
                                     fontSize: font14,
                                     fontweight: wt500,
                                     color: grey5454,),
                                 ],
                               ),
                             ),
          
                           ],
                         ),
                         InkWell(
                           onTap: (){
                             callNext(const StockTransfer_StoreManager(), context);
                           },
                           child: const StockTransferContainer_Widget(
                             title: 'Loaded',
                             filledCount: 10,
                             emptyCount: 20,
                             backgroundColor: green80FFBA,
                             items: [
                               {'label': 'Cooler', 'count': '3'},
                               {'label': 'Dispenser', 'count': '4'},
                               {'label': 'Bottle Rak', 'count': '4'},
                               {'label': '330 ml Bottle', 'count': '100'},
                             ],
                             icon: CupertinoIcons.arrow_up_circle_fill,color: greenA140,),
                         ),
                         const StockTransferContainer_Widget(
                           title: 'Unloaded',
                           filledCount: 10,
                           emptyCount: 20,
                           backgroundColor: redFD0CA,
                           items: [
                             {'label': 'Cooler', 'count': '3'},
                             {'label': 'Dispenser', 'count': '4'},
                             {'label': 'Bottle Rak', 'count': '4'},
                             {'label': '330 ml Bottle', 'count': '100'},
                           ],
                           icon: CupertinoIcons.arrow_down_circle_fill,),
                       ],
                     )
                     ,
                   );
                 }
             ),
          
          
          
           ],
          
          ),
        ),
      ),

    );
  }
}
