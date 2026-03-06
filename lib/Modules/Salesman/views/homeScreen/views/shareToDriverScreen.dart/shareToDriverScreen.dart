import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/deliveryInfoCard_Widgets.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../Constants/fontWeights.dart';
import '../../../../../SalesManager/views/SalesManScreen/Views/SalesmanWithThreeTab.dart';
import '../../../../../SalesManager/views/navigationScreen/salesmanager_navigation_screen.dart';
import '../../../../controllers/salesManProvider.dart';
import '../../../../controllers/salesmanHomeScreenController.dart';
import '../../../../widgets/orderCancellation_ForSalesman.dart';
import '../../../navBarScreen/navBarScreen.dart';
import '../../widgets/salesmanSalesBuildings.dart';

class ShareToDriverScreen extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  final dynamic building;
  String from;
   ShareToDriverScreen({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.building,required this.from});

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesManProvider>(
      builder: (context23,salesmanPro,child) {
        return PopScope(
          canPop:true,
          onPopInvoked: (didPop){
            salesmanPro.collapseAllBuildings();
          },
          child: Scaffold(
            backgroundColor: whiteF7F7,

             body: SafeArea(
               child: ListView(
                          children: [
               const SizedBox(
                 height: 20,
               ),
                           Consumer2<SalesManProvider,SalesmenHomescreenProvider>(
               builder: (context56, provider,salesHomePro, child) {
               
                          return Padding(
               padding: const EdgeInsets.symmetric(horizontal: 10,),
               child: BuildingTile(
                 building: building,
                 provider: provider,
                 addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, fromWhere: 'SHARE TO DRIVER',
                 from: '',
               ),
                          );
               },
               ),
                          ],
               ),
             ),
            bottomNavigationBar: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 12),
                child: Row(
                  children: [
                    Expanded(
                      child: Consumer<SalesManProvider>(
                        builder: (context32,salesmanPro,child) {
                          return PrimaryButton_Widget(
                            text: "Share to Driver",
                            onPressed: () async {
                              final prefs = await SharedPreferences.getInstance();
                              String? route =  prefs.getString('route');
                              String? section = prefs.getString('section');
                              String? regionId = prefs.getString('regionId');
                              String routeId = prefs.getStringList('routeId')?.first ?? '';
                              DateTime day = DateTime.now();
                              DateTime firstDate = DateTime(day.year, day.month, day.day);
                              DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                              salesmanPro.fetchSaleBuildings('pending',firstDate,endDate,routeId,route!,regionId!,section!);
                              salesmanPro.shareToDriverSalesBuildings(building.buildingId,building.name,building.section);
                             _showCustomBottomSheetAndNavigate(context,from);
              
                            },
                          );
                        }
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }
    );
  }

  void showConfirmationDialog(BuildContext context) {}

  void _showCustomBottomSheetAndNavigate(BuildContext context,from) {
    String gifImage = getGifForCategory();
    SalesManProvider salesmanPro=Provider.of<SalesManProvider>(context,listen: false);

    showModalBottomSheet(
      backgroundColor: Colors.white,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      isDismissible: false,
      builder: (BuildContext bottomSheetContext) {
        return SafeArea(
          child: WillPopScope(
            onWillPop: () async => false,
            child: Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      ClipOval(
                        child: Image.asset(
                          gifImage,
                          width: 56,
                          height: 56,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: "Successfully shared with driver",
                            fontSize: 14,
                            fontweight: wt500,
                            color: black0000,
                          ),
                          // Text_Widget(
                          //   text: "Your order has been successfully shared with \nthe driver for prompt delivery",
                          //   fontSize: 11,
                          //   fontweight: wt400,
                          //   color: grey5454,
                          // ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );

    Future.delayed(const Duration(seconds: 3), () async {
      final userData = await salesmanPro.getUserData();
     from=='salesman'?
      pushAndRemoveUntil(NavBarScreenForSaleMan(userId: userData["userId"]??"", userName: userData["userName"]??"", userPhone: userData["phoneNumber"]??"", region: userData["region"]??"", regionId: userData["regionId"]??"", route: userData["route"]??"", userDesignation: userData["job_role"]??"", routeId: userData["routeId"]??"",), context)
     : pushAndRemoveUntil(SalesManagerNavBarScreen(addedById: userData["userId"]??"", addedByName: userData["userName"]??"", addedByPhone: userData["phoneNumber"]??"", salesmanRegion: userData["region"]??"", sMRegionId: userData["regionId"]??"", ), context);

    });
  }

  String getGifForCategory() {
    return 'assets/rightTick.png';
  }
}
