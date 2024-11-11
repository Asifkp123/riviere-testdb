import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/buttonWidgets/containerButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../roomClipper.dart';

class FollowUpHomeContainer_Widget extends StatelessWidget {
  final VoidCallback? onPressed;
  const FollowUpHomeContainer_Widget({super.key,
    this.onPressed});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(

      padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 15),
      margin: const EdgeInsets.only(left: 16,right: 16,top: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color:whiteFFFF,),
      child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      //  constraints: BoxConstraints(maxWidth: width/1.8,),
                      decoration: BoxDecoration(
                        color: blueF3FF,
                        borderRadius: BorderRadius.circular(16),),
                      child: Row(
                        children: [
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 3),
                            child: Icon(CupertinoIcons.person,
                              color: blue3F9D,size: 13, ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 3,bottom: 3,left: 5),
                            child: Text_Widget(text: 'Residency Customer',
                              fontSize: font11,
                              color: blue3F9D,),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height:24 ,
                      width: 43,
                      child: ContainerButton_Widget(label: 'Edit',
                        backgroundColor: blue3F9D,
                        fontSize: font10,

                        onPressed:onPressed??(){},
                        // width: width/5.5,
                      ),
                    )
                    // height: height/100,)
                  ],
                ),
                sizedBoxHT8,
                Row(
                  mainAxisAlignment:MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 3),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        color:greyF3F3 ,
                      ),
                      child: Row(
                        children: [
                          Text_Widget(
                              text: 'Enquiry: ',
                              fontSize: font10),
                          Text_Widget(text: "05-07-2024", fontSize: font10)
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 3),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        color:greyF3F3 ,
                      ),
                      child: Row(
                        children: [
                          Text_Widget(
                              text: 'Follow Up: ',
                              fontSize: font10),
                          Text_Widget(text: "05-07-2024", fontSize: font10)
                        ],
                      ),
                    )
                  ],
                ),
                sizedBoxHT8,
                sizedBoxHT8,
                Row(
                  children: [
                    const Icon(Icons.corporate_fare_outlined,
                      color: black0000,
                      size: 24,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: Text_Widget(
                        text: 'Demo Building Name',
                        fontSize: font14,
                        fontweight: wt500,),
                    )
                  ],
                ),
                sizedBoxHT15,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    SizedBox(
                      child: Column(
                        children: [
                          ClipPath(
                            clipper: RoomClipper(),
                            child: Container(
                              height:height/13,
                              width: width/6,
                              decoration: const BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(15),
                                  topRight: Radius.circular(15),
                                ),
                                color: blue8ED0,),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text_Widget(text: 'Room',
                                    fontSize: font14,
                                    color: whiteFFFF,
                                  ),
                                  Text_Widget(
                                    text: '306',
                                    fontSize: 20,
                                    fontweight: wt700,
                                    color: whiteFFFF,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          sizedBoxHT10,
                          ClipPath(
                            clipper: BottomCenterCurveClipper(),
                            child: Container(
                              height:height/30,
                              width: width/6,
                              decoration:const BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(15),
                                  bottomRight: Radius.circular(15),
                                ),
                                color: blue8ED0,),
                              child:
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const ImageIcon(AssetImage('assets/icons/waterBottleIcon.png'),
                                    color:whiteFFFF ,
                                    size: 11,),
                                  Text_Widget(
                                    text: '5',
                                    fontSize: font14,
                                    color: whiteFFFF,
                                    fontweight: wt500,),
                                ],
                              ),),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(42),
                              color: greyF4F5,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 8,horizontal: 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                sizedBoxWT10,
                                SizedBox(
                                  width: width*.38,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(text: 'tMuhammed Faris kk',
                                          fontSize: font10),
                                      Text_Widget(text: '055 7483347 ',
                                        fontSize: font10,
                                        color: grey5A5A,),
                                      Text_Widget(text: 'J14602',
                                        fontSize: font10,
                                        color: grey5A5A,),
                                    ],
                                  ),
                                ),
                                Image.asset('assets/mapButton.png',),
                                sizedBoxWT10,
                                Image.asset('assets/whatsAppButton.png',scale: 2,),
                                sizedBoxWT10,
                                Image.asset('assets/callButton.png',scale: 2,),

                              ],
                            ),
                          ),
                          sizedBoxHT10,
                          SizedBox(
                            width: width/1.53,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  margin: const EdgeInsets.symmetric(horizontal: 6),
                                  padding: const EdgeInsets.symmetric(vertical: 5,
                                      horizontal: 8),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(42),
                                    color: greyF4F5,
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.corporate_fare_outlined,
                                        color:black0000 ,
                                        size: 14,),
                                      const SizedBox(width: 2,),
                                      Text_Widget(text: '1025',
                                        fontSize: font14,
                                        fontweight: wt500,),
                                    ],
                                  ),
                                ),

                                Container(
                                      padding: const EdgeInsets.symmetric(vertical: 5,
                                           horizontal: 8),
                                       decoration: BoxDecoration(
                                         borderRadius: BorderRadius.circular(42),
                                         color: greyF4F5,
                                       ),
                                       child: Row(
                                         children: [
                                           const ImageIcon(AssetImage('assets/icons/stackIcon.png'),
                                             color:black0000 ,
                                             size: 14,),
                                           const SizedBox(width: 2,),
                                           Text_Widget(text: '5',
                                             fontSize: font14,
                                             fontweight: wt500,),
                                         ],
                                       ),
                                     ),
                                Spacer(),

                                Text_Widget(text: '6.5 AED',
                                  fontSize: font16,
                                  fontweight: wt600,
                                  color: blue3F9D,)

                              ],
                            ),
                          ),

                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),

          ]


      ),


    );
  }
}