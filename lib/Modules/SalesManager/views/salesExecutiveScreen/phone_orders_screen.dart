import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/phone_orders2_screen.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Salesman/controllers/salesmanHomeScreenController.dart';
import '../../../Salesman/views/homeScreen/widgets/rescheduleDeliveryButton.dart';
import '../../../Salesman/views/homeScreen/widgets/updateDeliveryTimeButton.dart';
import '../../controllers/salesExecutiveScreenController.dart';
import '../Customers/widgets/CustomCustomersTabBar.dart';
import '../SalesManScreen/Widgets/CustomeTabbarthree.dart';

class PhoneOrdersScreen extends StatelessWidget {
  const PhoneOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(title: 'Phone Orders',),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 15),
          child: Consumer<SalesExecutiveScreenController>(
            builder: (context,value,child) {
              String selectedCategory = value.selectedPhoneOrderCategory;
              return Column(
                children: [
                  CustomCustomerTabBar(
                    categories: const ["Pending", "Completed",'Cancelled'],
                    selectedCategory: selectedCategory,
                    onCategorySelected: (category) {
                       value.setPhoneOrderCategory(category);
                    },
                    onTabIndexChanged: (index) {
                       value.selectedPhoneOrderCategoryIndex;
                    },),
                  sizedBoxHT10,
                  const SearchBar_Widget(label: "Search",textColor: grey9B9B,),

                  sizedBoxHT15,
                  _getContentForSelectedCategory(selectedCategory,context),





                ],
              );
            }
          ),
        ),
      ),

    );
  }

  Widget _getContentForSelectedCategory(String category,BuildContext context) {
    switch (category) {
      case "Pending":
        return pendingForPhoneOrders(context);
      case "Completed":
        return completedForPhoneOrders(context);
      case "Cancelled":
        return cancelledForPhoneOrders(context);
      default:
        return const Center(child: Text("No Data Available"));
    }
  }
}
Widget pendingForPhoneOrders(BuildContext context){
  List<String> customerName = [
    'Muhammed Muflih Ibn Saidalavi',
    'Customer Name 2',
    'Customer Name 3',
    'Customer Name 4',
  ];
  return Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text_Widget(text: 'Phone Orders', fontSize: font14,fontweight: wt500,),
          InkWell(
            onTap: (){
              callNext(PhoneOrders2Screen(), context);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 5),
              decoration: BoxDecoration(
                  color: blue3F9D,
                  borderRadius: BorderRadius.circular(30)
              ),
              child: Row(
                children: [
                  const Icon(Icons.add_circle_outline_outlined,color: whiteFFFF,size: 16,),
                  sizedBoxWT5,
                  Text_Widget(text: 'Create Phone Orders', fontSize: 14,fontweight: wt500,color: whiteFFFF,)
                ],
              ),
            ),
          ),
        ],
      ),
      sizedBoxHT15,
      ListView.builder(
        shrinkWrap: true,
        itemCount: customerName.length,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return   Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              onTap: (){
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(14),
                ),
                child:Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                              Icon(
                                CupertinoIcons.person,
                                color: blue3F9D,
                                size: 13,
                              ),
                              Padding(
                                padding:
                                const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                                child: Text_Widget(
                                  text: 'Residence Customer',
                                  fontSize: font11,
                                  color: blue3F9D,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Spacer(),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 7),
                          height: 30,
                          decoration: BoxDecoration(
                              color: blueF3FF, borderRadius: BorderRadius.circular(13)),
                          child: Row(
                            children: [
                              Image.asset("assets/icons/updateTimeIcon.png"),
                              sizedBoxWT5,
                              Center(
                                child: Text_Widget(
                                  text: "12.30",
                                  fontSize: 10,
                                  fontweight: FontWeight.w400,
                                ),
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                    sizedBoxHT5,
                    Row(
                      children: [
                        Image.asset("assets/images/corporate_fare.png",scale: 4,),
                        sizedBoxWT5,
                        Text_Widget(text: "Demo Building Name", fontSize: 14,fontweight: FontWeight.w500,color: black1111,),
                      ],
                    ),
                    sizedBoxHT5,
                    Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8,vertical: 10),
                          decoration: BoxDecoration(
                              color: whiteF9F9,
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(15),
                                bottomRight: Radius.circular(15),
                              )
                          ),
                          child: Column(
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 8,vertical: 8),
                                decoration: BoxDecoration(
                                    color: blue008E,
                                    borderRadius: BorderRadius.circular(15)
                                ),
                                child: Column(
                                  children: [
                                    Text_Widget(text: "Room", fontSize: 14,fontweight: FontWeight.w500,color: blueDBF3,),
                                    Text_Widget(text: "306", fontSize: 20,fontweight: FontWeight.w700,color: whiteFFFF,),
                                  ],
                                ),
                              ),
                              sizedBoxHT5,
                              Row(
                                children: [
                                  Image.asset("assets/petBottles/bttle.png",scale: 4,),
                                  Text_Widget(text: "15", fontSize: 16,fontweight: FontWeight.w600,color: blue2C3F,),
                                ],
                              ),
                            ],
                          ),
                        ),
                        sizedBoxWT5,
                        Expanded(
                          child: Column(
                            children: [
                              Container(
                                // width: width / 1.44,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: const Color.fromARGB(125, 244, 244, 245),
                                ),
                                padding:
                                const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                        text: customerName[index],
                                        color: black0000,
                                        fontweight: wt500,
                                        fontSize: font13),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text_Widget(
                                              text: '055 7483347 ',
                                              fontSize: font13,
                                              color: grey5A5A,
                                            ),
                                            Text_Widget(
                                              text: 'J14602',
                                              fontSize: font13,
                                              color: grey5A5A,
                                            ),
                                          ],
                                        ),
                                        Expanded(
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.end,
                                            children: [
                                              InkWell(
                                                onTap: () {
                                                  print('map Button clicked');
                                                },
                                                child: Image.asset(
                                                  'assets/mapButton.png',
                                                  scale: 2.9,
                                                ),
                                              ),
                                              sizedBoxWT10,
                                              InkWell(
                                                onTap: () {
                                                  print('whatapp Button clicked');
                                                },
                                                child: Image.asset(
                                                  'assets/whatsAppButton.png',
                                                  scale: 2.9,
                                                ),
                                              ),
                                              sizedBoxWT10,
                                              InkWell(
                                                onTap: () {
                                                  print('call Button clicked');
                                                },
                                                child: Image.asset(
                                                  'assets/callButton.png',
                                                  scale: 2.9,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 13,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 5, horizontal: 6),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(42),
                                          color: whiteFFFF,
                                        ),
                                        child: Row(
                                          children: [
                                            const Icon(
                                              Icons.corporate_fare_outlined,
                                              color: black0000,
                                              size: 14,
                                            ),
                                            const SizedBox(
                                              width: 2,
                                            ),
                                            Text_Widget(
                                              text: '1025',
                                              fontSize: font14,
                                              fontweight: wt500,
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 5, horizontal: 8),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(42),
                                          color: whiteFFFF,
                                        ),
                                        child: Row(
                                          children: [
                                            Image.asset(
                                              "assets/icons/stacks.png",
                                              scale: 4,
                                            ),
                                            const SizedBox(
                                              width: 2,
                                            ),
                                            Text_Widget(
                                              text: '5',
                                              fontSize: font14,
                                              fontweight: wt500,
                                            ),
                                          ],
                                        ),
                                      ),
                                      sizedBoxWT8,
                                      Image.asset("assets/images/img1111.png",scale: 3,)
                                    ],
                                  ),
                                  Icon(Icons.arrow_forward_ios_rounded,color: blue2C3F,size: 15,)
                                ],
                              )
                            ],
                          ),
                        ),
                      ],
                    )

                  ],
                ),

              ),
            ),
          );

        },
      )
    ],
  );
}

