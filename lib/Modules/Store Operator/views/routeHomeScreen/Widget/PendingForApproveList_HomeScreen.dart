import 'package:flutter/material.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Operator/views/routeHomeScreen/view/routeScreen/routeScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../view/ClosedPage.dart';

Widget PendingForApproveList(String addedById,
    String addedByName,
    String addedByPhone){
  final List<String> routeNames = ["Route -110","Route -111","Route -112","Route -113","Route -114","Route -115",];
  return  ListView.builder(
    shrinkWrap: true,
    itemCount: 6,
    physics: const NeverScrollableScrollPhysics(),
    itemBuilder: (context, index) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: InkWell(
          onTap: () {
            // callNext(RoutePendingScreen(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,regionId: '',routeid: '',), context);
          },
          child: Container(
            height: 48,
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundColor: const Color(0x26008ED0),
                  child: Image.asset(
                    "assets/icons/route-03New.png",
                    scale: 4,
                    color: black0000,
                  ),
                ),
                SizedBox(width: 8),
                Text_Widget(
                  text: routeNames[index],
                  fontSize: font14,
                  fontweight: FontWeight.w500,
                ),
                Spacer(),
                Text_Widget(
                  text: "Pending For Approval" ,
                  fontSize: font14,
                  fontweight: FontWeight.w600,
                  color: orange9500,
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
