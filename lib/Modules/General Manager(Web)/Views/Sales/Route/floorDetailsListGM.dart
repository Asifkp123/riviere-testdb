import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/salesControllerGM.dart';
class FloorDetailsListGM extends StatelessWidget {
  const FloorDetailsListGM({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return ListView.builder(
      itemCount: 2, // Replace with the actual number of items
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.symmetric(vertical: height / 94),
          padding: EdgeInsets.all(width / 160),
          decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(width / 106.66),
            border: Border.all(color: whiteEBEB),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 200,
                padding: EdgeInsets.symmetric(
                    horizontal: width / 240, vertical: height / 236),
                decoration: BoxDecoration(
                  color: blueF3FF,
                  borderRadius: BorderRadius.circular(width / 106.66),
                  border: Border.all(color: whiteEBEB),
                ),
                child: Row(
                  children: [
                    Icon(CupertinoIcons.person, color: blue3F9D, size: width / 192),
                    SizedBox(width: width / 192),
                    Text_Widget(
                      text: 'Residence Customer',
                      fontSize: width / 192,
                      color: blue3F9D,
                    ),
                  ],
                ),
              ),
              SizedBox(height: height / 94),
              Row(
                children: [
                  Image(
                    image: AssetImage('assets/icons/person2_Icon.png'),
                    width: width / 106.66,
                  ),
                  SizedBox(width: width / 192),
                  Text_Widget(
                    text: 'Muhammed Irfan',
                    fontSize: width / 137.14,
                    fontweight: wt500,
                  ),
                ],
              ),
              SizedBox(height: height / 75),
              Row(
                children: [
                  Icon(
                    Icons.corporate_fare_outlined,
                    color: black0000,
                    size: width / 106.66,
                  ),
                  SizedBox(width: width / 192),
                  Text_Widget(
                    text: 'Shadiya Building - 101 A',
                    fontSize: width / 137.14,
                    fontweight: wt500,
                  ),
                ],
              ),
              SizedBox(height: height / 75),
              Row(
                children: [
                  Icon(
                    Icons.phone_outlined,
                    color: black0000,
                    size: width / 106.66,
                  ),
                  SizedBox(width: width / 192),
                  Text_Widget(
                    text: '055 748 3347',
                    fontSize: width / 137.14,
                    fontweight: wt500,
                  ),
                ],
              ),
              SizedBox(height: height / 75),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    child: Row(
                      children: [
                        Image(
                          image: AssetImage('assets/web/icons/idIcon.png'),
                          width: width / 100,
                        ),
                        SizedBox(width: width / 192),
                        Text_Widget(
                          text: 'ID987654',
                          fontSize: width / 137.14,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    child: SizedBox(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end
                        ,
                        children: [
                          Image.asset(
                            'assets/mapButton.png',
                            scale: 2.8,
                          ),
                          sizedBoxWT5,
                          Image.asset(
                            'assets/whatsAppButton.png',
                            scale: 2.8,
                          ),
                          sizedBoxWT5,
                          Image.asset(
                            'assets/callButton.png',
                            scale: 2.8,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: height / 75),
              Row(
                children: [
                  SizedBox(
                    child: Row(
                      children: [
                        Image(
                          image: AssetImage('assets/icons/bottleOutlined.png'),
                          width: width / 200,
                        ),
                        SizedBox(width: width / 192),
                        Text_Widget(
                          text: '2',
                          fontSize: width / 137.14,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: width / 80),
                  SizedBox(
                    child: Row(
                      children: [
                        Icon(
                          CupertinoIcons.square_stack_3d_up,
                          color: black0000,
                          size: width / 106.66,
                        ),
                        SizedBox(width: width / 192),
                        Text_Widget(
                          text: '5',
                          fontSize: width / 137.14,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: width / 80),
                  SizedBox(
                    child: Row(
                      children: [
                        Icon(
                          Icons.bed_outlined,
                          color: black0000,
                          size: width / 106.66,
                        ),
                        SizedBox(width: width / 192),
                        Text_Widget(
                          text: '306',
                          fontSize: width / 137.14,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: width / 80),
                  SizedBox(
                    child: Row(
                      children: [
                        Image(
                          image: AssetImage('assets/icons/route-03New.png'),
                          color: black0000,
                          width: width / 106.66,
                        ),
                        SizedBox(width: width / 192),
                        Text_Widget(
                          text: '109',
                          fontSize: width / 137.14,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: width / 80),
                  Spacer(),
                  SizedBox(
                    child: Text_Widget(
                      text: '05-07-2024',
                      fontSize: width / 137.14,
                      fontweight: wt500,
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

// class FloorDetailsListGM extends StatelessWidget {
//   const FloorDetailsListGM({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     var width = MediaQuery.of(context).size.width;
//     var height = MediaQuery.of(context).size.height;
//     return MasonryGridView(
//
//       gridDelegate:  SliverSimpleGridDelegateWithFixedCrossAxisCount(
//
//         crossAxisCount: 1,),
//       mainAxisSpacing: 4,
//       crossAxisSpacing: 2,
//
//       shrinkWrap:  true,
//       children: [
//         Container(
//           padding: EdgeInsets.all(width / 160),
//           decoration: BoxDecoration(
//               color: whiteFFFF,
//               borderRadius: BorderRadius.circular(width / 106.66),
//               border: Border.all(color: whiteEBEB)),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Container(
//                 width:200,
//                 padding: EdgeInsets.symmetric(horizontal: width/240,vertical: height/236),
//                 decoration: BoxDecoration(
//                     color: blueF3FF,
//                     borderRadius: BorderRadius.circular(width / 106.66),
//                     border: Border.all(color: whiteEBEB)),
//
//                 child:Row(
//                   children: [
//                     Icon(CupertinoIcons.person,color: blue3F9D,size: width/192),
//                     SizedBox(width: width/192,),
//                     Text_Widget(text: 'Residence Costumer', fontSize: width/192,color: blue3F9D)
//                   ],
//                 ) ,
//
//               ),
//               SizedBox(height: height/94,),
//               Row(
//                 children: [
//                   Image(image: AssetImage(
//                       'assets/icons/person2_Icon.png'),
//                     width: width / 106.66,),
//                   SizedBox(width: width / 192,),
//                   Text_Widget(text: 'Muhammed Irfan',
//                     fontSize: width / 137.14,
//                     fontweight: wt500,)
//                 ],
//               ),
//               SizedBox(height: height / 75,),
//               Row(
//                 children: [
//                   Icon(Icons.corporate_fare_outlined,
//                     color: black0000, size: width / 106.66,),
//                   SizedBox(width: width / 192,),
//                   Text_Widget(text: 'Shadiya Buliding - 101 A',
//                     fontSize: width / 137.14,
//                     fontweight: wt500,),
//                 ],
//               ),
//               SizedBox(height: height / 75,),
//
//               Row(
//                 children: [
//                   Icon(Icons.phone_outlined, color: black0000,
//                     size: width / 106.66,),
//                   SizedBox(width: width / 192,),
//                   Text_Widget(text: '055 748 3347',
//                     fontSize: width / 137.14,
//                     fontweight: wt500,),
//                 ],
//               ),
//               SizedBox(height: height / 75,),
//
//               Row(
//                 children: [
//                   SizedBox(
//                     child: Row(
//                       // mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Image(image: AssetImage(
//                             'assets/web/icons/idIcon.png'),
//                           width: width / 200,),
//                         SizedBox(width: width / 192,),
//                         Text_Widget(text: 'ID987654',
//                           fontSize: width / 137.14,
//                           fontweight: wt500,)
//                       ],
//                     ),
//                   ),
//                   Spacer(),
//
//                   // SizedBox(width: width / 80,),
//                   //
//                   // SizedBox(
//                   //   child: Row(
//                   //     children: [
//                   //       Image(image: AssetImage(
//                   //           'assets/icons/img.png'
//                   //       ),
//                   //         width: width / 200,),
//                   //       SizedBox(width: width / 192,),
//                   //       Text_Widget(text: '6.5 AED',
//                   //         fontSize: width / 137.14,
//                   //         fontweight: wt500,),
//                   //     ],
//                   //   ),
//                   // ),
//                   // //SizedBox(width: width / 80,),
//                   // Expanded(child: Icon(CupertinoIcons.minus_circle_fill,color: red30000,size: 10,)),
//
//
//                   Expanded(
//                     child: SizedBox(
//                       child:
//                       Row(
//                         children: [
//
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                             children: [
//                               Image.asset(
//                                 'assets/mapButton.png',
//                                 scale: 2.8,
//                               ),
//                               sizedBoxWT5,
//                               Image.asset(
//                                 'assets/whatsAppButton.png',
//                                 scale: 2.8,
//                               ),
//                               sizedBoxWT5,
//                               Image.asset(
//                                 'assets/callButton.png',
//                                 scale: 2.8,
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   )
//
//                 ],
//               ),
//
//               SizedBox(height: height / 75,),
//               Row(
//                 children: [
//                   SizedBox(
//                     child: Row(
//                       children: [
//                         Image(image: AssetImage(
//                             'assets/icons/bottleOutlined.png'),
//                           width: width / 200,),
//                         SizedBox(width: width / 192,),
//                         Text_Widget(text: '2',
//                           fontSize: width / 137.14,
//                           fontweight: wt500,)
//                       ],
//                     ),
//                   ),
//                   SizedBox(width: width / 80,),
//                   SizedBox(
//                     child: Row(
//                       children: [
//                         Icon(CupertinoIcons.square_stack_3d_up,
//                           color: black0000,
//                           size: width / 106.66,),
//                         SizedBox(width: width / 192,),
//                         Text_Widget(text: '5',
//                           fontSize: width / 137.14,
//                           fontweight: wt500,)
//                       ],
//                     ),
//                   ),
//                   SizedBox(width: width / 80,),
//
//                   SizedBox(
//                     child: Row(
//                       children: [
//                         Icon(
//                           Icons.bed_outlined, color: black0000,
//                           size: width / 106.66,),
//                         SizedBox(width: width / 192,),
//                         Text_Widget(text: '306',
//                           fontSize: width / 137.14,
//                           fontweight: wt500,)
//                       ],
//                     ),
//                   ),
//                   SizedBox(width: width / 80,),
//
//                   SizedBox(
//                     child: Row(
//                       children: [
//                         Image(image: AssetImage(
//                             'assets/icons/route-03New.png'),
//                           color: black0000,
//                           width: width / 106.66,),
//                         SizedBox(width: width / 192,),
//                         Text_Widget(text: '109',
//                           fontSize: width / 137.14,
//                           fontweight: wt500,)
//                       ],
//                     ),
//                   ),
//
//
//                 ],
//               ),
//             ],
//           ),
//
//         ),
//
//
//       ],
//     );
//   }
// }