Widget completedForPhoneOrders(BuildContext context){
  List<String> customerName = [
    'Muhammed Muflih Ibn Saidalavi',
    'Customer Name 2',
    'Customer Name 3',
    'Customer Name 4',
  ];
  return Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text_Widget(text: 'Phone Orders', fontSize: font14,fontweight: wt500,),
          InkWell(
            onTap: (){
              callNext(PhoneOrders2Screen(), context);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 5),
              decoration: BoxDecoration(
                  color: blue3F9D,
                  borderRadius: BorderRadius.circular(30)
              ),
              child: Row(
                children: [
                  const Icon(Icons.add_circle_outline_outlined,color: whiteFFFF,size: 16,),
                  sizedBoxWT5,
                  Text_Widget(text: 'Create Phone Orders', fontSize: 14,fontweight: wt500,color: whiteFFFF,)
                ],
              ),
            ),
          ),
        ],
      ),
      sizedBoxHT15,
      ListView.builder(
        shrinkWrap: true,
        itemCount: customerName.length,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return   Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              onTap: (){
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(14),
                ),
                child:Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 3),
                                child: Icon(
                                  CupertinoIcons.person,
                                  color: blue3F9D,
                                  size: 13,
                                ),
                              ),
                              Padding(
                                padding:
                                const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                                child: Text_Widget(
                                  text: 'Residency Customer',
                                  fontSize: font11,
                                  color: blue3F9D,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 7),
                          height: 30,
                          decoration: BoxDecoration(
                              color: blueF3FF, borderRadius: BorderRadius.circular(13)),
                          child: Row(
                            children: [
                              Image.asset("assets/icons/updateTimeIcon.png"),
                              sizedBoxWT5,
                              Center(
                                child: Text_Widget(
                                  text: "Delivered Time 12.30",
                                  fontSize: 10,
                                  fontweight: FontWeight.w400,
                                ),
                              )
                            ],
                          ),
                        ) // height: height/100,)
                      ],
                    ),
                    sizedBoxHT5,
                    Row(
                      children: [
                        Image.asset("assets/images/corporate_fare.png",scale: 4,),
                        sizedBoxWT5,
                        Text_Widget(text: "Demo Building Name", fontSize: 14,fontweight: FontWeight.w500,color: black1111,),
                      ],
                    ),
                    sizedBoxHT5,
                    Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8,vertical: 10),
                          decoration: BoxDecoration(
                              color: whiteF9F9,
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(15),
                                bottomRight: Radius.circular(15),
                              )
                          ),
                          child: Column(
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 8,vertical: 8),
                                decoration: BoxDecoration(
                                    color: blue008E,
                                    borderRadius: BorderRadius.circular(15)
                                ),
                                child: Column(
                                  children: [
                                    Text_Widget(text: "Room", fontSize: 14,fontweight: FontWeight.w500,color: blueDBF3,),
                                    Text_Widget(text: "306", fontSize: 20,fontweight: FontWeight.w700,color: whiteFFFF,),
                                  ],
                                ),
                              ),
                              sizedBoxHT5,
                              Row(
                                children: [
                                  Image.asset("assets/petBottles/bttle.png",scale: 4,),
                                  Text_Widget(text: "15", fontSize: 16,fontweight: FontWeight.w600,color: blue2C3F,),
                                ],
                              ),
                            ],
                          ),
                        ),
                        sizedBoxWT5,
                        Expanded(
                          child: Column(
                            children: [
                              Container(
                                // width: width / 1.44,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: const Color.fromARGB(125, 244, 244, 245),
                                ),
                                padding:
                                const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                        text: customerName[index],
                                        color: black0000,
                                        fontweight: wt500,
                                        fontSize: font13),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text_Widget(
                                              text: '055 7483347 ',
                                              fontSize: font13,
                                              color: grey5A5A,
                                            ),
                                            Text_Widget(
                                              text: 'J14602',
                                              fontSize: font13,
                                              color: grey5A5A,
                                            ),
                                          ],
                                        ),
                                        Expanded(
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.end,
                                            children: [
                                              InkWell(
                                                onTap: () {
                                                  print('map Button clicked');
                                                },
                                                child: Image.asset(
                                                  'assets/mapButton.png',
                                                  scale: 2.9,
                                                ),
                                              ),
                                              sizedBoxWT10,
                                              InkWell(
                                                onTap: () {
                                                  print('whatapp Button clicked');
                                                },
                                                child: Image.asset(
                                                  'assets/whatsAppButton.png',
                                                  scale: 2.9,
                                                ),
                                              ),
                                              sizedBoxWT10,
                                              InkWell(
                                                onTap: () {
                                                  print('call Button clicked');
                                                },
                                                child: Image.asset(
                                                  'assets/callButton.png',
                                                  scale: 2.9,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 13,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 5, horizontal: 6),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(42),
                                          color: whiteFFFF,
                                        ),
                                        child: Row(
                                          children: [
                                            const Icon(
                                              Icons.corporate_fare_outlined,
                                              color: black0000,
                                              size: 14,
                                            ),
                                            const SizedBox(
                                              width: 2,
                                            ),
                                            Text_Widget(
                                              text: '1025',
                                              fontSize: font14,
                                              fontweight: wt500,
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 5, horizontal: 8),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(42),
                                          color: whiteFFFF,
                                        ),
                                        child: Row(
                                          children: [
                                            Image.asset(
                                              "assets/icons/stacks.png",
                                              scale: 4,
                                            ),
                                            const SizedBox(
                                              width: 2,
                                            ),
                                            Text_Widget(
                                              text: '5',
                                              fontSize: font14,
                                              fontweight: wt500,
                                            ),
                                          ],
                                        ),
                                      ),
                                      sizedBoxWT8,
                                      Image.asset("assets/images/img1111.png",scale: 3,)
                                    ],
                                  ),
                                  Icon(Icons.arrow_forward_ios_rounded,color: blue2C3F,size: 15,)
                                ],
                              )
                            ],
                          ),
                        ),
                      ],
                    )

                  ],
                ),

              ),
            ),
          );

        },
      )
    ],
  );
}

