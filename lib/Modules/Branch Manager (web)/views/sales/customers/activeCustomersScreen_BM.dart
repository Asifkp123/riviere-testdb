
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/customers/showDialogBox/showAddNewCustomerDialog.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/SizedBox.dart';

class ActiveCustomersScreenBm extends StatelessWidget {
  const ActiveCustomersScreenBm({super.key});

  @override
  Widget  build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;


    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical:37.5 ),
            child: Row(
              children: [
                Text_Widget(
                    text: 'Customers',
                    fontSize: font18,fontweight: wt500,),
                Spacer(),

                InkWell(
                  onTap: () {showAddNewCustomerDialog(context);},
                  child: Container(
                      padding: EdgeInsets.symmetric(horizontal: width/192,vertical:6),
                    decoration: BoxDecoration(
                        borderRadius:  BorderRadius.circular(width/64),
                       color: blue3F9D
                    ),
                    child: Row(
                      children: [
                        Icon(CupertinoIcons.add_circled,color: whiteFFFF,size: width/128,),
                        SizedBox(width: width/384,),
                        Text_Widget(text: 'Add  New Customer', fontSize: width/137,color: whiteFFFF,)
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 16,
                mainAxisExtent:240
            ),

            shrinkWrap: true,
            itemCount: 6,
            itemBuilder: (context, index) {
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
                          width:200,
                          padding: EdgeInsets.symmetric(horizontal: width/240,vertical: height/236),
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
                        Text_Widget(text: 'Muhammed Irfan',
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
                        Text_Widget(text: 'Shadiya Buliding - 101 A',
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
                        Text_Widget(text: '055 748 3347',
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
                                        'assets/icons/idIcon.png'),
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
                                    Text_Widget(text: '6.5 AED',
                                      fontSize: width / 137.14,
                                      fontweight: wt500,),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),


                        //SizedBox(width: width / 80,),
                        Expanded(
                          child: SizedBox(
                            child:
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Image.asset(
                                      'assets/mapButton.png',
                                      scale: 3,
                                    ),
                                    sizedBoxWT20,
                                    Image.asset(
                                      'assets/whatsAppButton.png',
                                      scale: 3  ,
                                    ),
                                    sizedBoxWT20,
                                    Image.asset(
                                      'assets/callButton.png',
                                      scale: 3,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        )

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
                              Text_Widget(text: '2',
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
                              Text_Widget(text: '5',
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
                              Text_Widget(text: '306',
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
                              Text_Widget(text: 'Ajman',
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
                              Text_Widget(text: '2',
                                fontSize: width / 137.14,
                                fontweight: wt500,)
                            ],
                          ),
                        ),
                        SizedBox(width: width / 80,),
                        Spacer(),
                        Text_Widget(text: '05-07-2024',
                          fontSize: width / 137.14,
                          fontweight: wt500,)

                      ],
                    ),
                  ],
                ),

              );
            },
          ),



        ],
      ),
    );
  }
}
