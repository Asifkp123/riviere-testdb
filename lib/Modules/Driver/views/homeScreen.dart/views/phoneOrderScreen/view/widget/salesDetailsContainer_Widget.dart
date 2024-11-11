import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../../Constants/fontSize.dart';
import '../../../../../../../../Constants/fontWeights.dart';
import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Widgets/buttonWidgets/containerButton_Widget.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../../../roomClipper.dart';

class SalesDetailsContainer_Widget extends StatelessWidget {
  final VoidCallback? onPressed;
  const SalesDetailsContainer_Widget({super.key,
    this.onPressed});

  @override
  Widget build(BuildContext context) {
    var height =MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<MainProvider>(
      builder: (context,value,child) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(horizontal:10,vertical: 10),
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
          child:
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
                child:
                Row(
                  children: [
                    Icon(Icons.circle,size: 14,color: greenCF08,),
                    Icon(Icons.remove_circle,size: 14,color: red30000,),
                    CircleAvatar(
                      backgroundColor: yellowD200,
                      radius: 6,
                      child: ImageIcon(AssetImage('assets/icons/markVacation_Img.png'),
                          color: whiteFFFF,size: 4),
                    ),
                  ],
                ),
              ),


            ],
          ),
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
              const Spacer(),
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
                    sizedBoxWT8,
                    Image.asset('assets/whatsAppButton.png',scale: 2,),
                    sizedBoxWT8,
                    Image.asset('assets/callButton.png',scale: 2,),

                  ],
                ),
              ),
            ],
          ),
          sizedBoxHT15,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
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
              const Spacer(),
              Text_Widget(text: '6.5 AED',
                fontSize: font16,
                fontweight: wt600,
                color: blue3F9D,)
            ],
          ),
              if (value.isExpanded)
                Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(42),
                        color: greyF4F5,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 8,horizontal: 8),
                      child:
                      Column(
                        children: [
                          Row(
                            children: [
                              Text_Widget(text: 'Deposit Amount', fontSize: font14),
                              Text_Widget(text: '30', fontSize: font14),

                            ],
                          )
                        ],
                      ),

                    ),
                    Container(
                      margin:EdgeInsets.only(top: 16),
                      padding: EdgeInsets.symmetric(horizontal: 12,vertical: 13),
                      decoration:
                      BoxDecoration(
                        color: whiteFFFF,
                        borderRadius:
                        BorderRadius.circular(24),
                      ),
                      child:
                      Column(
                        children: [
                          sizedBoxHT3,

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: 'Five Gallon Bottle ( 4 Item)',
                                fontSize: font14,),
                              Text_Widget(
                                text: '112.5 AED',
                                fontSize: font14,),
                            ],
                          ),
                          sizedBoxHT5,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: 'Free of Cost ( 1 Item )',
                                fontSize: font14,),
                              Text_Widget(
                                text: '0 AED',
                                fontSize: font14,),
                            ],
                          ),
                          sizedBoxHT5,

                        ],
                      ),
                    ),
                  ],
                ),
              InkWell(
                onTap: () {
                  value.toggle(); // Toggle function from provider
                },
                child: Container(
                    margin: EdgeInsets.only(top: 8),
                    padding: const EdgeInsets.all(4),
                    width: width / 1.2,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: blueF3FF,),
                    child: Text_Widget(
                      text: value.isExpanded
                          ? 'Show Less'
                          : 'Show More',
                      fontSize: font9,
                      color: blue3F9D,
                      fontweight: wt500,)


                ),
              ),


            ],
          ),

        );
      }
    );
  }
}