Widget cancelledForPhoneOrders(BuildContext context){
  List<String> customerName = [
    'Muhammed Muflih Ibn Saidalavi',
    'Customer Name 2',
    'Customer Name 3',
    'Customer Name 4',
  ];
  return Column(
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text_Widget(text: 'Phone Orders', fontSize: font14,fontweight: wt500,),
          InkWell(
            onTap: (){
              callNext(PhoneOrders2Screen(), context);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 5),
              decoration: BoxDecoration(
                  color: blue3F9D,
                  borderRadius: BorderRadius.circular(30)
              ),
              child: Row(
                children: [
                  const Icon(Icons.add_circle_outline_outlined,color: whiteFFFF,size: 16,),
                  sizedBoxWT5,
                  Text_Widget(text: 'Create Phone Orders', fontSize: 14,fontweight: wt500,color: whiteFFFF,)
                ],
              ),
            ),
          ),
        ],
      ),
      sizedBoxHT15,
      ListView.builder(
        shrinkWrap: true,
        itemCount: customerName.length,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          return   Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              onTap: (){
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(14),
                ),
                child:Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text_Widget(
                        text:"Cancelled Reason",
                        fontSize: 9,
                        fontweight:FontWeight.w400,
                        color: grey5454,
                      ),
                    ),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text_Widget(
                        text: "The product failed quality check before dispatch",
                        fontSize: 9,
                        fontweight: FontWeight.w400,
                        color: redF0303,
                      ),
                    ),
                    sizedBoxHT5,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 3),
                                child: Icon(
                                  CupertinoIcons.person,
                                  color: blue3F9D,
                                  size: 13,
                                ),
                              ),
                              Padding(
                                padding:
                                const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                                child: Text_Widget(
                                  text: 'Residency Customer',
                                  fontSize: font11,
                                  color: blue3F9D,
                                ),
                              ),
                            ],
                          ),
                        ),

                      ],
                    ),
                    sizedBoxHT5,
                    Row(
                      children: [
                        Image.asset("assets/images/corporate_fare.png",scale: 4,),
                        sizedBoxWT5,
                        const Text_Widget(text: "Demo Building Name", fontSize: 14,fontweight: FontWeight.w500,color: black1111,),
                      ],
                    ),
                    sizedBoxHT5,
                    Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8,vertical: 10),
                          decoration: BoxDecoration(
                              color: whiteF9F9,
                              borderRadius: BorderRadius.only(
                                topRight: Radius.circular(15),
                                bottomRight: Radius.circular(15),
                              )
                          ),
                          child: Column(
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 8,vertical: 8),
                                decoration: BoxDecoration(
                                    color: blue008E,
                                    borderRadius: BorderRadius.circular(15)
                                ),
                                child: Column(
                                  children: [
                                    Text_Widget(text: "Room", fontSize: 14,fontweight: FontWeight.w500,color: blueDBF3,),
                                    Text_Widget(text: "306", fontSize: 20,fontweight: FontWeight.w700,color: whiteFFFF,),
                                  ],
                                ),
                              ),
                              sizedBoxHT5,
                              Row(
                                children: [
                                  Image.asset("assets/petBottles/bttle.png",scale: 4,),
                                  Text_Widget(text: "15", fontSize: 16,fontweight: FontWeight.w600,color: blue2C3F,),
                                ],
                              ),
                            ],
                          ),
                        ),
                        sizedBoxWT5,
                        Expanded(
                          child: Column(
                            children: [
                              Container(
                                // width: width / 1.44,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: const Color.fromARGB(125, 244, 244, 245),
                                ),
                                padding:
                                const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                        text: customerName[index],
                                        color: black0000,
                                        fontweight: wt500,
                                        fontSize: font13),
                                    sizedBoxHT5,
                                    Row(
                                      children: [
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text_Widget(
                                              text: '055 7483347 ',
                                              fontSize: font13,
                                              color: grey5A5A,
                                            ),
                                            Text_Widget(
                                              text: 'J14602',
                                              fontSize: font13,
                                              color: grey5A5A,
                                            ),
                                          ],
                                        ),
                                        Expanded(
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.end,
                                            children: [
                                              InkWell(
                                                onTap: () {
                                                  print('map Button clicked');
                                                },
                                                child: Image.asset(
                                                  'assets/mapButton.png',
                                                  scale: 2.9,
                                                ),
                                              ),
                                              sizedBoxWT10,
                                              InkWell(
                                                onTap: () {
                                                  print('whatapp Button clicked');
                                                },
                                                child: Image.asset(
                                                  'assets/whatsAppButton.png',
                                                  scale: 2.9,
                                                ),
                                              ),
                                              sizedBoxWT10,
                                              InkWell(
                                                onTap: () {
                                                  print('call Button clicked');
                                                },
                                                child: Image.asset(
                                                  'assets/callButton.png',
                                                  scale: 2.9,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 13,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 5, horizontal: 6),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(42),
                                          color: whiteFFFF,
                                        ),
                                        child: Row(
                                          children: [
                                            const Icon(
                                              Icons.corporate_fare_outlined,
                                              color: black0000,
                                              size: 14,
                                            ),
                                            const SizedBox(
                                              width: 2,
                                            ),
                                            Text_Widget(
                                              text: '1025',
                                              fontSize: font14,
                                              fontweight: wt500,
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        width: 5,
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 5, horizontal: 8),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(42),
                                          color: whiteFFFF,
                                        ),
                                        child: Row(
                                          children: [
                                            Image.asset(
                                              "assets/icons/stacks.png",
                                              scale: 4,
                                            ),
                                            const SizedBox(
                                              width: 2,
                                            ),
                                            Text_Widget(
                                              text: '5',
                                              fontSize: font14,
                                              fontweight: wt500,
                                            ),
                                          ],
                                        ),
                                      ),
                                      sizedBoxWT8,
                                      Image.asset("assets/images/img1111.png",scale: 3,)
                                    ],
                                  ),
                                  Icon(Icons.arrow_forward_ios_rounded,color: blue2C3F,size: 15,)
                                ],
                              )
                            ],
                          ),
                        ),
                      ],
                    )

                  ],
                ),

              ),
            ),
          );

        },
      )
    ],
  );
}