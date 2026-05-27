import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../Constants/fontWeights.dart';
import '../../Modules/Driver/views/navBarScreen_Driver/navBarScreen_Driver.dart';
import '../../Modules/Sales Executive/models/customerDetailsModel.dart';
import '../../Modules/Sales Executive/views/navBar/bottomNavigation_Widget.dart';
import '../../Modules/Salesman/controllers/salesManProvider.dart';
import '../../Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import '../../Modules/Salesman/views/navBarScreen/navBarScreen.dart';
import '../buttonWidgets/primaryButton_Widget.dart';
import '../buttonWidgets/secondaryButton_Widget.dart';

class AlertBoxOrderCancellation extends StatelessWidget {
  const AlertBoxOrderCancellation({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      content: SizedBox(
        width: width * 0.88,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipOval(
              child: Image.asset(
                "assets/images/Right gif.gif",
                width: 56,
                height: 56,
                fit: BoxFit.cover,
              ),
            ),
            sizedBoxHT10,
            Text_Widget(
              text: 'Order Cancellation Successful',
              fontSize: 13,
              fontweight: wt500,
              color: black0000,
            ),
            sizedBoxHT10,
            const FittedBox(
              fit:BoxFit.fill,
              child: Text(
                'Your Order Cancellation Has Been Processed Successfully',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                ),
                overflow: TextOverflow.visible,
                softWrap: false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class OrderCancellationConfirmation extends StatelessWidget {
  CustomerDetailsModel customerData;
  String fromWhere,phoneOrderId,userDesignation;
   OrderCancellationConfirmation({super.key,required this.customerData,required this.fromWhere,required this.phoneOrderId,required this.userDesignation,});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return  AlertDialog(
      backgroundColor: whiteFFFF,
      title:  Text("Confirmation",style: GoogleFonts.inter(
        color: Colors.black,
        fontWeight: FontWeight.w500,
        fontSize: 16,
      )),
      content:  Text("Would you like to proceed with canceling the order?",style: GoogleFonts.inter(
        color: Colors.black,
        fontWeight: FontWeight.w500,
        fontSize: 14,
      )),
      actions: [
        Row(
          children: [
            Expanded(
              child: SecondaryButton_Widget(
                  text: 'No',
                  onPressed: () {
                    Navigator.pop(context);
                  }),
            ),
            sizedBoxWT10,
            Expanded(
              child:Consumer2<SalesManProvider,DriverProvider>(
                  builder: (context32,salesmanPro,driverPro,child) {
                  return PrimaryButton_Widget(
                    text: 'Yes',
                    onPressed: () async {
                      final prefs = await SharedPreferences.getInstance();
                      salesmanPro.cancelCustomerOrder(customerData,fromWhere,phoneOrderId);
                      String? userId = prefs.getString('userId');
                      String? userName = prefs.getString('userName');
                      String? phoneNumber = prefs.getString('phoneNumber');
                      String? route =  prefs.getString('route');
                      String? region =   prefs.getString('region');
                      String? regionId = prefs.getString('regionId');
                      String? jobRole = prefs.getString('job_role');
                      List<String>? routeId = prefs.getStringList('routeId');
                      if(fromWhere=="DRIVER"||(userDesignation=="Driver"&&fromWhere=="PHONE_ORDER")){
                        DateTime day = DateTime.now();
                        DateTime firstDate = DateTime(day.year, day.month, day.day);
                        DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                        driverPro.fetchSharedToDriverPendingBuilding(firstDate,endDate,route!,regionId!);
                        pushAndRemoveUntil(NavBarScreen_Driver(userId: userId!, userName: userName!, userPhone: phoneNumber!,
                          userRouteNumber: route, userRegionId: regionId!, userRegion: region!, userDesignation:jobRole!,
                          userRouteId: routeId!.first,), context);
                      }else if(fromWhere=="SALES_EXECUTIVE"||(userDesignation=="Sales Executive"&&fromWhere=="PHONE_ORDER")){
                        pushAndRemoveUntil(BottomNavigation(userId: userId!, userName: userName!, userPhone: phoneNumber!, region: region!, regionId: regionId!,), context);
                      } else{
                        final categoryProvider = Provider.of<SalesmenHomescreenProvider>(context, listen: false);
                        categoryProvider.selectCategory("Pending");
                        pushAndRemoveUntil(NavBarScreenForSaleMan(userId: userId!,
                          userName: userName!, userPhone: phoneNumber!, region:region!, regionId: regionId!, route: route!,
                          userDesignation: jobRole!, routeId: routeId!.first,), context);
                      }



                      // showDialog(
                      //   barrierDismissible:true,
                      //   context: context,
                      //   builder: (BuildContext context25) {
                      //     return const AlertBoxOrderCancellation();
                      //   },
                      // );
                      // Future.delayed(const Duration(seconds: 3), () {
                      //
                      //   pushAndRemoveUntil(NavBarScreen(userId: userData["userId"]??"", userName: userData["userName"]??"", userPhone: userData["phoneNumber"]??"", region: userData["region"]??"", regionId: userData["regionId"]??"", route: userData["route"]??""), context);
                      // });
                    },
                  );
                }
              ),
            ),
          ],
        ),
      ],
    );
  }
}




