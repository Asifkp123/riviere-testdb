// import 'package:dropdown_button2/dropdown_button2.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:medianet/constants/my_functions.dart';
// import 'package:medianet/constants/my_widgets.dart';
// import 'package:medianet/provider/main_provider.dart';
// import 'package:provider/provider.dart';
//
// import '../Constants/my_colors.dart';
// import '../model_class/enquiry_model.dart';
// import 'billboard_selection_screen.dart';
// import 'enquiry_screen.dart';
//
// class AddEnquiryDetailsScreen extends StatelessWidget {
//   String userid;
//   String username;
//   String loginPhoto;
//   List<String> adminAccessType;
//
//   AddEnquiryDetailsScreen(
//       {super.key,
//       required this.userid,
//       required this.username,
//       required this.loginPhoto,
//       required this.adminAccessType});
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: clFAFAFA, // clF6F6F6,
//       body: Consumer<MainProvider>(builder: (ctx, v, _) {
//         return v.changeEnquiryScreen.value == "addEnquiry"
//             ? AddEnquiryScreen(
//                 userid: userid,
//                 username: username,
//               )
//             : v.changeEnquiryScreen.value == "boardSelection"
//                 ? BillboardSelectionScreen()
//                 : EnquiryHomeScreen(
//                     adminid: userid,
//                     adminname: username,
//                     adminAccessType: adminAccessType,
//                     loginPhoto: loginPhoto,
//                   );
//       }),
//     );
//   }
// }
//
// class AddEnquiryScreen extends StatefulWidget {
//   final String userid;
//   final String username;
//
//   AddEnquiryScreen({super.key, required this.userid, required this.username});
//
//   @override
//   _AddEnquiryScreenState createState() => _AddEnquiryScreenState();
// }
//
// class _AddEnquiryScreenState extends State<AddEnquiryScreen>
//     with AutomaticKeepAliveClientMixin {
//   @override
//   bool get wantKeepAlive => true;
//   final formKey = GlobalKey<FormState>();
//
//   ///FocusNodes
//   FocusNode compNameFocus = FocusNode();
//
//   FocusNode compAddressFocus = FocusNode();
//
//   FocusNode persoNameFocus = FocusNode();
//
//   FocusNode phoneFocus = FocusNode();
//
//   FocusNode whatsappFocus = FocusNode();
//
//   FocusNode emailFocus = FocusNode();
//
//   FocusNode districtFocus = FocusNode();
//
//   FocusNode locationFocus = FocusNode();
//
//   FocusNode boardsCountFocus = FocusNode();
//
//   FocusNode sqftFocus = FocusNode();
//
//   FocusNode budgetFocus = FocusNode();
//
//   FocusNode campaignPeriodFocus = FocusNode();
//
//   FocusNode PriceRangeFocus = FocusNode();
//
//   FocusNode campStartDateFocus = FocusNode();
//
//   FocusNode remarksFocus = FocusNode();
//
//   FocusNode printingFocus = FocusNode();
//
//   @override
//   Widget build(BuildContext context) {
//     final List<String> labels = [
//       "1 Month",
//       "45 Days",
//       "3 Months",
//       "6 Months",
//       "1 Year",
//     ];
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//
//     return Scaffold(
//       backgroundColor: clF4F4F4, //clF6F6F6,
//       body: Padding(
//         padding:
//             EdgeInsets.symmetric(vertical: width / 36, horizontal: width / 30),
//         child: SizedBox(
//           child: Consumer<MainProvider>(builder: (context, val, child) {
//             return Form(
//               key: formKey,
//               child: FocusTraversalGroup(
//                 policy: OrderedTraversalPolicy(),
//                 child: Column(
//                   children: [
//                     Expanded(
//                       child: SingleChildScrollView(
//                         // dragStartBehavior: DragStartBehavior.down,
//                         // controller: val.dstctScrollCt,
//                         child: Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 15.0),
//                           child: SizedBox(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Row(
//                                   children: [
//                                     Consumer<MainProvider>(
//                                         builder: (context11, val1, child) {
//                                       return IconButton(
//                                           visualDensity: VisualDensity.compact,
//                                           padding: EdgeInsets.zero,
//                                           iconSize: 10,
//                                           alignment: Alignment.center,
//                                           onPressed: () async {
//                                             if (val1.enquiryTabIndex == 1) {
//                                               if (val1.pendingEnquiryCount !=
//                                                   '0') {
//                                                 // val1.isClick(val1.filterenquiryList.where((e)=>e.status == 'PENDING').toList()[0]);
//                                                 await val1.isClick(val1
//                                                     .filterenquiryList
//                                                     .firstWhere((e) =>
//                                                         e.status == 'PENDING'));
//                                                 val1.changeEnquiryPage(
//                                                     'enquiry');
//                                               }
//                                             } else if (val1.enquiryTabIndex ==
//                                                 2) {
//                                               val1.isclickEnq = false;
//                                               val1.Eid = '';
//                                               val1.notifyListeners();
//                                               val1.changeEnquiryPage('enquiry');
//                                             } else {
//                                               if (val1.filterenquiryList
//                                                   .isNotEmpty) {
//                                                 // val1.isClick(val1.filterenquiryList[0]);
//                                                 await val1.isClick(val1.Item!);
//                                                 val1.changeEnquiryPage(
//                                                     'enquiry');
//                                               }
//                                             }
//                                             // val1.isClick(val1.filterenquiryList[0]);
//                                           },
//                                           icon: Icon(
//                                             Icons.arrow_back_ios_new_rounded,
//                                           ));
//                                     }),
//                                     Consumer<MainProvider>(
//                                         builder: (context12, val2, child) {
//                                       return Text(
//                                         val2.isNewEnquiry
//                                             ? "Add Enquiry Details"
//                                             : "Edit Enquiry Details",
//                                         style: GoogleFonts.poppins(
//                                           fontWeight: FontWeight.w600,
//                                           fontSize: width / 100,
//                                           color: cl000000,
//                                         ),
//                                       );
//                                     }),
//                                   ],
//                                 ),
//                                 SizedBox(height: width / 50),
//                                 Row(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Expanded(
//                                       child: Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           CustomTextField(
//                                               text: "Company name*",
//                                               cntlr: val.compNameCT,
//                                               focusNode: compNameFocus,
//                                               nextFocusNode: persoNameFocus,
//                                               validator: (value) {
//                                                 if (value == null ||
//                                                     value.trim().isEmpty) {
//                                                   return 'Please enter Company name';
//                                                 }
//                                                 return null;
//                                               }),
//                                           CustomTextField(
//                                             text: "Company Address",
//                                             cntlr: val.compAddressCT,
//                                             focusNode: compAddressFocus,
//                                             nextFocusNode: emailFocus,
//                                           ),
//                                           CustomTextField(
//                                             text: "Phone number*",
//                                             prefix: "+91 ",
//                                             cntlr: val.phoneCT,
//                                             inputFormatters: [
//                                               FilteringTextInputFormatter
//                                                   .digitsOnly,
//                                               LengthLimitingTextInputFormatter(
//                                                   10),
//                                             ],
//                                             focusNode: phoneFocus,
//                                             nextFocusNode: whatsappFocus,
//                                             validator: (value) {
//                                               if (value!.trim().isEmpty) {
//                                                 return "*Required";
//                                               } else if (!RegExp(r'^[0-9+]+$')
//                                                       .hasMatch(value) ||
//                                                   value.length != 10) {
//                                                 return "Enter Correct Mobile Number";
//                                               } else {
//                                                 return null;
//                                               }
//                                             },
//                                           ),
//                                           Row(
//                                             children: [
//                                               Text(
//                                                 "Board Requirement ",
//                                                 style: GoogleFonts.poppins(
//                                                   fontWeight: FontWeight.w600,
//                                                   fontSize: width / 100,
//                                                   color: cl000000,
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                           const SizedBox(height: 15),
//                                           Column(
//                                             crossAxisAlignment:
//                                                 CrossAxisAlignment.start,
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.start,
//                                             children: [
//                                               Text(
//                                                 "District",
//                                                 style: GoogleFonts.poppins(
//                                                   fontWeight: FontWeight.w400,
//                                                   fontSize: width / 108,
//                                                   color: cl6F7482,
//                                                 ),
//                                               ),
//                                               SizedBox(
//                                                 height: width / 700,
//                                               ),
//                                               DistrictSelection(),
//                                             ],
//                                           ),
//                                           // CustomTextField(text: "Location",
//                                           //   cntlr: val.locationCT,
//                                           //   focusNode: locationFocus,
//                                           //   nextFocusNode: boardsCountFocus,
//                                           // ),
//
//                                           const SizedBox(height: 15),
//                                           RawKeyboardListener(
//                                             focusNode: FocusNode(),
//                                             onKey: (RawKeyEvent event) {
//                                               if (event is RawKeyDownEvent &&
//                                                   event.logicalKey ==
//                                                       LogicalKeyboardKey
//                                                           .enter) {
//                                                 sqftFocus.requestFocus();
//                                               }
//                                             },
//                                             child: CustomTextField(
//                                               text: "Number Of Boards",
//                                               cntlr: val.boradsnoCT,
//                                               focusNode: boardsCountFocus,
//                                               nextFocusNode: sqftFocus,
//
//                                               inputFormatters: [
//                                                 LengthLimitingTextInputFormatter(
//                                                     6),
//                                                 FilteringTextInputFormatter
//                                                     .digitsOnly
//                                               ],
//                                               // validator: (value) {
//                                               //   if (value == null || value.trim().isEmpty) {
//                                               //     return '*Required';
//                                               //   }
//                                               //   return null;
//                                               // }
//                                             ),
//                                           ),
//                                           RawKeyboardListener(
//                                             focusNode: FocusNode(),
//                                             onKey: (RawKeyEvent event) {
//                                               if (event is RawKeyDownEvent &&
//                                                   event.logicalKey ==
//                                                       LogicalKeyboardKey
//                                                           .enter) {
//                                                 val.lowPriceFocus
//                                                     .requestFocus();
//                                               }
//                                             },
//                                             child: CustomTextField(
//                                               text: "Budget", prefix: "₹",
//                                               cntlr: val.budgetCT,
//                                               focusNode: budgetFocus,
//                                               nextFocusNode: val.lowPriceFocus,
//                                               inputFormatters: [
//                                                 LengthLimitingTextInputFormatter(
//                                                     8),
//                                                 FilteringTextInputFormatter
//                                                     .digitsOnly
//                                               ],
//                                               onSubmitted: (value) {
//                                                 // Move focus to Low price and ensure it's visibly focused
//                                                 FocusScope.of(context)
//                                                     .requestFocus(
//                                                         val.lowPriceFocus);
//                                               },
//                                               // onEditingComplete: () {
//                                               //   // Move focus to the next focus node when Enter is pressed
//                                               //   val.lowPriceFocus.requestFocus();
//                                               // },
//                                               // validator: (value) {
//                                               //   if (value == null || value.trim().isEmpty) {
//                                               //     return '*Required';
//                                               //   }
//                                               //   return null;
//                                               // }
//                                             ),
//                                           ),
//                                           Text(
//                                             "Campaign Period",
//                                             style: GoogleFonts.poppins(
//                                               fontWeight: FontWeight.w400,
//                                               fontSize: width / 108,
//                                               color: cl6F7482,
//                                             ),
//                                           ),
//                                           const SizedBox(height: 8),
//                                           CampaignPeriodListView(
//                                             labels: labels,
//                                             initialFocusNode:
//                                                 campaignPeriodFocus,
//                                           ),
//                                           const SizedBox(height: 15),
//                                           CustomTextField(
//                                             text: "Remarks",
//                                             cntlr: val.remarksCT,
//                                             focusNode: remarksFocus,
//                                             nextFocusNode: printingFocus,
//                                             // validator: (value) {
//                                             //   if (value == null || value.trim().isEmpty) {
//                                             //     return '*Required';
//                                             //   }
//                                             //   return null;
//                                             // }
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                     SizedBox(
//                                       width: width / 25,
//                                     ),
//                                     Expanded(
//                                       child: Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: [
//                                           CustomTextField(
//                                               text: "Enquiry Person name*",
//                                               cntlr: val.personNameCT,
//                                               focusNode: persoNameFocus,
//                                               nextFocusNode: compAddressFocus,
//                                               validator: (value) {
//                                                 if (value == null ||
//                                                     value.trim().isEmpty) {
//                                                   return '*Required';
//                                                 }
//                                                 return null;
//                                               }),
//                                           CustomTextField(
//                                             text: "Email",
//                                             cntlr: val.mailCT,
//                                             textInputType:
//                                                 TextInputType.emailAddress,
//                                             focusNode: emailFocus,
//                                             nextFocusNode: phoneFocus,
//                                             // validator: (email) {
//                                             //   if (email == null ||
//                                             //       email.isEmpty) {
//                                             //     return "*Required";
//                                             //   } else if (!RegExp(
//                                             //       r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$')
//                                             //       .hasMatch(email)) {
//                                             //     return "Enter a valid email";
//                                             //   }
//                                             //   return null;
//                                             // },
//                                           ),
//                                           CustomTextField(
//                                             text: "WhatsApp number",
//                                             prefix: "+91 ",
//                                             cntlr: val.wtspNmbrCT,
//                                             focusNode: whatsappFocus,
//                                             nextFocusNode:
//                                                 val.focusEnquiryDistrictsNode,
//                                             inputFormatters: [
//                                               FilteringTextInputFormatter
//                                                   .digitsOnly,
//                                               LengthLimitingTextInputFormatter(
//                                                   10),
//                                             ],
//                                             // validator: (value) {
//                                             //   if (value!.trim().isEmpty) {
//                                             //     return "*Required";
//                                             //   } else if (!RegExp(r'^[0-9]+$')
//                                             //       .hasMatch(value) ||
//                                             //       value.length != 10) {
//                                             //     return "Enter Correct Mobile Number";
//                                             //   } else {
//                                             //     return null;
//                                             //   }
//                                             // },
//                                           ),
//                                           SizedBox(height: width / 50),
//                                           // CustomTextField(text: "Location",
//                                           //   cntlr: val.locationCT,
//                                           //   focusNode: locationFocus,
//                                           //   nextFocusNode: sqftFocus,// boardsCountFocus,
//                                           //   // validator: (value) {
//                                           //   //   if (value == null || value.trim().isEmpty) {
//                                           //   //     return '*Required';
//                                           //   //   }
//                                           //   //   return null;
//                                           //   // }
//                                           // ),
//                                           ///
//                                           // Text("District",
//                                           //   style: GoogleFonts.poppins(
//                                           //     fontWeight: FontWeight.w400,
//                                           //     fontSize: width / 108,
//                                           //     color: cl6F7482,
//                                           //   ),
//                                           // ),
//                                           // SizedBox(
//                                           //   height: width / 700,
//                                           // ),
//                                           // Focus(
//                                           //     focusNode: districtFocus,
//                                           //     onFocusChange: (hasFocus){
//                                           //       val.toggleDistrictDropdown();
//                                           //       if(!hasFocus){
//                                           //         boardsCountFocus!.requestFocus();
//                                           //       }
//                                           //     },
//                                           //     child: DistrictSelection()
//                                           // ),
//                                           ///city old without keyboard navigation
//                                           // Consumer<MainProvider>(
//                                           //     builder: (context41, valie10, child) {
//                                           //
//                                           //       return Visibility(
//                                           //         visible: valie10.selectedDistrictList.isNotEmpty,
//                                           //         child: Column(
//                                           //           crossAxisAlignment: CrossAxisAlignment.start,
//                                           //           children: [
//                                           //             Text("City",
//                                           //               style: GoogleFonts.poppins(
//                                           //                 fontWeight: FontWeight.w400,
//                                           //                 fontSize: width / 108,
//                                           //                 color: cl6F7482,
//                                           //               ),
//                                           //             ),
//                                           //             SizedBox(
//                                           //               height: width / 700,
//                                           //             ),
//                                           //             // Autocomplete<String>(
//                                           //             //   optionsBuilder: (TextEditingValue textEditingValue) {
//                                           //
//                                           //             //     return valie10.cityList
//                                           //             //         .where((city) => city.toLowerCase()
//                                           //             //         .contains(textEditingValue.text.toLowerCase()))
//                                           //             //         .toList();
//                                           //             //   },
//                                           //             //   displayStringForOption: (String option) => option,
//                                           //             //   onSelected: (String selectedCity) {
//                                           //             //
//                                           //             //     // Prevent scroll jump by wrapping in a microtask
//                                           //             //     Future.microtask(() {
//                                           //             //       // valie10.selectVendorName(selectedVendor.vendorName);
//                                           //             //       valie10.locationCT.text = selectedCity;
//                                           //             //       // valie10.notifyListeners();
//                                           //             //       // vendor = selectedVendor.vendorName;
//                                           //             //       // print("11111111 ${valie10.selectedVendorName}  $vendor");
//                                           //             //       // Don't unfocus, as this can cause scroll jump
//                                           //             //       // FocusScope.of(context).unfocus();
//                                           //             //     });
//                                           //             //
//                                           //             //   },
//                                           //             //   fieldViewBuilder: (BuildContext context,
//                                           //             //       TextEditingController fieldController,
//                                           //             //       FocusNode focusNode,
//                                           //             //       VoidCallback onFieldSubmitted) {
//                                           //             //
//                                           //             //     // Set initial text if there's a selected vendor
//                                           //             //     if (valie10.selectedCity != null && valie10.selectedCity!.isNotEmpty) {
//                                           //             //       fieldController.text = valie10.selectedCity!;
//                                           //             //       valie10.locationCT.text = fieldController.text;
//                                           //             //     }
//                                           //             //
//                                           //             //     fieldController.addListener(() {
//                                           //             //       valie10.locationCT.text = fieldController.text;
//                                           //             //
//                                           //             //     });
//                                           //             //
//                                           //             //     return MouseRegion(
//                                           //             //       child: Container(
//                                           //             //         height: width / 30,
//                                           //             //         decoration: BoxDecoration(
//                                           //             //             color: clFFFFFF,
//                                           //             //             borderRadius: BorderRadius.circular(4),
//                                           //             //             boxShadow: [
//                                           //             //               BoxShadow(
//                                           //             //                 color: cl000000.withOpacity(0.1),
//                                           //             //                 blurRadius: 5,
//                                           //             //               ),
//                                           //             //             ]
//                                           //             //         ),
//                                           //             //         child: TextField(
//                                           //             //           controller: fieldController,
//                                           //             //           focusNode: focusNode,
//                                           //             //           style: GoogleFonts.poppins(
//                                           //             //             fontSize: 14,
//                                           //             //             color: Colors.black,
//                                           //             //             fontWeight: FontWeight.w400,
//                                           //             //           ),
//                                           //             //           onChanged: (text) {
//                                           //             //             // Don't request focus here as it can cause scroll jumps
//                                           //             //             // focusNode.requestFocus();
//                                           //             //           },
//                                           //             //           decoration: InputDecoration(
//                                           //             //             fillColor: Colors.white,
//                                           //             //             filled: true,
//                                           //             //             hoverColor: Colors.white,
//                                           //             //             // prefixIcon: const Icon(Icons.search,
//                                           //             //             //     color: Color(0xFF202020)),
//                                           //             //             suffixIcon: //valie10.selectedVendorName != null && valie10.selectedVendorName!.isNotEmpty ?
//                                           //             //             InkWell(
//                                           //             //               onTap: () {
//                                           //             //                 fieldController.clear();
//                                           //             //                 valie10.locationCT.clear();
//                                           //             //                 valie10.selectedCity = '';
//                                           //             //                 // Don't request focus here
//                                           //             //                 focusNode.requestFocus();
//                                           //             //               },
//                                           //             //               child: const Icon(Icons.close,
//                                           //             //                   color: Color(0xFF202020)),
//                                           //             //             ),
//                                           //             //             // : SizedBox(),
//                                           //             //             hintText:'Search city',
//                                           //             //             hintStyle: TextStyle(
//                                           //             //               color: const Color(0xFF818181),
//                                           //             //               fontWeight: FontWeight.w400,
//                                           //             //               fontSize: width / 108,
//                                           //             //             ),
//                                           //             //             border: OutlineInputBorder(
//                                           //             //               borderSide: BorderSide.none,
//                                           //             //               borderRadius: BorderRadius.circular(4),
//                                           //             //             ),
//                                           //             //             enabledBorder: OutlineInputBorder(
//                                           //             //               borderSide: BorderSide.none,
//                                           //             //               borderRadius: BorderRadius.circular(4),
//                                           //             //             ),
//                                           //             //             focusedBorder: OutlineInputBorder(
//                                           //             //               borderSide: BorderSide.none,
//                                           //             //               borderRadius: BorderRadius.circular(4),
//                                           //             //             ),
//                                           //             //           ),
//                                           //             //         ),
//                                           //             //       ),
//                                           //             //     );
//                                           //             //   },
//                                           //             //   optionsViewBuilder: (BuildContext context,
//                                           //             //       AutocompleteOnSelected<String> onSelected,
//                                           //             //       Iterable<String> options) {
//                                           //             //     return Align(
//                                           //             //       alignment: Alignment.topLeft,
//                                           //             //       child: Material(
//                                           //             //         child: Container(
//                                           //             //           width: MediaQuery.of(context).size.width/3,
//                                           //             //           height: 200,
//                                           //             //           color: Colors.white,
//                                           //             //           padding: const EdgeInsets.only(bottom: 25, top: 10),
//                                           //             //           child: ListView.builder(
//                                           //             //             padding: const EdgeInsets.symmetric(horizontal: 10.0),
//                                           //             //             itemCount: options.length,
//                                           //             //             itemBuilder: (BuildContext context, int index) {
//                                           //             //               final option = options.elementAt(index);
//                                           //             //               return GestureDetector(
//                                           //             //                 onTap: () {
//                                           //             //                   onSelected(option);
//                                           //             //                 },
//                                           //             //                 child: Container(
//                                           //             //                   color: Colors.white,
//                                           //             //                   child: Column(
//                                           //             //                     crossAxisAlignment: CrossAxisAlignment.start,
//                                           //             //                     children: [
//                                           //             //                       Text(
//                                           //             //                         option,
//                                           //             //                         style: GoogleFonts.inter(
//                                           //             //                           fontSize: 14,
//                                           //             //                           fontWeight: FontWeight.w500,
//                                           //             //                           color: Colors.black,
//                                           //             //                         ),
//                                           //             //                       ),
//                                           //             //                       const SizedBox(height: 10),
//                                           //             //                     ],
//                                           //             //                   ),
//                                           //             //                 ),
//                                           //             //               );
//                                           //             //             },
//                                           //             //           ),
//                                           //             //         ),
//                                           //             //       ),
//                                           //             //     );
//                                           //             //   },
//                                           //             // ),
//                                           //             Consumer<MainProvider>(
//                                           //               builder: (context43, provider, child) {
//                                           //                 final List<String> uniqueList = [
//                                           //                   ...{...provider.cityList}
//                                           //                 ]..sort(); // Sort city names alphabetically
//                                           //
//                                           //                 // Change to List<String> for multiple selections
//                                           //                 List<String> selectedCities = provider.selectedCities ?? [];
//                                           //
//                                           //                 return Container(
//                                           //                   decoration: BoxDecoration(
//                                           //                       color: clFFFFFF,
//                                           //                       borderRadius: BorderRadius.circular(6),
//                                           //                       boxShadow: [
//                                           //                         BoxShadow(
//                                           //                           offset: const Offset(0, 0),
//                                           //                           spreadRadius: 0,
//                                           //                           blurRadius: 4,
//                                           //                           color: cl000000.withOpacity(0.1),
//                                           //                         )
//                                           //                       ]
//                                           //                   ),
//                                           //                   width: width / 2.95,
//                                           //                   height: width / 30,
//                                           //                   padding: EdgeInsets.symmetric(horizontal: width / 130),
//                                           //                   child: DropdownButtonHideUnderline(
//                                           //                     child: DropdownButton2<String>(
//                                           //                       hint: provider.selectedCities.isNotEmpty
//                                           //                           ? Container(
//                                           //                         width: width / 3,  // Increased width for better scrolling
//                                           //                         child: SingleChildScrollView(  // Added SingleChildScrollView wrapper
//                                           //                           scrollDirection: Axis.horizontal,
//                                           //                           child: Row(  // Using Row instead of ListView for better handling
//                                           //                             children: List.generate(
//                                           //                               provider.selectedCities.length,
//                                           //                                   (index) => Text(
//                                           //                                 provider.selectedCities.length > 1
//                                           //                                     ? index != 0
//                                           //                                     ? ", ${provider.selectedCities[index]}"
//                                           //                                     : provider.selectedCities[index]
//                                           //                                     : provider.selectedCities[index],
//                                           //                                 style: GoogleFonts.poppins(
//                                           //                                   fontWeight: FontWeight.w400,
//                                           //                                   fontSize: width / 100,
//                                           //                                   color: cl000000,
//                                           //                                 ),
//                                           //                                 maxLines: 1,
//                                           //                               ),
//                                           //                             ),
//                                           //                           ),
//                                           //                         ),
//                                           //                       )
//                                           //                           : Text(
//                                           //                         'Select cities',
//                                           //                         style: GoogleFonts.poppins(
//                                           //                           color: cl6F7482,
//                                           //                           fontWeight: FontWeight.w500,
//                                           //                           fontSize: width / 100,
//                                           //                         ),
//                                           //                       ),
//                                           //                       // Text(
//                                           //                       //   // "City",
//                                           //                       //   provider.selectedCities.isEmpty
//                                           //                       //       ? "Select Cities"
//                                           //                       //       : "${provider.selectedCities.length} city selected",
//                                           //                       //   style: GoogleFonts.poppins(
//                                           //                       //     color: cl6F7482,
//                                           //                       //     fontWeight: FontWeight.w500,
//                                           //                       //     fontSize: width / 120,
//                                           //                       //   ),
//                                           //                       // ),
//                                           //                       iconStyleData: IconStyleData(
//                                           //                         icon: selectedCities.isNotEmpty?
//                                           //                         InkWell(
//                                           //                           onTap: () {
//                                           //                             // Clear the selected vendors
//                                           //                             provider.updateSelectedCities([]);
//                                           //                             selectedCities.clear();
//                                           //                           },
//                                           //                           child: Icon(
//                                           //                             Icons.clear,
//                                           //                             color: cl6F7482,
//                                           //                             size: width / 100,
//                                           //                           ),
//                                           //                         )
//                                           //                             :
//                                           //                         Icon(
//                                           //                           Icons.keyboard_arrow_down_outlined,
//                                           //                           color: cl000000,
//                                           //                           size: width / 80,
//                                           //                         ),
//                                           //                       ),
//                                           //                       isExpanded: true,
//                                           //                       items: uniqueList.map((city) {
//                                           //                         return DropdownMenuItem<String>(
//                                           //                           value: city,
//                                           //                           enabled: true,
//                                           //                           child: StatefulBuilder(
//                                           //                             builder: (context, menuSetState) {
//                                           //                               final isSelected = selectedCities.contains(city);
//                                           //                               return InkWell(
//                                           //                                 onTap: () {
//                                           //                                   if (isSelected) {
//                                           //                                     selectedCities.remove(city);
//                                           //                                   } else {
//                                           //                                     selectedCities.add(city);
//                                           //                                   }
//                                           //                                   provider.updateSelectedCities(selectedCities);
//                                           //                                   menuSetState(() {});
//                                           //                                 },
//                                           //                                 child: Container(
//                                           //                                   height: double.infinity,
//                                           //                                   // padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                                           //                                   padding: EdgeInsets.zero,
//                                           //
//                                           //                                   child: Row(
//                                           //                                     children: [
//                                           //                                       if (isSelected)
//                                           //                                         const Icon(Icons.check_box, size: 22)
//                                           //                                       else
//                                           //                                         const Icon(Icons.check_box_outline_blank, size: 22),
//                                           //                                       const SizedBox(width: 5),
//                                           //                                       Text(
//                                           //                                         city,
//                                           //                                         style: GoogleFonts.poppins(
//                                           //                                           color: cl000000,
//                                           //                                           fontWeight: FontWeight.w400,
//                                           //                                           fontSize: width / 120,
//                                           //                                         ),
//                                           //                                       ),
//                                           //                                     ],
//                                           //                                   ),
//                                           //                                 ),
//                                           //                               );
//                                           //                             },
//                                           //                           ),
//                                           //                         );
//                                           //                       }).toList(),
//                                           //                       value: null, // Always null for multi-select
//                                           //                       onChanged: (String? value) {
//                                           //                         // Handled in item builder
//                                           //                       },
//                                           //                       buttonStyleData: ButtonStyleData(
//                                           //                         width: MediaQuery.of(context).size.width / 3,
//                                           //                       ),
//                                           //                       dropdownStyleData: DropdownStyleData(
//                                           //                         maxHeight: MediaQuery.of(context).size.height / 3,
//                                           //                       ),
//                                           //                       selectedItemBuilder: (BuildContext context) {
//                                           //                         return uniqueList.map((city) {
//                                           //                           return Container(
//                                           //                             alignment: Alignment.centerLeft,
//                                           //                             child: Text(
//                                           //                               provider.selectedCities.isEmpty
//                                           //                                   ? "Select Cities"
//                                           //                                   : "${provider.selectedCities.length} cities selected",
//                                           //                               style: GoogleFonts.poppins(
//                                           //                                 color: cl000000,
//                                           //                                 fontWeight: FontWeight.w400,
//                                           //                                 fontSize: width / 120,
//                                           //                               ),
//                                           //                             ),
//                                           //                           );
//                                           //                         }).toList();
//                                           //                       },
//                                           //                     ),
//                                           //                   ),
//                                           //                 );
//                                           //               },
//                                           //             ),
//                                           //           ],
//                                           //         ),
//                                           //       );
//                                           //     }
//                                           // ),
//                                           ///city with keyboard navigation
//
//                                           Consumer<MainProvider>(
//                                             builder:
//                                                 (context, provider, child) {
//                                               return Visibility(
//                                                 visible: provider
//                                                     .selectedDistrictList
//                                                     .isNotEmpty,
//                                                 child: Column(
//                                                   crossAxisAlignment:
//                                                       CrossAxisAlignment.start,
//                                                   children: [
//                                                     Text(
//                                                       "City",
//                                                       style:
//                                                           GoogleFonts.poppins(
//                                                         fontWeight:
//                                                             FontWeight.w400,
//                                                         fontSize: MediaQuery.of(
//                                                                     context)
//                                                                 .size
//                                                                 .width /
//                                                             108,
//                                                         color: cl6F7482,
//                                                       ),
//                                                     ),
//                                                     SizedBox(
//                                                         height: MediaQuery.of(
//                                                                     context)
//                                                                 .size
//                                                                 .width /
//                                                             700),
//
//                                                     // New City selection with keyboard navigation
//                                                     CitySelection(
//                                                       // cityEnquiryFocusNode: val.cityEnquiryFocusNode,
//                                                       nextFocusNode:
//                                                           boardsCountFocus,
//                                                       cityList:
//                                                           provider.cityList,
//                                                       selectedCities: provider
//                                                           .selectedCities,
//                                                     ),
//                                                   ],
//                                                 ),
//                                               );
//                                             },
//                                           ),
//
//                                           const SizedBox(height: 20),
//                                           RawKeyboardListener(
//                                             focusNode: FocusNode(),
//                                             onKey: (RawKeyEvent event) {
//                                               if (event is RawKeyDownEvent &&
//                                                   event.logicalKey ==
//                                                       LogicalKeyboardKey
//                                                           .enter) {
//                                                 budgetFocus.requestFocus();
//                                               }
//                                             },
//                                             child: CustomTextField(
//                                               text: "SQFT",
//                                               cntlr: val.sqftCT,
//                                               focusNode: sqftFocus,
//                                               nextFocusNode: budgetFocus,
//                                               inputFormatters: [
//                                                 LengthLimitingTextInputFormatter(
//                                                     6),
//                                                 FilteringTextInputFormatter
//                                                     .digitsOnly
//                                               ],
//                                               // validator: (value) {
//                                               //   if (value == null || value.trim().isEmpty) {
//                                               //     return '*Required';
//                                               //   }
//                                               //   return null;
//                                               // }
//                                             ),
//                                           ),
//                                           const SizedBox(height: 15),
//                                           Text(
//                                             "Price range",
//                                             style: GoogleFonts.poppins(
//                                               fontWeight: FontWeight.w400,
//                                               fontSize: width / 108,
//                                               color: cl6F7482,
//                                             ),
//                                           ),
//                                           Wrap(
//                                             spacing: 8.0,
//                                             children: [
//                                               RadioPrice(
//                                                 label: "Low",
//                                                 focusNode: val.lowPriceFocus,
//                                                 nextFocusNode:
//                                                     val.mediumPriceFocus,
//                                                 enterTargetFocus:
//                                                     campaignPeriodFocus,
//                                               ),
//                                               RadioPrice(
//                                                 label: "Medium",
//                                                 focusNode: val.mediumPriceFocus,
//                                                 nextFocusNode:
//                                                     val.premiumPriceFocus,
//                                                 enterTargetFocus:
//                                                     campaignPeriodFocus,
//                                               ),
//                                               RadioPrice(
//                                                 label: "Premium",
//                                                 focusNode:
//                                                     val.premiumPriceFocus,
//                                                 nextFocusNode:
//                                                     val.lowPriceFocus,
//                                                 enterTargetFocus:
//                                                     campaignPeriodFocus,
//                                               ),
//                                             ],
//                                           ),
//                                           const SizedBox(height: 20),
//                                           CustomTextField(
//                                             text: 'Campaign start date',
//                                             cntlr: val.campaignStartDateCT,
//                                             focusNode: campStartDateFocus,
//                                             nextFocusNode: remarksFocus,
//                                             // errorText: val.campaignStartDateCT.text.isNotEmpty //&& !val.validateDate(val.campaignStartDateCT.text)
//                                             //     ? val.getValidationMessage(val.campaignStartDateCT.text)//'Invalid date format'
//                                             //     : null,
//                                             inputFormatters: [
//                                               FilteringTextInputFormatter.allow(
//                                                   RegExp(r'[0-9-]')),
//                                             ],
//                                             textInputType: TextInputType.number,
//                                             validator: val.getValidationMessage,
//                                             // validator: (value) {
//                                             //   if (value == null || value.isEmpty) {
//                                             //     return 'Please enter a date';
//                                             //   }
//                                             //   if (!val.validateDate(value)) {
//                                             //     return 'Please enter a valid date in dd-mm-yyyy format';
//                                             //   }
//                                             //   return null;
//                                             // },
//                                           ),
//                                           Consumer<MainProvider>(
//                                               builder: (context, v, child) {
//                                             return Focus(
//                                               focusNode: printingFocus,
//                                               child: Row(
//                                                 children: [
//                                                   // Radio<bool>(
//                                                   //   value: true,
//                                                   //   groupValue: v.isPrint,
//                                                   //   activeColor: primary,
//                                                   //   onChanged: (value) {
//                                                   //     v.togglePrint();
//                                                   //   },
//                                                   // ),
//                                                   Transform.scale(
//                                                       scale: width / 1800,
//                                                       child: Checkbox(
//                                                           activeColor: primary,
//                                                           value: v.isPrint,
//                                                           onChanged: (value) {
//                                                             v.togglePrint();
//                                                           })),
//                                                   Text(
//                                                     "Printing Requirement",
//                                                     style: GoogleFonts.poppins(
//                                                       fontWeight:
//                                                           FontWeight.w400,
//                                                       fontSize: width / 108,
//                                                       color: cl000000,
//                                                     ),
//                                                   ),
//                                                 ],
//                                               ),
//                                             );
//                                           }),
//                                           const SizedBox(height: 20),
//
//                                           // Text("Campaign start date",
//                                           //   style: GoogleFonts.poppins(
//                                           //     fontWeight: FontWeight.w400,
//                                           //     fontSize: width / 100,
//                                           //     color: cl6F7482,
//                                           //   ),),
//
//                                           // TextFormField(
//                                           // controller: controller,
//                                           // onChanged: (_) => _handleTextChanged(),
//                                           // keyboardType: TextInputType.number,
//                                           // inputFormatters: [
//                                           // FilteringTextInputFormatter.allow(RegExp(r'[0-9-]')),
//                                           // ],
//                                           // decoration: InputDecoration(
//                                           // hintText: 'dd-mm-yyyy',
//                                           // helperText: 'Enter date in dd-mm-yyyy format',
//                                           // errorText: controller.text.isNotEmpty && !_validateDate(controller.text)
//                                           // ? 'Invalid date format'
//                                           //     : null,
//                                           // ),
//                                           // validator: (value) {
//                                           // if (value == null || value.isEmpty) {
//                                           // return 'Please enter a date';
//                                           // }
//                                           // if (!val.validateDate(value)) {
//                                           // return 'Please enter a valid date in dd-mm-yyyy format';
//                                           // }
//                                           // return null;
//                                           // },
//                                           // ),
//
//                                           // Focus(
//                                           //   focusNode: campStartDateFocus,
//                                           //   child: InkWell(
//                                           //     onTap: (){
//                                           //       print("sdfsdfsdfdfdf ${val.fromDate}");
//                                           //       val.pickFromDate(context,);
//                                           //     },
//                                           //     child: Container(
//                                           //       padding: EdgeInsets.symmetric(horizontal: 12,vertical: 10),
//                                           //       width: width / 2.5,
//                                           //       height: width / 30,
//                                           //       decoration: BoxDecoration(
//                                           //           color: clFFFFFF,
//                                           //           borderRadius: BorderRadius.circular(4),
//                                           //           boxShadow: [
//                                           //             BoxShadow(
//                                           //                 color: cl000000.withOpacity(0.01),
//                                           //                 blurRadius: 16.6,
//                                           //                 spreadRadius: 0,
//                                           //                 offset: const Offset(0, 0))
//                                           //           ]),
//                                           //       child: Row(
//                                           //         children: [
//                                           //           Icon(
//                                           //             Icons.calendar_month_outlined,
//                                           //             color: cl6F7482,
//                                           //             size: width/60,
//                                           //           ),
//                                           //           SizedBox(width: 5,),
//                                           //           Text(
//                                           //             val.fromDate != null
//                                           //                 ? "${val.fromDate!.day}/${val.fromDate!.month}/${val.fromDate!.year}"
//                                           //                 : '',
//                                           //             style: GoogleFonts.poppins(
//                                           //               fontWeight: FontWeight.w400,
//                                           //               fontSize: width / 100,
//                                           //               color: cl000000,
//                                           //             ),
//                                           //           ),
//                                           //           Spacer(),
//                                           //           Icon(Icons.keyboard_arrow_down)
//                                           //
//                                           //         ],
//                                           //       ),
//                                           //     ),
//                                           //   ),
//                                           // ),
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 const SizedBox(
//                                   height: 10,
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(
//                       height: 10,
//                     ),
//                     Consumer<MainProvider>(builder: (context, v, child) {
//                       return Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           ElevatedButton(
//                             onPressed: () async {
//                               if (formKey.currentState!.validate()) {
//                                 // if (v.fromDate == null) {
//                                 //   ScaffoldMessenger.of(context).showSnackBar(
//                                 //     SnackBar(
//                                 //       content: Text('Date selection is required.'),
//                                 //       duration: Duration(seconds: 2),
//                                 //     ),
//                                 //   );
//                                 //   return;
//                                 // }
//                                 if (v.selectPriceRange == '') {
//                                   ScaffoldMessenger.of(context).showSnackBar(
//                                     SnackBar(
//                                       content: Text(
//                                           'Price range selection is required.'),
//                                       duration: Duration(seconds: 2),
//                                     ),
//                                   );
//                                   return;
//                                 }
//                                 if (v.selectedLabel == '') {
//                                   ScaffoldMessenger.of(context).showSnackBar(
//                                     SnackBar(
//                                       content: Text(
//                                           'Campaign period selection is required.'),
//                                       duration: Duration(seconds: 2),
//                                     ),
//                                   );
//                                   return;
//                                 }
//                                 // if (v.selectedDistricts == '') {
//                                 //   ScaffoldMessenger.of(context).showSnackBar(
//                                 //     SnackBar(
//                                 //       content: Text('District selection is required.'),
//                                 //       duration: Duration(seconds: 2),
//                                 //     ),
//                                 //   );
//                                 //   return;
//                                 // }
//                                 String id = DateTime.now()
//                                     .millisecondsSinceEpoch
//                                     .toString();
//                                 if (val.isNewEnquiry) {
//                                   await val.addEnquiry(
//                                       true,
//                                       id,
//                                       widget.userid,
//                                       widget.username,
//                                       v.fromDate,
//                                       v.addDate, [], []);
//                                 } else {
//                                   await val.addEnquiry(
//                                       false,
//                                       val.Eid,
//                                       widget.userid,
//                                       widget.username,
//                                       v.fromDate,
//                                       v.addDate,
//                                       v.selectedBoardList,
//                                       v.selectedEnqBoardIdList);
//                                 }
//                                 // v.clickAddButton("dashBoard");
//                                 v.changeEnquiryPage("enquiry");
//                               }
//                             },
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: clF6F6F6,
//                               elevation: 0,
//                               side: BorderSide(color: primary),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(4),
//                               ),
//                               shadowColor: Colors.transparent,
//                               minimumSize: Size(width / 2.9, width / 26),
//                             ),
//                             child: Center(
//                               child: val.enquiryLoading == true
//                                   ? SizedBox(
//                                       height: 24,
//                                       width: 24,
//                                       child: CircularProgressIndicator(
//                                         color: Colors.grey,
//                                         strokeWidth: 2,
//                                       ),
//                                     )
//                                   : Text(
//                                       val.isNewEnquiry ? "Save" : "Update",
//                                       style: GoogleFonts.poppins(
//                                         fontWeight: FontWeight.w600,
//                                         fontSize: width / 90, // Text size
//                                         color: primary, // Text color
//                                       ),
//                                     ),
//                             ),
//                           ),
//                           Consumer<MainProvider>(
//                               builder: (context1, val, child) {
//                             return ElevatedButton(
//                               onPressed: () async {
//                                 if (formKey.currentState!.validate()) {
//                                   // if (v.fromDate == null) {
//                                   //   ScaffoldMessenger.of(context).showSnackBar(
//                                   //     SnackBar(
//                                   //       content: Text('Date selection is required.'),
//                                   //       duration: Duration(seconds: 2),
//                                   //     ),
//                                   //   );
//                                   //   return;
//                                   // }
//                                   if (v.selectPriceRange == '') {
//                                     ScaffoldMessenger.of(context).showSnackBar(
//                                       SnackBar(
//                                         content: Text(
//                                             'Price range selection is required.'),
//                                         duration: Duration(seconds: 2),
//                                       ),
//                                     );
//                                     return;
//                                   }
//                                   if (v.selectedLabel == '') {
//                                     ScaffoldMessenger.of(context).showSnackBar(
//                                       SnackBar(
//                                         content: Text(
//                                             'Campaign period selection is required.'),
//                                         duration: Duration(seconds: 2),
//                                       ),
//                                     );
//                                     return;
//                                   }
//                                   // if (v.selectedDistricts == '') {
//                                   //   ScaffoldMessenger.of(context).showSnackBar(
//                                   //     SnackBar(
//                                   //       content: Text('District selection is required.'),
//                                   //       duration: Duration(seconds: 2),
//                                   //     ),
//                                   //   );
//                                   //   return;
//                                   // }
//                                   String id = DateTime.now()
//                                       .millisecondsSinceEpoch
//                                       .toString();
//                                   if (val.isNewEnquiry) {
//                                     await val.addEnquiry(
//                                         true,
//                                         id,
//                                         widget.userid,
//                                         widget.username,
//                                         v.fromDate,
//                                         v.addDate, [], []);
//                                   } else {
//                                     await val.addEnquiry(
//                                         false,
//                                         val.Eid,
//                                         widget.userid,
//                                         widget.username,
//                                         v.fromDate,
//                                         v.addDate,
//                                         v.selectedBoardList,
//                                         v.selectedEnqBoardIdList);
//                                   }
//                                   // v.clickAddButton("dashBoard");
//                                   print("jjhgggsdzxc");
//
//                                   print("jjhgggADAsdsdssdzxc");
//                                   val.boardSelectionClick = false;
//                                   val.changeEnquiryPage('boardSelection');
//                                   await val.clearBillBoardSelection();
//                                   val.sortBillboardForSelectionScreen();
//                                 }
//                               },
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: primary,
//                                 elevation: 0,
//                                 side:
//                                     BorderSide(color: primary), // Border color
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(4),
//                                 ),
//                                 shadowColor: Colors.transparent,
//                                 minimumSize: Size(width / 2.9, width / 26),
//                               ),
//                               child: Center(
//                                 child: val.enquiryLoading == true
//                                     ? SizedBox(
//                                         height: 24,
//                                         width: 24,
//                                         child: CircularProgressIndicator(
//                                           color: Colors.grey,
//                                           strokeWidth: 2,
//                                         ),
//                                       )
//                                     : Text(
//                                         "Continue",
//                                         style: GoogleFonts.poppins(
//                                           fontWeight: FontWeight.w600,
//                                           fontSize: width / 90,
//                                           color: clFFFFFF, // Text color
//                                         ),
//                                       ),
//                               ),
//                             );
//                           })
//                         ],
//                       );
//                     }),
//                   ],
//                 ),
//               ),
//             );
//           }),
//         ),
//       ),
//     );
//   }
// }
//
// class CustomTextField extends StatelessWidget {
//   final String text;
//   final String? prefix;
//   final IconData? suffix;
//   final TextEditingController? cntlr;
//   final String? Function(String?)? validator;
//   final List<TextInputFormatter>? inputFormatters;
//   final TextInputType? textInputType;
//   // Add focus node parameter
//   final FocusNode? focusNode;
//   // Add next focus node parameter
//   final FocusNode? nextFocusNode;
//   final String? errorText;
//   final VoidCallback? onEditingComplete;
//   final Function(String)? onSubmitted;
//   // final void Function(DateTime?)? onDateSelected; ///for campaign start date
//   const CustomTextField({
//     super.key,
//     required this.text,
//     this.prefix,
//     this.suffix,
//     this.cntlr,
//     this.validator,
//     this.inputFormatters,
//     this.textInputType,
//     this.focusNode,
//     this.nextFocusNode,
//     this.errorText,
//     this.onEditingComplete,
//     this.onSubmitted,
//     // this.onDateSelected,
//   });
//
//   void _handleFocusTransition(BuildContext context) {
//     if (nextFocusNode != null) {
//       focusNode?.unfocus();
//       Future.delayed(const Duration(milliseconds: 50), () {
//         FocusScope.of(context).requestFocus(nextFocusNode);
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var width = MediaQuery.of(context).size.width;
//     var height = MediaQuery.of(context).size.height;
//     return Consumer<MainProvider>(builder: (context, v, child) {
//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           SizedBox(
//             width: width / 2.95,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text(
//                   text,
//                   style: GoogleFonts.poppins(
//                     fontWeight: FontWeight.w400,
//                     fontSize: width / 108,
//                     color: cl6F7482,
//                   ),
//                 ),
//                 // text == "WhatsApp number"
//                 //     ? Row(children: [
//                 //         SizedBox(
//                 //           width:width/90,
//                 //           height:width/90,
//                 //           child: Checkbox(
//                 //            activeColor: primary,
//                 //             value: v.isWhatsappCheck,
//                 //             onChanged: (value) {
//                 //               v.toggleWhatsappCheckSelection();
//                 //               v.whatsappNumberSet();
//                 //             },
//                 //           ),
//                 //         ),
//                 //         SizedBox(
//                 //           width: width*0.003,
//                 //         ),
//                 //         Text(
//                 //           "same as phone number",
//                 //           style: GoogleFonts.poppins(
//                 //             fontWeight: FontWeight.w400,
//                 //             fontSize: width / 100,
//                 //             color: cl6F7482,
//                 //           ),
//                 //         ),
//                 //         SizedBox(
//                 //           height: width / 700,
//                 //         ),
//                 //       ])
//                 //     : const SizedBox()
//               ],
//             ),
//           ),
//           SizedBox(
//             height: width / 700,
//           ),
//           // text == "WhatsApp number" && v.isWhatsappCheck ?
//           // SizedBox():
//           Container(
//             width: width / 2.95,
//             height: width / 30,
//             decoration: BoxDecoration(
//                 color: clFFFFFF,
//                 borderRadius: BorderRadius.circular(4),
//                 boxShadow: [
//                   BoxShadow(
//                     color: cl000000.withOpacity(0.1),
//                     blurRadius: 5,
//                   ),
//                 ]
//                 // boxShadow: [
//                 //   BoxShadow(
//                 //       color: cl000000.withOpacity(0.01),
//                 //       blurRadius: 16.6,
//                 //       spreadRadius: 0,
//                 //       offset: const Offset(0, 0))
//                 // ]
//                 ),
//             child: TextFormField(
//               style: GoogleFonts.poppins(
//                 fontWeight: FontWeight.w400,
//                 fontSize: width / 100,
//                 color: cl6F7482,
//               ),
//               textAlignVertical: TextAlignVertical.center,
//               keyboardType: textInputType,
//               inputFormatters: inputFormatters,
//               onFieldSubmitted: onSubmitted,
//               validator: validator,
//               controller: cntlr,
//               focusNode: focusNode,
//               textInputAction: TextInputAction.next,
//               onEditingComplete: onEditingComplete,
//
//               onChanged: (element) {
//                 if (text == 'Phone number*' && v.isWhatsappCheck) {
//                   print("klklklklkklk");
//                   v.whatsappNumberSet();
//                 }
//                 if (text == 'Campaign start date') {
//                   v.handleTextChanged(cntlr!);
//                   print("${cntlr?.text}  klklklklklkklkl");
//                 }
//               },
//               // onFieldSubmitted: (value){
//               //   // Use a more direct approach to find the next field
//               //   // final nextField = FocusScope.of(context).nextFocus();
//               //   // if (!nextField) {
//               //   //   // If there's no next field, move focus to the first field
//               //   //   FocusScope.of(context).unfocus();
//               //   // }
//               //   if (nextFocusNode != null) {
//               //     nextFocusNode!.requestFocus();
//               //   }
//               //   // FocusManager.instance.primaryFocus?.nextFocus();
//               // },
//               onTap: () => focusNode?.requestFocus(),
//               // onFieldSubmitted: (_) => _handleFocusTransition(context),
//               onTapOutside: (_) => focusNode?.unfocus(),
//               decoration: InputDecoration(
//                 prefixIcon: text == "Campaign start date*"
//                     ? InkWell(
//                         onTap: () {
//                           v.pickFromDate(
//                             context,
//                           );
//                         },
//                         child: Icon(
//                           Icons.calendar_month_outlined,
//                           color: cl6F7482,
//                           size: width / 60,
//                         ),
//                       )
//                     : null,
//                 prefixText: prefix,
//                 prefixStyle: GoogleFonts.poppins(
//                   fontWeight: FontWeight.w400,
//                   fontSize: width / 100,
//                   color: cl6F7482,
//                 ),
//                 suffixIcon: text == "Campaign start date"
//                     ? InkWell(
//                         onTap: () {
//                           v.pickFromDate(
//                             context,
//                           );
//                         },
//                         child: Icon(
//                           Icons.calendar_month_outlined,
//                           color: cl6F7482,
//                           size: width / 60,
//                         ),
//                       )
//                     : suffix != null
//                         ? Icon(
//                             suffix,
//                             color: cl000000,
//                           )
//                         : null,
//                 errorText: errorText,
//                 hintText: text == "Campaign start date" ? 'dd-mm-yyyy' : '',
//                 hintStyle: GoogleFonts.poppins(
//                   fontWeight: FontWeight.w400,
//                   fontSize: width / 100,
//                   color: cl6F7482,
//                 ),
//                 // helperText: text == "Campaign start date"? 'Enter date in dd-mm-yyyy format':'',
//                 border: OutlineInputBorder(
//                   borderSide: BorderSide.none,
//                   borderRadius: BorderRadius.circular(4.0),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderSide: const BorderSide(color: Colors.blue),
//                   borderRadius: BorderRadius.circular(4.0),
//                 ),
//                 enabledBorder: OutlineInputBorder(
//                   borderSide: BorderSide.none,
//                   borderRadius: BorderRadius.circular(4.0),
//                 ),
//               ),
//             ),
//           ),
//           SizedBox(
//             height: height / 41,
//           ),
//         ],
//       );
//     });
//   }
// }
//
// class CustomDropdown extends StatelessWidget {
//   final String label;
//
//   const CustomDropdown({super.key, required this.label});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: GoogleFonts.poppins(
//             fontWeight: FontWeight.w400,
//             fontSize: width / 100,
//             color: cl6F7482,
//           ),
//         ),
//         SizedBox(
//           height: width / 700,
//         ),
//         DistrictSelection(),
//       ],
//     );
//   }
// }
//
// class CampaignPeriodButton extends StatelessWidget {
//   final String label;
//   final FocusNode? focusNode; // Add this
//
//   const CampaignPeriodButton({
//     super.key,
//     required this.label,
//     this.focusNode, // Add this
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     var provider = Provider.of<MainProvider>(context);
//     bool isSelected = provider.selectedLabel == label;
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//
//     return Focus(
//       focusNode: focusNode,
//       onFocusChange: (hasFocus) {
//         // Optional: Auto-select when focused
//         if (hasFocus) {
//           provider.updatePeriodSelection(label);
//         }
//       },
//       onKey: (node, event) {
//         if (event is RawKeyDownEvent) {
//           if (event.logicalKey == LogicalKeyboardKey.enter ||
//               event.logicalKey == LogicalKeyboardKey.space) {
//             provider.updatePeriodSelection(label);
//             return KeyEventResult.handled;
//           }
//         }
//         return KeyEventResult.ignored;
//       },
//       child: Builder(builder: (context) {
//         final isFocused = Focus.of(context).hasFocus;
//
//         return InkWell(
//           onTap: () {
//             provider.updatePeriodSelection(label);
//             if (focusNode != null) {
//               FocusScope.of(context).requestFocus(focusNode);
//             }
//           },
//           child: Container(
//             width: width / 15.4,
//             height: height / 20,
//             decoration: BoxDecoration(
//               color: isSelected ? primary : clF6F6F6,
//               borderRadius: BorderRadius.circular(12),
//               border: Border.all(
//                 color: isFocused ? Colors.blue : primary,
//                 width: isFocused ? 2 : 1,
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   offset: const Offset(0, 0),
//                   spreadRadius: 0,
//                   blurRadius: 4,
//                   color: cl000000.withOpacity(0.01),
//                 ),
//               ],
//             ),
//             child: Center(
//               child: Text(
//                 label,
//                 style: GoogleFonts.poppins(
//                   fontWeight: FontWeight.w400,
//                   fontSize: width / 120,
//                   color: isSelected ? clFFFFFF : primary,
//                 ),
//               ),
//             ),
//           ),
//         );
//       }),
//     );
//   }
// }
//
// class CampaignPeriodListView extends StatelessWidget {
//   final List<String> labels;
//   final FocusNode? initialFocusNode; // Add this
//
//   const CampaignPeriodListView({
//     super.key,
//     required this.labels,
//     this.initialFocusNode, // Add this
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//
//     // Create a list of focus nodes for each button
//     final List<FocusNode> focusNodes = List.generate(
//       labels.length,
//       (index) => index == 0 && initialFocusNode != null
//           ? initialFocusNode!
//           : FocusNode(),
//     );
//
//     return SizedBox(
//       height: height / 20,
//       child: ListView.separated(
//         padding: EdgeInsets.zero,
//         separatorBuilder: (context, index) {
//           return SizedBox(
//             width: width / 720,
//           );
//         },
//         scrollDirection: Axis.horizontal,
//         itemCount: labels.length,
//         itemBuilder: (context, index) {
//           return CampaignPeriodButton(
//             label: labels[index],
//             focusNode: focusNodes[index], // Pass the focus node
//           );
//         },
//       ),
//     );
//   }
// }
//
// // class RadioPrice extends StatelessWidget {
// //   final String label;
// //   final FocusNode? focusNode;
// //   final FocusNode? nextFocusNode;
// //
// //   const RadioPrice({super.key, required this.label, this.focusNode, this.nextFocusNode});
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     var width = MediaQuery.of(context).size.width;
// //
// //     return Consumer<MainProvider>(builder: (context, mainPro, child) {
// //       return Focus(
// //         focusNode: focusNode,
// //
// //         onKey: (node, event) {
// //           if (event is RawKeyDownEvent) {
// //             if (event.logicalKey == LogicalKeyboardKey.enter ||
// //                 event.logicalKey == LogicalKeyboardKey.space) {
// //               mainPro.setSelectedPrice(label);
// //
// //               // Move focus to the next node
// //               if (nextFocusNode != null) {
// //                 nextFocusNode!.requestFocus();
// //               }
// //               return KeyEventResult.handled;
// //             }
// //           }
// //           return KeyEventResult.ignored;
// //         },
// //         child: GestureDetector(
// //           onTap: () {
// //             mainPro.setSelectedPrice(label);
// //
// //             // Move focus to the next focus node
// //             if (nextFocusNode != null) {
// //               nextFocusNode!.requestFocus();
// //             }
// //           },
// //           child: Row(
// //             mainAxisSize: MainAxisSize.min,
// //             children: [
// //               Transform.scale(
// //                 scale: width / 1800,
// //                 child: Radio(
// //                   activeColor: Colors.blue,
// //                   value: label,
// //
// //                   groupValue: mainPro.selectePricerange,
// //                   onChanged: (value) {
// //                     mainPro.setSelectedPrice(value!);
// //
// //                     // Move focus to the next focus node
// //                     if (nextFocusNode != null) {
// //                       nextFocusNode!.requestFocus();
// //                     }
// //                   },
// //                 ),
// //               ),
// //               Text(
// //                 label,
// //                 style: GoogleFonts.poppins(fontSize: width / 108),
// //               ),
// //             ],
// //           ),
// //         ),
// //       );
// //     });
// //   }
// // }
//
// class RadioPrice extends StatelessWidget {
//   final String label;
//   final FocusNode? focusNode;
//   final FocusNode? nextFocusNode;
//   final FocusNode? enterTargetFocus;
//
//   const RadioPrice({
//     super.key,
//     required this.label,
//     this.focusNode,
//     this.nextFocusNode,
//     this.enterTargetFocus,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     var width = MediaQuery.of(context).size.width;
//
//     return Consumer<MainProvider>(builder: (context, mainPro, child) {
//       // IMPORTANT: Check if this specific radio button is selected
//       final bool isSelected = mainPro.selectPriceRange == label;
//
//       return Focus(
//         focusNode: focusNode,
//         onKey: (node, event) {
//           if (event is RawKeyDownEvent) {
//             if (event.logicalKey == LogicalKeyboardKey.space) {
//               // Select this option
//               mainPro.setSelectedEnquiryPrice(label);
//
//               // Move focus to the next radio button ONLY when Space is pressed
//               if (nextFocusNode != null) {
//                 FocusScope.of(context).requestFocus(nextFocusNode);
//                 return KeyEventResult.handled;
//               }
//             } else if (event.logicalKey == LogicalKeyboardKey.enter) {
//               // Select this option
//               mainPro.setSelectedEnquiryPrice(label);
//
//               // Move focus to campaignPeriod ONLY when Enter is pressed
//               if (enterTargetFocus != null) {
//                 FocusScope.of(context).requestFocus(enterTargetFocus);
//                 return KeyEventResult.handled;
//               }
//             }
//           }
//           return KeyEventResult.ignored;
//         },
//         child: GestureDetector(
//           onTap: () {
//             // This is critical - must call setSelectedPrice with the correct label
//             mainPro.setSelectedEnquiryPrice(label);
//
//             // Stay on this focus node when tapped
//             if (focusNode != null) {
//               FocusScope.of(context).requestFocus(focusNode);
//             }
//           },
//           child: Row(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Transform.scale(
//                 scale: width / 1800,
//                 child: Radio(
//                   activeColor: Colors.blue,
//                   value:
//                       label, // This should match the label of this specific radio button
//                   groupValue: mainPro
//                       .selectPriceRange, // This should be the currently selected value
//                   onChanged: (value) {
//                     if (value != null) {
//                       // This is critical - must call setSelectedPrice with the correct value
//                       mainPro.setSelectedEnquiryPrice(value);
//                     }
//
//                     // Stay on this focus node when selected
//                     if (focusNode != null) {
//                       FocusScope.of(context).requestFocus(focusNode);
//                     }
//                   },
//                 ),
//               ),
//               Text(
//                 label,
//                 style: GoogleFonts.poppins(
//                   fontSize: width / 108,
//                   // Optionally highlight the selected text
//                   fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       );
//     });
//   }
// }
//
//
// // class AddEnquiryScreen1 extends StatelessWidget {
// //   String userid;
// //   String username;
// //   AddEnquiryScreen1({super.key,required this.userid,required this.username});
// //
// //   final formKey = GlobalKey<FormState>();
// //
// //   ///FocusNodes
// //   FocusNode compNameFocus = FocusNode();
// //   FocusNode compAddressFocus = FocusNode();
// //   FocusNode persoNameFocus = FocusNode();
// //   FocusNode phoneFocus = FocusNode();
// //   FocusNode whatsappFocus = FocusNode();
// //   FocusNode emailFocus = FocusNode();
// //   FocusNode districtFocus = FocusNode();
// //   FocusNode locationFocus = FocusNode();
// //   FocusNode boardsCountFocus = FocusNode();
// //   FocusNode sqftFocus = FocusNode();
// //   FocusNode budgetFocus = FocusNode();
// //   FocusNode campaignPeriodFocus = FocusNode();
// //   FocusNode PriceRangeFocus = FocusNode();
// //   FocusNode campStartDateFocus = FocusNode();
// //   FocusNode remarksFocus = FocusNode();
// //   FocusNode printingFocus = FocusNode();
// //
// //   @override
// //   Widget build(BuildContext context) {
// //
// //     final List<String> labels = [
// //       "1 Month",
// //       "45 Days",
// //       "3 Months",
// //       "6 Months",
// //       "1 Year",
// //     ];
// //     var height = MediaQuery.of(context).size.height;
// //     var width = MediaQuery.of(context).size.width;
// //     print("width ${width / 108}");
// //     return  Scaffold(
// //       backgroundColor: clF4F4F4,
// //       body: Padding(
// //         padding: EdgeInsets.symmetric(vertical: width / 36, horizontal: width / 28),
// //         child: Form(
// //           key: formKey,
// //           child: FocusTraversalGroup(
// //             policy: OrderedTraversalPolicy(),
// //             child: Column(
// //               children: [
// //                 Expanded(
// //                   child: SingleChildScrollView(
// //                     child: Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         Row(
// //                           children: [
// //                             Consumer<MainProvider>(
// //                                 builder: (context11,val1,child) {
// //                                   return IconButton(
// //                                       alignment: Alignment.center,
// //                                       onPressed: (){
// //                                         if(val1.enquiryTabIndex == 1){
// //                                           if(val1.pendingEnquiryCount != '0'){
// //                                             val1.isClick(val1.filterenquiryList.where((e)=>e.status == 'PENDING').toList()[0]);
// //                                           }
// //                                         }
// //
// //                                         else if(val1.enquiryTabIndex == 2){
// //                                           val1.isclickEnq = false;
// //                                           val1.Eid = '';
// //                                           val1.notifyListeners();
// //                                         }
// //                                         else{
// //                                           if(val1.filterenquiryList.isNotEmpty) {
// //                                             val1.isClick(val1.filterenquiryList[0]);
// //                                           }
// //                                         }
// //                                         // val1.isClick(val1.filterenquiryList[0]);
// //                                         val1.changeEnquiryPage('enquiry');
// //                                       },
// //                                       icon: const Icon(Icons.arrow_back_ios_new_rounded));
// //                                 }
// //                             ),
// //                             Consumer<MainProvider>(
// //                                 builder: (context12,val2,child) {
// //                                   return Text(
// //                                     val2.isNewEnquiry?"Add Enquiry Details":"Edit Enquiry Details",
// //                                     style: GoogleFonts.poppins(
// //                                       fontWeight: FontWeight.w600,
// //                                       fontSize: width / 100,
// //                                       color: cl000000,
// //                                     ),
// //                                   );
// //                                 }
// //                             ),
// //                           ],
// //                         ),
// //                         SizedBox(height: width / 50),
// //                         Consumer<MainProvider>(
// //                             builder: (context1, val, child) {
// //                               return Row(
// //                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                                 children: [
// //                                   CustomTextField(text: "Company name*",cntlr: val.compNameCT,
// //                                       focusNode: compNameFocus,
// //                                       nextFocusNode: persoNameFocus,
// //                                       validator: (value) {
// //                                         if (value == null || value.trim().isEmpty) {
// //                                           return 'Please enter Company name';
// //                                         }
// //                                         return null;
// //                                       }
// //                                   ),
// //                                   CustomTextField(text: "Enquiry Person name*",
// //                                       cntlr: val.personNameCT,
// //                                       focusNode: persoNameFocus,
// //                                       nextFocusNode: compAddressFocus,
// //                                       validator: (value) {
// //                                         if (value == null || value.trim().isEmpty) {
// //                                           return '*Required';
// //                                         }
// //                                         return null;
// //                                       }
// //                                   ),
// //                                 ],
// //                               );
// //                             }
// //                         ),
// //                         Consumer<MainProvider>(
// //                             builder: (context2, val, child) {
// //                               return Row(
// //                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                                 children: [
// //                                   CustomTextField(text: "Company Address",cntlr: val.compAddressCT,
// //                                     focusNode: compAddressFocus,
// //                                     nextFocusNode: emailFocus,
// //
// //                                   ),
// //                                   CustomTextField(text: "Email",
// //                                     cntlr: val.mailCT,
// //                                     textInputType :TextInputType.emailAddress,
// //                                     focusNode: emailFocus,
// //                                     nextFocusNode: phoneFocus,
// //                                   ),
// //                                 ],
// //                               );
// //                             }
// //                         ),
// //                         Consumer<MainProvider>(
// //                             builder: (context3, val, child) {
// //                               return Row(
// //                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                                 children: [
// //                                   CustomTextField(
// //                                     text: "Phone number*", prefix: "+91 ",
// //                                     cntlr: val.phoneCT,
// //                                     inputFormatters: [
// //                                       FilteringTextInputFormatter.digitsOnly
// //                                     ],
// //                                     focusNode: phoneFocus,
// //                                     nextFocusNode: whatsappFocus,
// //                                     validator: (value) {
// //                                       if (value!.trim().isEmpty) {
// //                                         return "*Required";
// //                                       } else if (!RegExp(r'^[0-9+]+$') .hasMatch(value))// || value.length != 10)
// //                                           {
// //                                         return "Enter Correct Mobile Number";
// //                                       } else {
// //                                         return null;
// //                                       }
// //                                     },
// //                                   ),
// //                                   CustomTextField(
// //                                     text: "WhatsApp number", prefix: "+91 ",
// //                                     cntlr: val.wtspNmbrCT,
// //                                     focusNode: whatsappFocus,
// //                                     nextFocusNode: districtFocus,
// //                                     inputFormatters: [
// //                                       FilteringTextInputFormatter.digitsOnly
// //                                     ],
// //                                     // validator: (value) {
// //                                     //   if (value!.trim().isEmpty) {
// //                                     //     return "*Required";
// //                                     //   } else if (!RegExp(r'^[0-9]+$')
// //                                     //       .hasMatch(value) ||
// //                                     //       value.length != 10) {
// //                                     //     return "Enter Correct Mobile Number";
// //                                     //   } else {
// //                                     //     return null;
// //                                     //   }
// //                                     // },
// //                                   ),
// //                                 ],
// //                               );
// //                             }
// //                         ),
// //                         Row(
// //                           children: [
// //                             Text("Board Requirement ",
// //                               style: GoogleFonts.poppins(
// //                                 fontWeight: FontWeight.w600,
// //                                 fontSize: width / 100,
// //                                 color: cl000000,
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //                         SizedBox(height: width / 50),
// //                         Consumer<MainProvider>(
// //                             builder: (context4, val, child) {
// //                               return Row(
// //                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                                 crossAxisAlignment: CrossAxisAlignment.start,
// //                                 children: [
// //                                   Column(
// //                                     crossAxisAlignment: CrossAxisAlignment.start,
// //                                     mainAxisAlignment: MainAxisAlignment.start,
// //                                     children: [
// //                                       Text("District",
// //                                         style: GoogleFonts.poppins(
// //                                           fontWeight: FontWeight.w400,
// //                                           fontSize: width / 108,
// //                                           color: cl6F7482,
// //                                         ),
// //                                       ),
// //                                       SizedBox(
// //                                         height: width / 700,
// //                                       ),
// //                                       SizedBox(
// //                                         width: width/2.95,
// //                                         child: Focus(
// //                                             focusNode: districtFocus,
// //                                             onFocusChange: (hasFocus){
// //                                               val.toggleDistrictDropdown();
// //                                               if(!hasFocus){
// //                                                 locationFocus.requestFocus();
// //                                               }
// //                                             },
// //                                             child: DistrictSelection()
// //                                         ),
// //                                       ),
// //                                     ],
// //                                   ),
// //                                   // CustomTextField(text: "Location",
// //                                   //   cntlr: val.locationCT,
// //                                   //   focusNode: locationFocus,
// //                                   //   nextFocusNode: boardsCountFocus,
// //                                   // ),
// //                                   Consumer<MainProvider>(
// //                                       builder: (context41, valie10, child) {
// //                                         String vendor = '';
// //                                         return Autocomplete<String>(
// //                                           optionsBuilder: (TextEditingValue textEditingValue) {
// //                                             return valie10.cityList
// //                                                 .where((city) => city.toLowerCase()
// //                                                 .contains(textEditingValue.text.toLowerCase()))
// //                                                 .toList();
// //                                           },
// //                                           displayStringForOption: (String option) => option,
// //                                           onSelected: (String selectedCity) {
// //
// //                                             // Prevent scroll jump by wrapping in a microtask
// //                                             Future.microtask(() {
// //                                               // valie10.selectVendorName(selectedVendor.vendorName);
// //                                               valie10.locationCT.text = selectedCity;
// //                                               valie10.selectedCity = selectedCity;
// //                                               // valie10.notifyListeners();
// //                                               // vendor = selectedVendor.vendorName;
// //                                               // print("11111111 ${valie10.selectedVendorName}  $vendor");
// //                                               // Don't unfocus, as this can cause scroll jump
// //                                               // FocusScope.of(context).unfocus();
// //                                             });
// //
// //                                           },
// //                                           fieldViewBuilder: (BuildContext context,
// //                                               TextEditingController fieldController,
// //                                               FocusNode focusNode,
// //                                               VoidCallback onFieldSubmitted) {
// //
// //                                             // Set initial text if there's a selected vendor
// //                                             if (valie10.selectedCity != null && valie10.selectedCity!.isNotEmpty) {
// //                                               fieldController.text = valie10.selectedCity!;
// //                                               valie10.locationCT.text = valie10.selectedCity;
// //                                             }
// //
// //                                             fieldController.addListener(() {
// //                                               valie10.locationCT.text = fieldController.text;
// //
// //                                             });
// //
// //                                             return MouseRegion(
// //                                               child: TextField(
// //                                                 controller: fieldController,
// //                                                 focusNode: focusNode,
// //                                                 style: GoogleFonts.poppins(
// //                                                   fontSize: 14,
// //                                                   color: Colors.black,
// //                                                   fontWeight: FontWeight.w400,
// //                                                 ),
// //                                                 onChanged: (text) {
// //                                                   // Don't request focus here as it can cause scroll jumps
// //                                                   // focusNode.requestFocus();
// //                                                 },
// //                                                 decoration: InputDecoration(
// //                                                   fillColor: Colors.white,
// //                                                   filled: true,
// //                                                   hoverColor: Colors.white,
// //                                                   // prefixIcon: const Icon(Icons.search,
// //                                                   //     color: Color(0xFF202020)),
// //                                                   suffixIcon: //valie10.selectedVendorName != null && valie10.selectedVendorName!.isNotEmpty ?
// //                                                   InkWell(
// //                                                     onTap: () {
// //                                                       fieldController.clear();
// //                                                       valie10.locationCT.clear();
// //                                                       valie10.selectedCity = '';
// //                                                       // Don't request focus here
// //                                                       focusNode.requestFocus();
// //                                                     },
// //                                                     child: const Icon(Icons.close,
// //                                                         color: Color(0xFF202020)),
// //                                                   ),
// //                                                   // : SizedBox(),
// //                                                   hintText: 'Search city',
// //                                                   hintStyle: const TextStyle(
// //                                                     color: Color(0xFF818181),
// //                                                     fontWeight: FontWeight.w600,
// //                                                     fontSize: 13,
// //                                                   ),
// //                                                   border: OutlineInputBorder(
// //                                                     borderSide: BorderSide.none,
// //                                                     borderRadius: BorderRadius.circular(4),
// //                                                   ),
// //                                                   enabledBorder: OutlineInputBorder(
// //                                                     borderSide: BorderSide.none,
// //                                                     borderRadius: BorderRadius.circular(4),
// //                                                   ),
// //                                                   focusedBorder: OutlineInputBorder(
// //                                                     borderSide: BorderSide.none,
// //                                                     borderRadius: BorderRadius.circular(4),
// //                                                   ),
// //                                                 ),
// //                                               ),
// //                                             );
// //                                           },
// //                                           optionsViewBuilder: (BuildContext context,
// //                                               AutocompleteOnSelected<String> onSelected,
// //                                               Iterable<String> options) {
// //                                             return Align(
// //                                               alignment: Alignment.topLeft,
// //                                               child: Material(
// //                                                 child: Container(
// //                                                   width: MediaQuery.of(context).size.width/3,
// //                                                   height: 200,
// //                                                   color: Colors.white,
// //                                                   padding: const EdgeInsets.only(bottom: 25, top: 10),
// //                                                   child: ListView.builder(
// //                                                     padding: const EdgeInsets.symmetric(horizontal: 10.0),
// //                                                     itemCount: options.length,
// //                                                     itemBuilder: (BuildContext context, int index) {
// //                                                       final option = options.elementAt(index);
// //                                                       return GestureDetector(
// //                                                         onTap: () {
// //                                                           onSelected(option);
// //                                                         },
// //                                                         child: Container(
// //                                                           color: Colors.white,
// //                                                           child: Column(
// //                                                             crossAxisAlignment: CrossAxisAlignment.start,
// //                                                             children: [
// //                                                               Text(
// //                                                                 option,
// //                                                                 style: GoogleFonts.inter(
// //                                                                   fontSize: 14,
// //                                                                   fontWeight: FontWeight.w500,
// //                                                                   color: Colors.black,
// //                                                                 ),
// //                                                               ),
// //                                                               const SizedBox(height: 10),
// //                                                             ],
// //                                                           ),
// //                                                         ),
// //                                                       );
// //                                                     },
// //                                                   ),
// //                                                 ),
// //                                               ),
// //                                             );
// //                                           },
// //                                         );
// //                                       }
// //                                   )
// //
// //
// //                                 ],
// //                               );
// //                             }
// //                         ),
// //                         Consumer<MainProvider>(
// //                             builder: (context5, val, child) {
// //                               return Row(
// //                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                                 children: [
// //                                   CustomTextField(text: "Number Of Boards",
// //                                     cntlr: val.boradsnoCT,
// //                                     focusNode: boardsCountFocus,
// //                                     nextFocusNode: sqftFocus,
// //                                     inputFormatters: [LengthLimitingTextInputFormatter(6),
// //                                       FilteringTextInputFormatter.digitsOnly
// //                                     ],
// //                                     // validator: (value) {
// //                                     //   if (value == null || value.trim().isEmpty) {
// //                                     //     return '*Required';
// //                                     //   }
// //                                     //   return null;
// //                                     // }
// //                                   ),
// //                                   CustomTextField(text: "SQFT",
// //                                     cntlr: val.sqftCT,
// //                                     focusNode: sqftFocus,
// //                                     nextFocusNode: budgetFocus,
// //                                     inputFormatters: [LengthLimitingTextInputFormatter(6),
// //                                       FilteringTextInputFormatter.digitsOnly
// //                                     ],
// //                                     // validator: (value) {
// //                                     //   if (value == null || value.trim().isEmpty) {
// //                                     //     return '*Required';
// //                                     //   }
// //                                     //   return null;
// //                                     // }
// //                                   ),
// //                                 ],
// //                               );
// //                             }
// //                         ),
// //                         Consumer<MainProvider>(
// //                             builder: (context6, val, child) {
// //                               return Row(
// //                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                                 children: [
// //                                   CustomTextField(
// //                                     text: "Budget", prefix: "₹",
// //                                     cntlr: val.budgetCT,
// //                                     focusNode: budgetFocus,
// //                                     nextFocusNode: PriceRangeFocus,
// //                                     inputFormatters: [
// //                                       FilteringTextInputFormatter.digitsOnly
// //                                     ],
// //                                   ),
// //                                   SizedBox(
// //                                     width: width/2.95,
// //                                     child: Column(
// //                                       mainAxisAlignment: MainAxisAlignment.start,
// //                                       crossAxisAlignment: CrossAxisAlignment.start,
// //                                       children: [
// //                                         Text("Price range",
// //                                           style: GoogleFonts.poppins(
// //                                             fontWeight: FontWeight.w400,
// //                                             fontSize: width / 108,
// //                                             color: cl6F7482,
// //                                           ),),
// //                                         Focus(
// //                                           focusNode: PriceRangeFocus,
// //                                           onFocusChange: (has){
// //                                             if(!has){
// //                                               campaignPeriodFocus!.requestFocus();
// //                                             }
// //                                           },
// //                                           child: Wrap( spacing: 8.0,
// //                                             children:  [
// //                                               RadioPrice(label: "Low"),
// //                                               RadioPrice(label: "Medium"),
// //                                               RadioPrice(label: "Premium"),
// //                                             ],
// //                                           ),
// //                                         ),
// //                                       ],
// //                                     ),
// //                                   )
// //                                 ],
// //                               );
// //                             }
// //                         ),
// //                         Consumer<MainProvider>(
// //                             builder: (context1, val, child) {
// //                               return Row(
// //                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                                 children: [
// //                                   Column(
// //                                     mainAxisAlignment: MainAxisAlignment.start,
// //                                     crossAxisAlignment: CrossAxisAlignment.start,
// //                                     children: [
// //                                       Text(
// //                                         "Campaign Period",
// //                                         style: GoogleFonts.poppins(
// //                                           fontWeight: FontWeight.w400,
// //                                           fontSize: width / 108,
// //                                           color: cl6F7482,
// //                                         ),
// //                                       ),
// //                                       const SizedBox(height: 8),
// //                                       Focus(
// //                                           focusNode: campaignPeriodFocus,
// //                                           onFocusChange: (hasFocus){
// //                                             if(!hasFocus){
// //                                               campStartDateFocus!.requestFocus();
// //                                             }
// //                                           },
// //                                           child: SizedBox(
// //                                               width:width/2.95,
// //                                               child: CampaignPeriodListView(labels: labels,))
// //                                       ),
// //                                     ],
// //                                   ),
// //                                   CustomTextField(
// //                                     text: 'Campaign start date',
// //                                     cntlr: val.campaignStartDateCT,
// //                                     focusNode: campStartDateFocus,
// //                                     nextFocusNode: remarksFocus,
// //                                     // errorText: val.campaignStartDateCT.text.isNotEmpty //&& !val.validateDate(val.campaignStartDateCT.text)
// //                                     //     ? val.getValidationMessage(val.campaignStartDateCT.text)//'Invalid date format'
// //                                     //     : null,
// //                                     inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9-]')),],
// //                                     textInputType: TextInputType.number,
// //                                     validator: val.getValidationMessage,
// //                                     // validator: (value) {
// //                                     //   if (value == null || value.isEmpty) {
// //                                     //     return 'Please enter a date';
// //                                     //   }
// //                                     //   if (!val.validateDate(value)) {
// //                                     //     return 'Please enter a valid date in dd-mm-yyyy format';
// //                                     //   }
// //                                     //   return null;
// //                                     // },
// //                                   ),
// //                                 ],
// //                               );
// //                             }
// //                         ),
// //                         Consumer<MainProvider>(
// //                             builder: (context1, val, child) {
// //                               return Row(
// //                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                                 children: [
// //                                   CustomTextField(
// //                                     text: "Remarks",
// //                                     cntlr: val.remarksCT,
// //                                     focusNode: remarksFocus,
// //                                     nextFocusNode: printingFocus,
// //                                     // validator: (value) {
// //                                     //   if (value == null || value.trim().isEmpty) {
// //                                     //     return '*Required';
// //                                     //   }
// //                                     //   return null;
// //                                     // }
// //                                   ),
// //                                   SizedBox(
// //                                     width: width/2.95,
// //                                     child: Consumer<MainProvider>(
// //                                         builder: (context, v, child) {
// //                                           return Focus(
// //                                             focusNode:  printingFocus,
// //                                             child: Row(
// //                                               children: [
// //                                                 // Radio<bool>(
// //                                                 //   value: true,
// //                                                 //   groupValue: v.isPrint,
// //                                                 //   activeColor: primary,
// //                                                 //   onChanged: (value) {
// //                                                 //     v.togglePrint();
// //                                                 //   },
// //                                                 // ),
// //                                                 Transform.scale(
// //                                                     scale: width/1800,
// //                                                     child: Checkbox(
// //                                                         activeColor: primary,
// //                                                         value: v.isPrint,
// //                                                         onChanged: (value) {
// //                                                           v.togglePrint();
// //                                                         })),
// //                                                 Text(
// //                                                   "Printing Requirement",
// //                                                   style: GoogleFonts.poppins(
// //                                                     fontWeight: FontWeight.w400,
// //                                                     fontSize: width / 100,
// //                                                     color: cl000000,
// //                                                   ),
// //                                                 ),
// //                                               ],
// //                                             ),
// //                                           );
// //                                         }),
// //                                   ),
// //                                 ],
// //                               );
// //                             }
// //                         ),
// //
// //                       ],
// //                     ),
// //                   ),
// //                 ),
// //                 const SizedBox(
// //                   height: 10,
// //                 ),
// //                 Consumer<MainProvider>(
// //                     builder: (context,v,child) {
// //                       return Row(
// //
// //                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                         children: [
// //                           ElevatedButton(
// //                             onPressed: () async {
// //                               if (formKey.currentState!.validate()) {
// //                                 // if (v.fromDate == null) {
// //                                 //   ScaffoldMessenger.of(context).showSnackBar(
// //                                 //     SnackBar(
// //                                 //       content: Text('Date selection is required.'),
// //                                 //       duration: Duration(seconds: 2),
// //                                 //     ),
// //                                 //   );
// //                                 //   return;
// //                                 // }
// //                                 // if (v.selectePricerange == '') {
// //                                 //   ScaffoldMessenger.of(context).showSnackBar(
// //                                 //     SnackBar(
// //                                 //       content: Text('Price range selection is required.'),
// //                                 //       duration: Duration(seconds: 2),
// //                                 //     ),
// //                                 //   );
// //                                 //   return;
// //                                 // }
// //                                 // if (v.selectedDistricts == '') {
// //                                 //   ScaffoldMessenger.of(context).showSnackBar(
// //                                 //     SnackBar(
// //                                 //       content: Text('District selection is required.'),
// //                                 //       duration: Duration(seconds: 2),
// //                                 //     ),
// //                                 //   );
// //                                 //   return;
// //                                 // }
// //                                 String id = DateTime.now().millisecondsSinceEpoch.toString();
// //                                 if(v.isNewEnquiry){
// //                                   await v.addEnquiry(true,  id ,userid, username, v.fromDate,v.addDate,[],[]);
// //                                 }else{
// //                                   await v.addEnquiry(false,  v.Eid ,userid, username, v.fromDate, v.addDate,v.selectedBoardList,v.selectedEnqBoardIdList);
// //
// //                                 }
// //                                 // v.clickAddButton("dashBoard");
// //                                 v.changeEnquiryPage("enquiry");
// //                               }
// //                             },
// //
// //
// //                             style: ElevatedButton.styleFrom(
// //                               backgroundColor: clF6F6F6,
// //                               elevation: 0,
// //                               side: BorderSide(color: primary),
// //                               shape: RoundedRectangleBorder(
// //                                 borderRadius: BorderRadius.circular(4),
// //                               ),
// //                               shadowColor: Colors.transparent,
// //                               minimumSize: Size(width / 2.9, width / 26),
// //                             ),
// //                             child: Center(
// //                               child:  v.enquiryLoading==true
// //                                   ? SizedBox(
// //                                 height: 24,
// //                                 width: 24,
// //                                 child: CircularProgressIndicator(
// //                                   color: Colors.grey,
// //                                   strokeWidth: 2,
// //                                 ),
// //                               ):
// //                               Text(
// //                                 v.isNewEnquiry?"Save":"Update",
// //                                 style: GoogleFonts.poppins(
// //                                   fontWeight: FontWeight.w600,
// //                                   fontSize: width / 90, // Text size
// //                                   color: primary, // Text color
// //                                 ),
// //                               ),
// //                             ),
// //                           ),
// //
// //                           Consumer<MainProvider>(
// //                               builder: (context1,val,child) {
// //                                 return ElevatedButton(
// //                                   onPressed: () async {
// //                                     if (formKey.currentState!.validate()) {
// //                                       // if (v.fromDate == null) {
// //                                       //   ScaffoldMessenger.of(context).showSnackBar(
// //                                       //     SnackBar(
// //                                       //       content: Text('Date selection is required.'),
// //                                       //       duration: Duration(seconds: 2),
// //                                       //     ),
// //                                       //   );
// //                                       //   return;
// //                                       // }
// //                                       // if (v.selectePricerange == '') {
// //                                       //   ScaffoldMessenger.of(context).showSnackBar(
// //                                       //     SnackBar(
// //                                       //       content: Text('Price range selection is required.'),
// //                                       //       duration: Duration(seconds: 2),
// //                                       //     ),
// //                                       //   );
// //                                       //   return;
// //                                       // }
// //                                       // if (v.selectedDistricts == '') {
// //                                       //   ScaffoldMessenger.of(context).showSnackBar(
// //                                       //     SnackBar(
// //                                       //       content: Text('District selection is required.'),
// //                                       //       duration: Duration(seconds: 2),
// //                                       //     ),
// //                                       //   );
// //                                       //   return;
// //                                       // }
// //                                       String id = DateTime.now().millisecondsSinceEpoch.toString();
// //                                       if(val.isNewEnquiry){
// //                                         await val.addEnquiry(true,  id ,userid, username, v.fromDate,v.addDate,[],[]);
// //                                       }else{
// //                                         await val.addEnquiry(false,  val.Eid ,userid, username, v.fromDate, v.addDate,v.selectedBoardList,v.selectedEnqBoardIdList);
// //
// //                                       }
// //                                       // v.clickAddButton("dashBoard");
// //                                       print("jjhgggsdzxc");
// //                                       val.clearBillBoardSelection();
// //                                       val.sortBillboardForSelectionScreen();
// //                                       print("jjhgggADAsdsdssdzxc");
// //                                       val.changeEnquiryPage('boardSelection');
// //                                     }
// //                                   },
// //                                   style: ElevatedButton.styleFrom(
// //                                     backgroundColor: primary,
// //                                     elevation: 0,
// //                                     side: BorderSide(color: primary), // Border color
// //                                     shape: RoundedRectangleBorder(
// //                                       borderRadius: BorderRadius.circular(4),
// //                                     ),
// //                                     shadowColor: Colors.transparent,
// //                                     minimumSize: Size(width / 2.9, width / 26),
// //                                   ),
// //                                   child: Center(
// //                                     child: val.enquiryLoading==true
// //                                         ? SizedBox(
// //                                       height: 24,
// //                                       width: 24,
// //                                       child: CircularProgressIndicator(
// //                                         color: Colors.grey,
// //                                         strokeWidth: 2,
// //                                       ),
// //                                     ):
// //                                     Text(
// //                                       "Continue",
// //                                       style: GoogleFonts.poppins(
// //                                         fontWeight: FontWeight.w600,
// //                                         fontSize: width / 90,
// //                                         color: clFFFFFF, // Text color
// //                                       ),
// //                                     ),
// //                                   ),
// //                                 );
// //                               }
// //                           )
// //
// //
// //                         ],
// //                       );
// //                     }
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ),
// //       ),
// //
// //     );
// //   }
// // }