import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/orderCardLIst.dart';
import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Admin(web)/views/routes/floorDetailsList_widget/floorDetailsList_widget.dart';

class PendingDetailsCardWidget extends StatelessWidget {
  final String locationName;
  final String bottleCount;
  final bool showDeliveryButton;
  final bool showFloorToggleButton;
  final String? shareToDriveButtonName;
  final Color? shareToDriveButtonColor;
  final Color? shareToDriveButtonTextColor;
  final Color? shareToDriveButtonIconColor;

  const PendingDetailsCardWidget({
    super.key,
    required this.locationName,
    required this.bottleCount,
    required this.showDeliveryButton,
    required this.showFloorToggleButton,
    this.shareToDriveButtonName,
    this.shareToDriveButtonColor,
    this.shareToDriveButtonTextColor,
    this.shareToDriveButtonIconColor,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<SalesmanController_SalesManager>(context);
    final width = MediaQuery
        .of(context)
        .size
        .width;
    final height = MediaQuery
        .of(context)
        .size
        .height;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Main Card
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          // height: 87,
          decoration: BoxDecoration(
            color: blue3F9D,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              const CircleAvatar(
                backgroundImage: AssetImage('assets/icons/buildingIcon.png'),
                radius: 23.64,
              ),
              const SizedBox(width: 15.6),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text_Widget(
                      text: locationName,
                      fontSize: 15,
                      fontweight: FontWeight.w700,
                      color: whiteFFFF,
                    ),
                    const SizedBox(height: 10),
                    Row(

                      children: [
                        Row(
                          children: [
                            Image.asset(
                              'assets/icons/water_bottle.png',
                              color: whiteFFFF,
                              scale: 3,
                            ),
                            sizedBoxWT5,
                            Text(
                              bottleCount,
                              style: const TextStyle(
                                color: whiteFFFF,
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        if (showDeliveryButton)
                          _buildDeliveryButton(width, height, context),
                        sizedBoxWT10,
                        if (showFloorToggleButton)
                          FloorToggleButton(
                            isVisible: controller.isFloorListVisible,
                            onToggle: controller.toggleFloorListVisibility,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Expanded Floor List
        if (controller.isFloorListVisible) _buildFloorList(context),
      ],
    );
  }
  Widget _buildFloorList(BuildContext context) {
    final controller = context
        .watch<SalesmanController_SalesManager>();

    return ListView.builder(
      shrinkWrap: true,
      itemCount: 3,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) =>
          Column(
            children: [
              sizedBoxHT10,
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(13.6),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 13.5,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(Icons.layers_outlined, color: blue3F9D),
                    sizedBoxWT10,
                    const Text(
                      "Floor 01",
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: blue3F9D),
                    ),
                    sizedBoxWT20,
                    Image.asset(
                      'assets/icons/waterBottleIcon.png',
                      color: blue3F9D,
                    ),
                    const SizedBox(width: 5),
                    const Text(
                      '60',
                      style: TextStyle(
                        color: blue3F9D,
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                    const Spacer(),
                    OrderToggleButton(
                        isVisible: controller.isDropdownOpen(index),
                        onToggle: (){controller.toggleDropdown(index);}
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 14,
              ),
              if (controller.isDropdownOpen(index)) OrderCardList(),
            ],
          ),
    );
  }

  Widget _buildDeliveryButton(double width, double height,
      BuildContext context) {
    return InkWell(
      onTap: () {
        if (shareToDriveButtonName == "Change Day or Route") {
          showChangeDayOrRouteDialog(context);
        }
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        height: height / 28,
        decoration: BoxDecoration(
          color: shareToDriveButtonColor ?? whiteFFFF,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.transparent),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              "assets/icons/shareDeliverIcon (2).png",
              color: shareToDriveButtonIconColor ?? blue3F9D,
              scale: 3,
            ),

            Padding(
              padding: const EdgeInsets.only(left: 4),
              child: Text(
                shareToDriveButtonName ?? "Share to Drive",
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    color: shareToDriveButtonTextColor ?? blue3F9D,
                    fontWeight: wt500,
                    fontSize: font14,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }



  void showChangeDayOrRouteDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: whiteF4F4,
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Container(
            width: 400,
            padding: const EdgeInsets.symmetric(vertical: 1),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                sizedBoxHT10,
                Text_Widget(
                  text: 'Change Day or Route',
                  fontSize: font14,
                  fontweight: wt600,
                  color: black1111,
                ),
               const DropDownButton_Widget(items: ['Route 101','Route 102','Route 103','Route 104','Route 105'],label: 'Route',title: 'Category',),
                sizedBoxHT10,
                const DropDownButton_Widget(items: ['Route 101','Route 102','Route 103','Route 104','Route 105'],label: 'Route',title: 'Change to',),
                sizedBoxHT20,
                Row(
                  children: [
                    Expanded(
                        child: SecondaryButton_Widget(
                            text: 'Cancel',
                            onPressed: () {
                              Navigator.pop(context);
                            })),
                    sizedBoxWT10,
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: "Send Request",
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

//currect
class FloorToggleButton extends StatelessWidget {
  final bool isVisible;
  final VoidCallback onToggle;

  const FloorToggleButton({
    Key? key,
    required this.isVisible,
    required this.onToggle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onToggle,
      child: Container(
        height: 31,
        width: 31,
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Icon(
            isVisible ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
            color: blue3F9D,
            size: 30,
          ),
        ),
      ),
    );
  }
}

class OrderToggleButton extends StatelessWidget {
  final bool isVisible;
  final VoidCallback onToggle;

  const OrderToggleButton(
      {super.key, required this.isVisible, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onToggle,
      child: Container(
        height: 31,
        width: 31,
        decoration: BoxDecoration(
          color: whiteFFFF,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Icon(
            isVisible ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
            color: blue3F9D,
            size: 30,
          ),
        ),
      ),
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/fontSize.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
// import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/orderCardLIst.dart';
// import 'package:riviere/Widgets/textWidget/dropDownButton_Widget.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
//
// import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
// import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
// import '../../../../Admin(web)/views/routes/floorDetailsList_widget/floorDetailsList_widget.dart';
//
// class PendingDetailsCardWidget extends StatelessWidget {
//   final String locationName;
//   final String bottleCount;
//   final bool showDeliveryButton;
//   final bool showFloorToggleButton;
//   final String? shareToDriveButtonName;
//   final Color? shareToDriveButtonColor;
//   final Color? shareToDriveButtonTextColor;
//   final Color? shareToDriveButtonIconColor;
//
//   const PendingDetailsCardWidget({
//     super.key,
//     required this.locationName,
//     required this.bottleCount,
//     required this.showDeliveryButton,
//     required this.showFloorToggleButton,
//     this.shareToDriveButtonName,
//     this.shareToDriveButtonColor,
//     this.shareToDriveButtonTextColor,
//     this.shareToDriveButtonIconColor,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final controller = Provider.of<SalesmanController_SalesManager>(context);
//     final width = MediaQuery
//         .of(context)
//         .size
//         .width;
//     final height = MediaQuery
//         .of(context)
//         .size
//         .height;
//
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         // Main Card
//         Container(
//           padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//           // height: 87,
//           decoration: BoxDecoration(
//             color: blue3F9D,
//             borderRadius: BorderRadius.circular(20),
//           ),
//           child: Row(
//             children: [
//               const CircleAvatar(
//                 backgroundImage: AssetImage('assets/icons/buildingIcon.png'),
//                 radius: 23.64,
//               ),
//               const SizedBox(width: 15.6),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Text_Widget(
//                       text: locationName,
//                       fontSize: 15,
//                       fontweight: FontWeight.w700,
//                       color: whiteFFFF,
//                     ),
//                     const SizedBox(height: 10),
//                     Row(
//
//                       children: [
//                         Row(
//                           children: [
//                             Image.asset(
//                               'assets/icons/water_bottle.png',
//                               color: whiteFFFF,
//                               scale: 3,
//                             ),
//                             sizedBoxWT5,
//                             Text(
//                               bottleCount,
//                               style: const TextStyle(
//                                 color: whiteFFFF,
//                                 fontWeight: FontWeight.w600,
//                                 fontSize: 15,
//                               ),
//                             ),
//                           ],
//                         ),
//                         const Spacer(),
//                         if (showDeliveryButton)
//                           _buildDeliveryButton(width, height, context),
//                         sizedBoxWT10,
//                         if (showFloorToggleButton)
//                           FloorToggleButton(
//                             isVisible: controller.isFloorListVisible,
//                             onToggle: controller.toggleFloorListVisibility,
//                           ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//
//         // Expanded Floor List
//         if (controller.isFloorListVisible) _buildFloorList(context),
//       ],
//     );
//   }
//
//   Widget _buildDeliveryButton(double width, double height,
//       BuildContext context) {
//     return InkWell(
//       onTap: () {
//         if (shareToDriveButtonName == "Change Day or Route") {
//           showChangeDayOrRouteDialog(context);
//         }
//       },
//       borderRadius: BorderRadius.circular(16),
//       child: Container(
//         padding: const EdgeInsets.symmetric(horizontal: 5),
//         height: height / 28,
//         decoration: BoxDecoration(
//           color: shareToDriveButtonColor ?? whiteFFFF,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: Colors.transparent),
//         ),
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Image.asset(
//               "assets/icons/shareDeliverIcon (2).png",
//               color: shareToDriveButtonIconColor ?? blue3F9D,
//               scale: 3,
//             ),
//
//             Padding(
//               padding: const EdgeInsets.only(left: 4),
//               child: Text(
//                 shareToDriveButtonName ?? "Share to Drive",
//                 style: GoogleFonts.poppins(
//                   textStyle: TextStyle(
//                     color: shareToDriveButtonTextColor ?? blue3F9D,
//                     fontWeight: wt500,
//                     fontSize: font14,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildFloorList(BuildContext context) {
//     final controller = context
//         .watch<SalesmanController_SalesManager>();
//
//     return ListView.builder(
//       shrinkWrap: true,
//       itemCount: 3,
//       physics: const NeverScrollableScrollPhysics(),
//       itemBuilder: (context, index) =>
//           Column(
//             children: [
//               sizedBoxHT10,
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 10),
//                 height: 42,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(13.6),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.grey.withOpacity(0.2),
//                       spreadRadius: 2,
//                       blurRadius: 13.5,
//                       offset: const Offset(0, 3),
//                     ),
//                   ],
//                 ),
//                 child: Row(
//                   children: [
//                     const Icon(Icons.layers_outlined, color: blue3F9D),
//                     sizedBoxWT10,
//                     const Text(
//                       "Floor 01",
//                       style: TextStyle(
//                           fontWeight: FontWeight.bold, color: blue3F9D),
//                     ),
//                     sizedBoxWT20,
//                     Image.asset(
//                       'assets/icons/waterBottleIcon.png',
//                       color: blue3F9D,
//                     ),
//                     const SizedBox(width: 5),
//                     const Text(
//                       '60',
//                       style: TextStyle(
//                         color: blue3F9D,
//                         fontWeight: FontWeight.w600,
//                         fontSize: 15,
//                       ),
//                     ),
//                     const Spacer(),
//                     OrderToggleButton(
//                       isVisible: controller.isOrderListVisible,
//                       onToggle: controller.toggleOrderListVisibility,
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(
//                 height: 14,
//               ),
//               if (controller.isOrderListVisible) FloordetailslistWidget(),
//             ],
//           ),
//     );
//   }
//
//   void showChangeDayOrRouteDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           backgroundColor: whiteF4F4,
//           insetPadding: const EdgeInsets.symmetric(horizontal: 10),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(15),
//           ),
//           content: Container(
//             width: 400,
//             padding: const EdgeInsets.symmetric(vertical: 1),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 sizedBoxHT10,
//                 Text_Widget(
//                   text: 'Change Day or Route',
//                   fontSize: font14,
//                   fontweight: wt600,
//                   color: black1111,
//                 ),
//                const DropDownButton_Widget(items: ['Route 101','Route 102','Route 103','Route 104','Route 105'],label: 'Route',title: 'Category',),
//                 sizedBoxHT10,
//                 const DropDownButton_Widget(items: ['Route 101','Route 102','Route 103','Route 104','Route 105'],label: 'Route',title: 'Change to',),
//                 sizedBoxHT20,
//                 Row(
//                   children: [
//                     Expanded(
//                         child: SecondaryButton_Widget(
//                             text: 'Cancel',
//                             onPressed: () {
//                               Navigator.pop(context);
//                             })),
//                     sizedBoxWT10,
//                     Expanded(
//                       child: PrimaryButton_Widget(
//                         text: "Send Request",
//                         onPressed: () {
//                           Navigator.pop(context);
//                         },
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
//
// //currect
// class FloorToggleButton extends StatelessWidget {
//   final bool isVisible;
//   final VoidCallback onToggle;
//
//   const FloorToggleButton({
//     Key? key,
//     required this.isVisible,
//     required this.onToggle,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onToggle,
//       child: Container(
//         height: 31,
//         width: 31,
//         decoration: BoxDecoration(
//           color: whiteFFFF,
//           borderRadius: BorderRadius.circular(10),
//         ),
//         child: Center(
//           child: Icon(
//             isVisible ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
//             color: blue3F9D,
//             size: 30,
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class OrderToggleButton extends StatelessWidget {
//   final bool isVisible;
//   final VoidCallback onToggle;
//
//   const OrderToggleButton(
//       {super.key, required this.isVisible, required this.onToggle});
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onToggle,
//       child: Container(
//         height: 31,
//         width: 31,
//         decoration: BoxDecoration(
//           color: whiteFFFF,
//           borderRadius: BorderRadius.circular(10),
//         ),
//         child: Center(
//           child: Icon(
//             isVisible ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
//             color: blue3F9D,
//             size: 30,
//           ),
//         ),
//       ),
//     );
//   }
// }
