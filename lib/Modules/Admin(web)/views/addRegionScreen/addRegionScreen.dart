import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/widgets/alertBox/confirmDeleteBox.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class AddRegionScreen extends StatelessWidget {
  String from,oldId;
  AddRegionScreen({super.key,
    required this.from,
    required this.oldId
  });
  List customerType = ['Dubai', 'Abu Dhabi', 'Sharjah', 'Ajman', 'Al Ain'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Padding(
        padding: const EdgeInsets.only(left: 10.0),
        child: Consumer<AdminController>(
          builder: (context,value,child) {
            return Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 8),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          spreadRadius: 1,
                          blurRadius: 2,
                          offset: const Offset(0, 4), // changes position of shadow
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "Add Customer Type",
                          fontSize: 22,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                  ),

                  Container(
                    padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return Wrap(
                          spacing: 16, // Space between containers horizontally
                          runSpacing: 16, // Space between rows
                          children: value.regionList.map((region) {
                            return ConstrainedBox(
                              constraints: BoxConstraints(
                                minWidth: 250, // Default width
                                maxWidth: constraints.maxWidth, // Expands if needed
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: blueF3FF,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 30),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min, // Wrap content
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Text(
                                         region.regionName,style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,

                                        fontFamily: GoogleFonts.poppins().fontFamily
                                      ),

                                        overflow: TextOverflow.ellipsis,
                                        softWrap: true,

                                      ),
                                    ),
                                    Row(
                                      children: [
                                        sizedBoxWT5,
                                        Container(
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            border: Border.all(color: black1111),
                                          ),
                                          child: IconButton(
                                            style: IconButton.styleFrom(
                                              backgroundColor: whiteFFFF,
                                            ),
                                            onPressed: () {
                                              value.editRegionForAdmin(region.id);
                                            },
                                            icon: Image.asset("assets/icons/editbutton.png", scale: 4),
                                          ),
                                        ),
                                        sizedBoxWT5,
                                        Container(
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            border: Border.all(color: black1111),
                                          ),
                                          child: IconButton(
                                            style: IconButton.styleFrom(
                                              backgroundColor: whiteFFFF,
                                            ),
                                            onPressed: () {
                                              showDeleteConfirmationDialog( context, region.id,"deleteRegion");
                                              // value.deleteRegionForAdmin(region.id);
                                            },
                                            icon: Image.asset("assets/icons/deletebutton.png", scale: 4),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      },
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        width: 300,
                        child: TextField(
                          controller: value.addRegionController,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: greyF4F5,
                            border: OutlineInputBorder(borderSide: BorderSide.none),
                            hintText: 'Enter New Region',
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 50,
                        child: FloatingActionButton(
                          backgroundColor: whiteFFFF,
                          onPressed: () {
                            if(value.editingRegionId?.isNotEmpty??false){
                              value.addRegionForAdmin("EDIT", value.editingRegionId??"");
                            }
                            else{
                              value.addRegionForAdmin("NEW","" );
                            }

                            value.clearRegionForAdmin();
                            value.editingRegionId="";
                          },
                          shape: CircleBorder(side: BorderSide(color: blue3F9D)),
                          child: Icon(
                            color: blue3F9D,
                            Icons.add,
                            size: 30,
                          ),
                        ),
                      )
                    ],
                  ),
                ],
              ),
            );
          }
        ),
      ),
    );
  }
}

 // class CustomerContainer extends StatelessWidget {
