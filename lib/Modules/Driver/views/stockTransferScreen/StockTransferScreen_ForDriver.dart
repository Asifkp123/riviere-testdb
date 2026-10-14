import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButtonWithIcon_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../Provider/Driver_provider.dart';
import '../../Transfer.dart';
import 'RejectedStockTransfersScreen.dart';
import 'StockTransferApprovedScreen_ForDriver.dart';
import 'StockTransferPendingScreen_ForDriver.dart';
import 'package:riviere/Modules/Common/StaffCouponTransferMobilePage.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Import your custom widgets and colors here
// import 'your_widgets.dart';
// import 'your_colors.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class stockTransferScreenForDriver extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String userRoute;
  String userRegionId;
  String userRegion;
  String userRouteId;
  String userDesignation;

  stockTransferScreenForDriver({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.userRoute,
    required this.userRegionId,
    required this.userRegion,
    required this.userRouteId,
    required this.userDesignation,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return DefaultTabController(
      length: 3,
      child: Consumer<DriverProvider>(
          builder: (context1, value1, child) {
            return Scaffold(
              backgroundColor: whiteF7F7,
              body: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 45,
                      child: Row(
                        children: [
                          SearchBar_Widget(
                            length: width / 2.2,
                            label: "Search",
                            onChanged: (value) {
                              value1.searchStockTransfers(value);
                            },
                          ),
                          sizedBoxWT5,
                          Expanded(
                            flex: 1,
                            child: FittedBox(
                              child: InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => Transfer(
                                          addedByPhone: addedByPhone,
                                          addedById: addedById,
                                          addedByName: addedByName,
                                          userRoute: userRoute,
                                          userRegionId: userRegionId,
                                          userRegion: userRegion,
                                          userRouteId: userRouteId,
                                          userDesignation: userDesignation,
                                        )
                                    ),
                                  );
                                },
                                child: PrimaryButtonWithIcon_Widget(
                                  onPressed: () {},
                                  text: 'Transfer',
                                ),
                              ),
                            ),
                          ),
                          sizedBoxWT5,
                          Expanded(
                            flex: 1,
                            child: FittedBox(
                              child: InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => StaffCouponTransferMobilePage(
                                        senderId: addedById,
                                        senderName: addedByName,
                                        senderRole: 'Driver',
                                        senderRegionId: userRegionId,
                                        senderRegionName: userRegion,
                                      ),
                                    ),
                                  );
                                },
                                child: Container(
                                  height: 40,
                                  padding: const EdgeInsets.symmetric(horizontal: 10),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF2C3F9D),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Center(
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(Icons.swap_horiz_rounded, color: Colors.white, size: 16),
                                        SizedBox(width: 4),
                                        Text(
                                          'Coupon',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // TabBar Section
                    Consumer<DriverProvider>(
                      builder: (context, provider, _) {
                        return Container(
                          width: 500,
                          alignment: Alignment.topLeft,
                          child: TabBar(
                            onTap: (index) async{
                              provider.setTabIndex(index);

                              if (index == 0) {
                                await provider.getDriverPendingCoupons(addedById);
                                await provider.getStockTransferPending();
                              } else if (index == 1) {
                                await provider.getStockTransferApproved();
                                await provider.getDriverApprovedCoupons(addedById);
                              }else if (index == 2) {
                                await provider.getStockTransferRejected();
                                await provider.getDriverRejectedCoupons(addedById);
                              }
                            },
                            isScrollable: false,
                            labelColor: Colors.black,
                            unselectedLabelColor: Colors.grey,
                            labelStyle: TextStyle(
                              fontSize: font22,
                              fontWeight: FontWeight.w500,
                            ),
                            unselectedLabelStyle: TextStyle(
                              fontSize: font14,
                              fontWeight: FontWeight.w400,
                            ),
                            indicator: const BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: blue8ED0,
                                  width: 3,
                                ),
                              ),
                            ),
                            dividerColor: transparent,
                            tabs: const [
                              Tab(text: 'Pending'),
                              Tab(text: 'Approved'),
                              Tab(text: 'Rejected'),
                            ],
                          ),
                        );
                      },
                    ),
                    sizedBoxHT20,
                    Expanded(
                      child: Consumer<DriverProvider>(
                        builder: (context5, provider, _) {
                          return IndexedStack(
                            index: provider.currentTabIndex,
                            children: [
                              StockTransferPendingScreenForDriver(driverId: addedById,),
                              const StockTransferApprovedScreenForDriver(),
                              const Rejectedstocktransfersscreen(),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
      ),
    );
  }
}
class SearchBar_Widget extends StatelessWidget {
  final double? length;
  final double? boxHeight;
  final Color? iconColor;
  final String? label;
  final String? hintText;
  final Color? textColor;
  final TextEditingController? controller;
  final void Function()? onTap;
  final void Function(String)? onSubmitted;
  final void Function(String)? onChanged;
  final void Function(String)? onClear;
  final Widget? suffixIcon;
  final String? selectedContainer; // New parameter
  final Widget? containerWidget;
  final Color? borderColor;
  final double? borderRadius;
  final double? iconSize;
  final double? fontSize;
  final bool? readOnly;

  const SearchBar_Widget({
    super.key,
    this.length,
    this.boxHeight,
    this.iconColor,
    this.label,
    this.textColor,
    this.hintText,
    this.suffixIcon,
    this.controller,
    this.onChanged,
    this.selectedContainer,
    this.containerWidget,
    this.borderRadius,
    this.borderColor,
    this.iconSize,
    this.fontSize,
    this.onTap,
    this.onSubmitted,
    this.readOnly,
    this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return SizedBox(
        height: boxHeight ?? 50,
        width: length ?? width / 1,
        child: TextField(
          onSubmitted: onSubmitted,
          readOnly: readOnly ?? false,
          onTap: onTap,
          controller: controller,
          onChanged: onChanged,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.only(bottom: 11),
            filled: true,
            fillColor: whiteFFFF,
            hintText: label,
            hintStyle: GoogleFonts.poppins(
              textStyle: TextStyle(
                fontSize: fontSize ?? font14,
                fontWeight: wt400,
                color: textColor ?? grey5454,
              ),
            ),
            prefixIcon: containerWidget ??
                Icon(
                  Icons.search,
                  color: iconColor ?? black0000,
                  size: iconSize,
                ),
            suffixIcon: suffixIcon,
            border: OutlineInputBorder(
              borderSide: BorderSide(
                color: borderColor ?? greyDEDEDE,
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular(
                (borderRadius ?? 12),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: borderColor ?? greyDEDEDE,
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular(
                (borderRadius ?? 12),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? 12),
              borderSide: BorderSide(
                color: borderColor ?? greyDEDEDE,
                width: 1,
              ),
            ),
          ),
        ));
  }
}
