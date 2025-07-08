import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/widgets/enquiryCustomerDetailScreen.dart';
import 'package:riviere/Modules/SalesManager/views/Customers/views/Customer%20HomeScreen/Customer%20Details/CustomerDetails_Sales.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/customerDetailsScreen/customerDetailsScreen_ForSalesman.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../../Constants/fontSize.dart';
import '../../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../../Sales Executive/models/customerDetailsModel.dart';

class SalesDetailsContainer_Widget extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  final VoidCallback? onPressed;
  final CustomerDetailsModel customerData;
   SalesDetailsContainer_Widget({super.key, this.onPressed,required this.customerData,required this.addedById,required this.addedByName,required this.addedByPhone});

  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesManProvider>(builder: (context25, value, child) {
      return AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Column(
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
                          text: customerData.classification,
                          fontSize: font11,
                          color: blue3F9D,
                        ),
                      ),
                    ],
                  ),
                ),
                 SizedBox(
                  child: Row(
                    children: [

                      if (customerData.dndStatus == "YES")
                        const Icon(
                          Icons.remove_circle,
                          size: 13.5,
                          color: red30000,
                        ),

                      if (customerData.customerStatus == "VACATION")
                        CircleAvatar(
                          radius: 6,
                          backgroundColor: yellowD200,
                          child: Center(
                            child: Image.asset(
                              'assets/icons/markVacation_Img.png',
                              color: whiteFFFF,
                              fit: BoxFit.cover,
                              scale: 6,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            sizedBoxHT8,
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(
                Icons.corporate_fare_outlined,
                color: black0000,
                size: 24,
              ),

              // Building name with flexible space
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Text_Widget(
                    text: customerData.buildingName,
                    fontSize: font14,
                    fontweight: wt500,
                    textOverflow: TextOverflow.ellipsis, // avoid text overflow
                  ),
                ),
              ),

              // Map Button
              InkWell(
                onTap: () {
                  print('map Button clicked');
                  launchMaps(customerData.latitude, customerData.longitude);
                },
                child: Image.asset(
                  'assets/mapButton.png',
                  scale: 2.5,
                ),
              ),
              sizedBoxWT20,

              // WhatsApp Button
              InkWell(
                onTap: () {
                  whatsappLaunch(
                    number: customerData.customerPhone,
                    message: '',
                  );
                },
                child: Image.asset(
                  'assets/whatsAppButton.png',
                  scale: 2.5,
                ),
              ),
              sizedBoxWT20,

              // Call Button
              InkWell(
                onTap: () {
                  launchUrl(Uri.parse("tel://${customerData.customerPhone}"));
                },
                child: Image.asset(
                  'assets/callButton.png',
                  scale: 2.3,
                ),
              ),
            ],
          ),

          sizedBoxHT15,
            Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            height: 60,
                            width: width / 5.5,
                            decoration: const BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(10),
                                topRight: Radius.circular(10),
                              ),
                              color: blue8ED0,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text_Widget(
                                  text:customerData.roomNumber.isNotEmpty?
                                  'Room':'Floor',
                                  fontSize: font14,
                                  color: whiteFFFF,
                                  fontweight: wt500,
                                ),
                                Text_Widget(
                                  text: customerData.roomNumber.isNotEmpty?customerData.roomNumber.toString():customerData.floor.toString(),
                                  fontSize: 20,
                                  fontweight: wt700,
                                  color: whiteFFFF,
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            top: -2,
                            left: 20,
                            right: 20,
                            child: ClipRRect(
                              borderRadius: const BorderRadius.only(
                                  bottomLeft: Radius.circular(2),
                                  bottomRight: Radius.circular(2)),
                              child: Container(
                                height: 4,
                                width: 15,
                                decoration: const BoxDecoration(
                                  color: whiteFFFF,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Stack(
                        children: [
                          Container(
                            height: 28,
                            width: width / 5.5,
                            decoration: const BoxDecoration(
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(10),
                                bottomRight: Radius.circular(10),
                              ),
                              color: blue8ED0,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  "assets/icons/water_bottle.png",
                                  scale: 3.5,
                                ),
                                sizedBoxWT5,
                                Text_Widget(
                                  text: customerData.requiredBottles.toString(),
                                  fontSize: font16,
                                  color: whiteFFFF,
                                  fontweight: wt600,
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            bottom: -2,
                            left: 15,
                            right: 15,
                            child: ClipRRect(
                              borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(2),
                                  topRight: Radius.circular(2)),
                              child: Container(
                                height: 4,
                                width: 20,
                                decoration: const BoxDecoration(
                                  color: whiteFFFF,
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(
                    width: 14,
                  ),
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
                                  text: customerData.customerName,
                                  color: black0000,
                                  fontweight: wt500,
                                  fontSize: font13),
                              sizedBoxHT5,
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: customerData.customerPhone,
                                        fontSize: font13,
                                        color: grey5A5A,
                                      ),
                                           Text_Widget(
                                        // text: 'dummy',
                                        text: customerData.customerId,
                                        fontSize: font13,
                                        color: grey5A5A,
                                      )
                                    ],
                                  ),

                                  Text_Widget(
                                    text:"${customerData.customerPrice.toStringAsFixed(1)} AED" ,
                                    fontSize: 13.5,
                                    fontweight: wt600,
                                    color: blue3F9D,
                                  ),

                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(
                          height: 13,
                        ),
                        FittedBox(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 5, horizontal: 8),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: const Color.fromARGB(125, 244, 244, 245),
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
                                      text: customerData.buildingNumber,
                                      fontSize: font14,
                                      fontweight: wt500,
                                    ),
                                  ],
                                ),
                              ),

                              customerData.floor.isNotEmpty?
                              Container(
                                margin: const EdgeInsets.only(left: 10),
                                padding: const EdgeInsets.symmetric(
                                    vertical: 5, horizontal: 8),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: const Color.fromARGB(125, 244, 244, 245),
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
                                      text: customerData.floor.toString(),
                                      fontSize: font14,
                                      fontweight: wt500,
                                    ),
                                  ],
                                ),
                              ):const SizedBox.shrink(),
                              const SizedBox(width: 10,),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 4, horizontal: 8),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: const Color.fromARGB(125, 244, 244, 245),
                                ),
                                child: Row(
                                  children: [
                                    Text_Widget(
                                      text: 'Route',
                                      fontSize: font14,
                                      fontweight: wt500,
                                    ),
                                    const SizedBox(
                                      width: 2,
                                    ),
                                    Text_Widget(
                                      text: customerData.route,
                                      fontSize: font14,
                                      fontweight: wt500,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
            sizedBoxHT15,
            if (value.isExpandedCustomerDetails)
              Column(
                children: [

                  sizedBoxHT15,
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                    // width: width/1.3,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        sizedBoxHT3,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: 'Deposit Amount',
                              fontSize: font14,
                            ),
                            Text_Widget(
                              text: customerData.fiveGallonBottle!.deposit!=0?'${customerData.fiveGallonBottle?.depositPrice.toStringAsFixed(2)}AED':'0',
                              fontSize: font14,
                              color: blue3F9D,
                              fontweight: FontWeight.w500,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text_Widget(
                              text: 'DSR Bottles',
                              fontSize: font14,
                            ),
                            Text_Widget(
                              text: customerData.dsrBottles.toString(),
                              fontSize: font14,
                              color: blue3F9D,
                              fontweight: FontWeight.w500,
                            ),
                          ],
                        ),
                        sizedBoxHT5,
                      ],
                    ),
                  ),
                  sizedBoxHT10,
                  Consumer<MainProvider>(
                    builder: (context33,mainPro,child) {
                      return InkWell(
                        onTap: () {
                          mainPro.toggleDismiss();
                        callNext(CustomerDetailsScreenForSalesman(customerData: customerData,addedByName: addedByName,addedById: addedById,addedByPhone: addedByPhone,), context);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                          width: width / 1,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: blue3F9D),
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
                                spreadRadius: 1,
                                blurRadius: 8,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child:  Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Customer Details",
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: wt500,
                                      color: blue3F9D)),
                              const Icon(
                                Icons.keyboard_arrow_right,
                                color: blue3F9D,
                              )
                            ],
                          ),
                        ),
                      );
                    }
                  ),
                ],
              ),

            InkWell(
              onTap: () {
               if(value.isExpandedCustomerDetails){
                 value.toggleDismiss();
               }else{
                 value.toggle();
               }
              },
              child: Container(
                  margin: const EdgeInsets.only(top: 8),
                  padding: const EdgeInsets.all(4),
                  // width: width / 1.1,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: blueF3FF,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Column(
                        children: [
                          Icon(
                            Icons.keyboard_arrow_up_outlined,
                            color: blue3F9D,
                            size: 10,
                          ),
                          Icon(
                            Icons.keyboard_arrow_down_outlined,
                            color: blue3F9D,
                            size: 10,
                          ),
                        ],
                      ),
                      sizedBoxWT3,
                      Text_Widget(
                        text: value.isExpandedCustomerDetails ? 'View Less' : 'View More',
                        fontSize: font11,
                        color: blue3F9D,
                        fontweight: wt500,
                      ),
                    ],
                  )),
            ),
          ],
        ),
      );
    });
  }
}
