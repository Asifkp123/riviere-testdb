import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/controllers/Salesman/salesmanController_SalesManager.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/orderCardLIst.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Salesman/views/homeScreen/widgets/completedOrderList.dart';

class CompletedOrderList_Widget extends StatelessWidget {
  final String locationName;
  final String bottleCount;
  final bool showDeliveryButton;
  final bool showFloorToggleButton;
  final String? shareToDriveButtonName;
  final Color? shareToDriveButtonColor;
  final Color? shareToDriveButtonTextColor;
  final Color? shareToDriveButtonIconColor;
  String addedById;
  String addedByName;
  String addedByPhone;

   CompletedOrderList_Widget({
    Key? key,
    required this.locationName,
    required this.bottleCount,
    required this.showDeliveryButton,
    required this.showFloorToggleButton,
    this.shareToDriveButtonName,
    this.shareToDriveButtonColor,
    this.shareToDriveButtonTextColor,
    this.shareToDriveButtonIconColor,
    required this.addedById,required this.addedByName,required this.addedByPhone
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<SalesmanProvider_SalesManager>(context);
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Main Card
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 19),
          height: 87,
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
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                          _buildDeliveryButton(width, height),
                        sizedBoxWT8,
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
        if (controller.isFloorListVisible) _buildFloorList(context,addedById,addedByName,addedByPhone),
      ],
    );
  }

  Widget _buildDeliveryButton(double width, double height) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        height: height / 28,
        width: width / 2.5,
        decoration: BoxDecoration(
          color: shareToDriveButtonColor ?? whiteFFFF,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.transparent),
        ),
        child: Row(
          children: [
            Image.asset(
              "assets/icons/shareDeliverIcon (2).png",
              color: shareToDriveButtonIconColor ?? blue3F9D,
              scale: 3,
            ),
            sizedBoxWT8,
            Padding(
              padding: const EdgeInsets.only(left: 4),
              child: Text(
                shareToDriveButtonName ?? "Share to Drive",
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    color: shareToDriveButtonTextColor ?? blue3F9D,
                    fontWeight: wt400,
                    fontSize: font12,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFloorList(BuildContext context,String addedById,String addedByName,String addedByPhone) {
    final controller =
        context.watch<SalesmanProvider_SalesManager>(); // Watch the controller

    return ListView.builder(
      shrinkWrap: true,
      itemCount: 3,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) => Column(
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
                Text(
                  "Floor 01",
                  style: const TextStyle(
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
                  isVisible: controller.isOrderListVisible,
                  onToggle: controller.toggleOrderListVisibility,
                ),
              ],
            ),
          ),
          SizedBox(
            height: 14,
          ),
          if (controller.isOrderListVisible) CompletedOrdersList(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,fromWhere: '',),
        ],
      ),
    );

    // ListView.builder(
    //   shrinkWrap: true,
    //   physics: const NeverScrollableScrollPhysics(),
    //   itemCount: 3, // Example count
    //   itemBuilder: (context, index) {
    //     return Padding(
    //       padding: const EdgeInsets.only(top: 10),
    //       child: Container(
    //         padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
    //         height: 42,
    //         decoration: BoxDecoration(
    //           color: Colors.white,
    //           borderRadius: BorderRadius.circular(13.6),
    //           boxShadow: [
    //             BoxShadow(
    //               color: Colors.grey.withOpacity(0.2),
    //               spreadRadius: 2,
    //               blurRadius: 13.5,
    //               offset: const Offset(0, 3),
    //             ),
    //           ],
    //         ),
    //         child: Row(
    //           children: [
    //             const Icon(Icons.layers_outlined, color: blue3F9D),
    //             sizedBoxWT10,
    //             Text(
    //               "Floor 01",
    //               style: const TextStyle(
    //                   fontWeight: FontWeight.bold, color: blue3F9D),
    //             ),
    //             sizedBoxWT20,
    //             Image.asset(
    //               'assets/icons/waterBottleIcon.png',
    //               color: blue3F9D,
    //             ),
    //             const SizedBox(width: 5),
    //             const Text(
    //               '60',
    //               style: TextStyle(
    //                 color: blue3F9D,
    //                 fontWeight: FontWeight.w600,
    //                 fontSize: 15,
    //               ),
    //             ),
    //             const Spacer(),
    //             OrderToggleButton(
    //               isVisible: controller.isFloorListVisible,
    //               onToggle: controller.toggleFloorListVisibility,
    //             ),
    //             if (controller.isFloorListVisible) OrderCardList(),
    //           ],
    //         ),
    //       ),
    //     );
    //   },
    // );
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
