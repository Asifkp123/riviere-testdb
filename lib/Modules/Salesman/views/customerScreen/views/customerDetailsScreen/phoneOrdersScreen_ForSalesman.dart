
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/calendarTextfield_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../../controllers/customerDetailScreenController.dart';
import 'customerDetailsScreen_ForSalesman.dart';

class PhoneOrderScreenForSalesman extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
   PhoneOrderScreenForSalesman({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar:
      Appbar_Widget(
        title: 'Phone Orders',
        onBackPressed: (){
    finish(context);
        },
        height: height/12.7,),


      body:
      Column(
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

                  child: const CalendarTextfield_Widget(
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

                  child: const CalendarTextfield_Widget(
                    label: 'To Date',
                    iconColor: black0000,
                  ),
                )

              ],
            ),
          ),
          const SizedBox(height: 15,),
          Consumer<CustomerDetailsProvider>(
              builder: (context57, provider, child) {
                return provider.customerPhoneOrdersList.isNotEmpty?Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: ListView.builder(
                      itemCount: provider.customerPhoneOrdersList.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context58, index) {
                        var item=provider.customerPhoneOrdersList[index];
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          margin: const EdgeInsets.only(bottom: 15),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(7),
                            boxShadow: [
                              BoxShadow(
                                color: grey.withOpacity(0.2),
                                spreadRadius: 1,
                                blurRadius: 2,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    item.fiveGallonBottle.deposit!=0?  Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                            text: "Five Gallon - Deposit (${item.fiveGallonBottle.deposit})",
                                            fontSize: font12h,
                                            fontweight: wt400,
                                            color: Colors.black),
                                      ],
                                    ):const SizedBox.shrink(),
                                    item.fiveGallonBottle.facility!=0?  Padding(
                                      padding: const EdgeInsets.only(top: 5),
                                      child: Text_Widget(
                                          text: "Five Gallon - Facility (${item.fiveGallonBottle.facility})",
                                          fontSize: font12h,
                                          fontweight: wt400,
                                          color: Colors.black),
                                    ):const SizedBox.shrink(),
                                    item.products.values.where((e)=>e.productCategory == "Pet Bottles").toList().isNotEmpty?
                                    Padding(
                                      padding: const EdgeInsets.only(top: 5),
                                      child: ListView.builder(
                                          itemCount:item.products.values.where((e)=>e.productCategory == "Pet Bottles").toList().length,
                                          physics: const NeverScrollableScrollPhysics(),
                                          shrinkWrap: true,
                                          itemBuilder: (BuildContext context5,int index){
                                            var productItem=item.products.values.where((e)=>e.productCategory == "Pet Bottles").toList()[index];
                                            return  Padding(
                                              padding: const EdgeInsets.symmetric(vertical:2),
                                              child:Text_Widget(
                                                  text: '${productItem.productName}(${productItem.quantity})',
                                                  fontSize: font12h,
                                                  fontweight: wt400,
                                                  color: Colors.black
                                              ),
                                            );

                                          }),
                                    ):const SizedBox.shrink(),
                                    item.products.values.where((e)=>e.productCategory == "Accessories").toList().isNotEmpty?
                                    ListView.builder(
                                        itemCount: item.products.values.where((e)=>e.productCategory == "Accessories").toList().length,
                                        physics: const NeverScrollableScrollPhysics(),
                                        shrinkWrap: true,
                                        itemBuilder: (BuildContext context5,int index){
                                          var accessoriesItem= item.products.values.where((e)=>e.productCategory == "Accessories").toList()[index];
                                          return  Padding(
                                            padding: const EdgeInsets.only(top: 5),
                                            child: Text_Widget(
                                                text: '${accessoriesItem.productName} - ${accessoriesItem.plans}(${accessoriesItem.quantity})',
                                                fontSize: font12h,
                                                fontweight: wt400,
                                                color: Colors.black
                                            ),
                                          );

                                        }):const SizedBox.shrink(),
                                    // Expanded content
                                    const SizedBox(height: 15,),
                                    Row(
                                      children: [
                                        Text_Widget(text: outputDateFormat1.format(item.addedDate),
                                          fontSize: font14,
                                          fontweight: wt500,
                                          color: grey5454,),
                                        sizedBoxWT10,
                                        Text_Widget(text: outputTimeFormat.format(item.addedDate),
                                          fontSize: font14,
                                          fontweight: wt500,
                                          color: grey5454,),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                              Text_Widget(
                                text: "${item.totalPrice} AED",
                                fontSize: 16,
                                fontweight: wt600,
                                color: blue4E9E,)
                            ],
                          ),
                        );
                      }),
                )
                    :Container(
                  height: height/2,
                  alignment: Alignment.center,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text_Widget(text: "No Agreements Found!", fontSize: 13,fontweight: FontWeight.w500,),
                      sizedBoxHT5,
                      // const Text_Widget(text: "You haven't completed any orders yet.", fontSize: 11,fontweight: FontWeight.w400,color: grey5454,),
                      sizedBoxHT15,
                    ],
                  ),
                );
              }),

        ],
      )
      ,

    );
  }
}