//   const CustomerContainer({super.key, required this.title,required this.delete});
//   final String title;
//   final VoidCallback delete;
//   @override
//   Widget build(BuildContext context) {
//     return
//       Container(
//       width: 250,
//       decoration: BoxDecoration(
//         color: blueF3FF,
//         borderRadius: BorderRadius.circular(4),
//       ),
//       padding: EdgeInsets.symmetric(vertical: 12, horizontal: 30),
//       child: Center(
//           child: Row(
//             children: [
//               Text_Widget(
//                       text: title,
//                       fontSize: 16,
//                       fontweight: wt500,
//                     ),
//               IconButton(
//                   onPressed:
//                     delete,
//
//                   icon: Icon(Icons.delete))
//             ],
//           )),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
//
// class AddRegionScreen extends StatelessWidget {
//   String from,oldId;
//   AddRegionScreen({super.key,
//     required this.from,
//     required this.oldId
//   });
//   List customerType = ['Dubai', 'Abu Dhabi', 'Sharjah', 'Ajman', 'Al Ain'];
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: whiteFFFF,
//       body: Padding(
//         padding: const EdgeInsets.only(left: 10.0),
//         child: Consumer<AdminController>(
//           builder: (context,value,child) {
//             return Container(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Container(
//                     padding: EdgeInsets.symmetric(vertical: 20, horizontal: 8),
//                     decoration: BoxDecoration(
//                       color: whiteFFFF,
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.grey.withOpacity(0.1),
//                           spreadRadius: 1,
//                           blurRadius: 2,
//                           offset: const Offset(0, 4), // changes position of shadow
//                         ),
//                       ],
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       children: [
//                         Text_Widget(
//                           text: "Add Customer Type",
//                           fontSize: 22,
//                           fontweight: wt500,
//                         ),
//                       ],
//                     ),
//                   ),
//
//                   Container(
//                     padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
//                     child: LayoutBuilder(
//                       builder: (context, constraints) {
//                         return Wrap(
//                           spacing: 16, // Space between containers horizontally
//                           runSpacing: 16, // Space between rows
//                           children: value.regionList.map((region) {
//                             return ConstrainedBox(
//                               constraints: BoxConstraints(
//                                 minWidth: 250, // Default width
//                                 maxWidth: constraints.maxWidth, // Expands if needed
//                               ),
//                               child: Container(
//                                 decoration: BoxDecoration(
//                                   color: blueF3FF,
//                                   borderRadius: BorderRadius.circular(4),
//                                 ),
//                                 padding: EdgeInsets.symmetric(vertical: 12, horizontal: 30),
//                                 child: Row(
//                                   mainAxisSize: MainAxisSize.min, // Wrap content
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Flexible(
//                                       child: Text(
//                                          region.regionName,style: TextStyle(
//                                         fontSize: 16,
//                                         fontWeight: FontWeight.w500,
//
//                                         fontFamily: GoogleFonts.poppins().fontFamily
//                                       ),
//
//                                         overflow: TextOverflow.ellipsis,
//                                         softWrap: true,
//
//                                       ),
//                                     ),
//                                     Row(
//                                       children: [
//                                         sizedBoxWT5,
//                                         Container(
//                                           decoration: BoxDecoration(
//                                             shape: BoxShape.circle,
//                                             border: Border.all(color: black1111),
//                                           ),
//                                           child: IconButton(
//                                             style: IconButton.styleFrom(
//                                               backgroundColor: whiteFFFF,
//                                             ),
//                                             onPressed: () {
//                                               value.editRegionForAdmin(region.id);
//                                             },
//                                             icon: Image.asset("assets/icons/editbutton.png", scale: 4),
//                                           ),
//                                         ),
//                                         sizedBoxWT5,
//                                         Container(
//                                           decoration: BoxDecoration(
//                                             shape: BoxShape.circle,
//                                             border: Border.all(color: black1111),
//                                           ),
//                                           child: IconButton(
//                                             style: IconButton.styleFrom(
//                                               backgroundColor: whiteFFFF,
//                                             ),
//                                             onPressed: () {
//                                               value.deleteRegionForAdmin(region.id);
//                                             },
//                                             icon: Image.asset("assets/icons/deletebutton.png", scale: 4),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             );
//                           }).toList(),
//                         );
//                       },
//                     ),
//                   ),
//                   ///old code
//                   // Container(
//                   //   padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
//                   //   child: LayoutBuilder(
//                   //     builder: (context, constraints) {
//                   //       return Wrap(
//                   //         spacing: 16, // Space between containers horizontally
//                   //         runSpacing: 16, // Space between rows
//                   //         children: value.regionList.map((region) {
//                   //           return Container(
//                   //             width: 250, // Fixed width for each item
//                   //             decoration: BoxDecoration(
//                   //               color: blueF3FF,
//                   //               borderRadius: BorderRadius.circular(4),
//                   //             ),
//                   //             padding: EdgeInsets.symmetric(vertical: 12, horizontal: 30),
//                   //             child: Row(
//                   //               mainAxisSize: MainAxisSize.min, // Wrap content
//                   //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   //               children: [
//                   //                 Text_Widget(
//                   //                   text: region.regionName,
//                   //                   fontSize: 16,
//                   //                   fontweight: wt500,
//                   //                 ),
//                   //                 Row(
//                   //                   children: [
//                   //                     Container(
//                   //                       decoration: BoxDecoration(
//                   //                         shape: BoxShape.circle,
//                   //                         border: Border.all(color: black1111),
//                   //                       ),
//                   //                       child: IconButton(
//                   //                         style: IconButton.styleFrom(
//                   //                           backgroundColor: whiteFFFF,
//                   //                         ),
//                   //                         onPressed: () {
//                   //                           value.deleteRegionForAdmin(region.id);
//                   //                         },
//                   //                         icon: Image.asset("assets/icons/editbutton.png", scale: 4),
//                   //                       ),
//                   //                     ),
//                   //                     sizedBoxWT5,
//                   //                     Container(
//                   //                       decoration: BoxDecoration(
//                   //                         shape: BoxShape.circle,
//                   //                         border: Border.all(color: black1111),
//                   //                       ),
//                   //                       child: IconButton(
//                   //                         style: IconButton.styleFrom(
//                   //                           backgroundColor: whiteFFFF,
//                   //                         ),
//                   //                         onPressed: () {
//                   //                           value.deleteRegionForAdmin(region.id);
//                   //                         },
//                   //                         icon: Image.asset("assets/icons/deletebutton.png", scale: 4),
//                   //                       ),
//                   //                     ),
//                   //                   ],
//                   //                 ),
//                   //               ],
//                   //             ),
//                   //           );
//                   //         }).toList(),
//                   //       );
//                   //     },
//                   //   ),
//                   // ),
//
//
//
//
//                   Row(
//                     children: [
//                       Container(
//                         padding: EdgeInsets.symmetric(horizontal: 16),
//                         width: 300,
//                         child: TextField(
//                           controller: value.addRegionController,
//                           decoration: InputDecoration(
//                             filled: true,
//                             fillColor: greyF4F5,
//                             border: OutlineInputBorder(borderSide: BorderSide.none),
//                             hintText: 'Enter New Region',
//                           ),
//                         ),
//                       ),
//                       SizedBox(
//                         height: 50,
//                         child: FloatingActionButton(
//                           backgroundColor: whiteFFFF,
//                           onPressed: () {
//                             if(from=="NEW"){
//                               value.addRegionForAdmin("NEW", "");
//                             }
//                             else{
//                               value.addRegionForAdmin(from,oldId );
//                             }
//
//                             value.clearRegionForAdmin();
//                           },
//                           shape: CircleBorder(side: BorderSide(color: blue3F9D)),
//                           child: Icon(
//                             color: blue3F9D,
//                             Icons.add,
//                             size: 30,
//                           ),
//                         ),
//                       )
//                     ],
//                   ),
//                 ],
//               ),
//             );
//           }
//         ),
//       ),
//     );
//   }
// }
//
// // class CustomerContainer extends StatelessWidget {
// //   const CustomerContainer({super.key, required this.title,required this.delete});
// //   final String title;
// //   final VoidCallback delete;
// //   @override
// //   Widget build(BuildContext context) {
// //     return
// //       Container(
// //       width: 250,
// //       decoration: BoxDecoration(
// //         color: blueF3FF,
// //         borderRadius: BorderRadius.circular(4),
// //       ),
// //       padding: EdgeInsets.symmetric(vertical: 12, horizontal: 30),
// //       child: Center(
// //           child: Row(
// //             children: [
// //               Text_Widget(
// //                       text: title,
// //                       fontSize: 16,
// //                       fontweight: wt500,
// //                     ),
// //               IconButton(
// //                   onPressed:
// //                     delete,
// //
// //                   icon: Icon(Icons.delete))
// //             ],
// //           )),
// //     );
// //   }
// // }
