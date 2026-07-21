

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Sales Executive/controller/salesExecutiveProvider.dart';

class SalesExecutiveEnquiriesList_BM extends StatelessWidget {
  const SalesExecutiveEnquiriesList_BM({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return  Consumer<SalesExecutiveProvider>(
      builder: (context11,salesPro,child) {
        return
          salesPro.isHomeListLoading?
          Center(
            child: const SizedBox(
              height: 50,
              width: 50,
              child: CircularProgressIndicator(
                color: Colors.blue,
                strokeWidth: 2,
              ),
            ),
          ):

          GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 1,
              crossAxisSpacing: 20,
              mainAxisSpacing: 16,
              mainAxisExtent:240
          ),

          shrinkWrap: true,
          itemCount: salesPro.filterEnquiriesList.length,
          itemBuilder: (context, index) {
            var executiveData=salesPro.filterEnquiriesList[index];
            return  Container(
              padding: EdgeInsets.all(width / 160),
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(width / 106.66),
                  border: Border.all(color: whiteEBEB)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12,vertical: height/236),
                        decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(width / 106.66),
                            border: Border.all(color: whiteEBEB)),

                        child:Row(
                          children: [
                            Icon(CupertinoIcons.person,color: blue3F9D,size: width/192),
                            SizedBox(width: width/192,),
                            Text_Widget(text: 'Residence Costumer', fontSize: width/192,color: blue3F9D)
                          ],
                        ) ,

                      ),
                      SizedBox(
                        width: 100,
                        child: Stack(
                          fit: StackFit.loose,
                          children: [
                            Icon(Icons.circle,color:greenCF08,size: 12,),
                            Positioned(
                                height: 0,
                                width: 24,
                                child: Icon(CupertinoIcons.minus_circle_fill,color: red30000,size: 12,))
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: height/94,),
                  Row(
                    children: [
                      Image(image: AssetImage(
                          'assets/icons/person2_Icon.png'),
                        width: width / 106.66,),
                      SizedBox(width: width / 192,),
                      Text_Widget(text: '${executiveData.customerName}',
                        fontSize: width / 137.14,
                        fontweight: wt500,)
                    ],
                  ),
                  SizedBox(height: height / 75,),
                  Row(
                    children: [
                      Icon(Icons.corporate_fare_outlined,
                        color: black0000, size: width / 106.66,),
                      SizedBox(width: width / 192,),
                      Text_Widget(text: '${executiveData.buildingLocation} - ${executiveData.buildingNumber}',
                        fontSize: width / 137.14,
                        fontweight: wt500,),
                    ],
                  ),
                  SizedBox(height: height / 75,),

                  Row(
                    children: [
                      Icon(Icons.phone_outlined, color: black0000,
                        size: width / 106.66,),
                      SizedBox(width: width / 192,),
                      Text_Widget(text: '${executiveData.customerPhone}',
                        fontSize: width / 137.14,
                        fontweight: wt500,),
                    ],
                  ),


                  SizedBox(height: height / 95,),
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            SizedBox(
                              child: Row(
                                children: [
                                  Image(image: AssetImage(
                                      'assets/web/icons/idIcon.png'),
                                    width:width/85,),
                                  SizedBox(width: width / 192,),
                                  Text_Widget(text: 'ID987654',
                                    fontSize: width / 137.14,
                                    fontweight: wt500,)
                                ],
                              ),
                            ),

                            SizedBox(width: width / 60,),

                            SizedBox(
                              child: Row(
                                children: [
                                  Image(image: AssetImage(
                                      'assets/icons/img.png'
                                  ),
                                    width:width/85,),
                                  SizedBox(width: width / 192,),
                                  Text_Widget(text: '${executiveData.customerPrice} AED',
                                    fontSize: width / 137.14,
                                    fontweight: wt500,),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),


                      //SizedBox(width: width / 80,),
                      // Expanded(
                      //   child: SizedBox(
                      //     child:
                      //     Row(
                      //       mainAxisAlignment: MainAxisAlignment.end,
                      //       children: [
                      //         Row(
                      //           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      //           children: [
                      //             Image.asset(
                      //               'assets/mapButton.png',
                      //               scale: 3,
                      //             ),
                      //             sizedBoxWT20,
                      //             Image.asset(
                      //               'assets/whatsAppButton.png',
                      //               scale: 3  ,
                      //             ),
                      //             sizedBoxWT20,
                      //             Image.asset(
                      //               'assets/callButton.png',
                      //               scale: 3,
                      //             ),
                      //           ],
                      //         ),
                      //       ],d
                      //     ),
                      //   ),
                      // )

                    ],
                  ),
                  SizedBox(height: height / 75,),
                  Row(
                    children: [
                      SizedBox(
                        child: Row(
                          children: [
                            Image(image: AssetImage(
                                'assets/icons/bottleOutlined.png'),
                              width: width / 200,),
                            SizedBox(width: width / 192,),
                            Text_Widget(text: '${executiveData.requiredBottles}',
                              fontSize: width / 137.14,
                              fontweight: wt500,)
                          ],
                        ),
                      ),
                      SizedBox(width: width / 80,),
                      SizedBox(
                        child: Row(
                          children: [
                            Icon(CupertinoIcons.square_stack_3d_up,
                              color: black0000,
                              size: width / 106.66,),
                            SizedBox(width: width / 192,),
                            Text_Widget(text: '${executiveData.floor}',
                              fontSize: width / 137.14,
                              fontweight: wt500,)
                          ],
                        ),
                      ),
                      SizedBox(width: width / 80,),

                      SizedBox(
                        child: Row(
                          children: [
                            Icon(
                              Icons.bed_outlined, color: black0000,
                              size: width / 106.66,),
                            SizedBox(width: width / 192,),
                            Text_Widget(text: '${executiveData.roomNumber}',
                              fontSize: width / 137.14,
                              fontweight: wt500,)
                          ],
                        ),
                      ),
                      SizedBox(width: width / 80,),

                      SizedBox(
                        child: Row(
                          children: [
                            Image(image: AssetImage(
                                'assets/icons/location.png'),
                              width: width / 106.66,),
                            SizedBox(width: width / 192,),
                            Text_Widget(text: '${executiveData.region}',
                              fontSize: width / 137.14,
                              fontweight: wt500,)
                          ],
                        ),
                      ),
                      SizedBox(width: width / 80,),

                      SizedBox(
                        child: Row(
                          children: [
                            Image(image: AssetImage(
                                'assets/icons/route-03New.png'),
                              color: black0000,
                              width: width / 106.66,),
                            SizedBox(width: width / 192,),
                            Text_Widget(text: '${executiveData.route}',
                              fontSize: width / 137.14,
                              fontweight: wt500,)
                          ],
                        ),
                      ),
                      SizedBox(width: width / 80,),
                      Spacer(),
                      Text_Widget(text: '${salesPro.outputDateFormat.format(executiveData.enquiryDate)}',
                        fontSize: width / 137.14,
                        fontweight: wt500,)

                    ],
                  ),
                ],
              ),

            );
          },
        );
      }
    );
  }
}
