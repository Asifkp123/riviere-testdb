import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Driver/views/homeScreen.dart/homeScreen.dart';
import 'package:riviere/Modules/Driver/views/navBarScreen_Driver/profileScreenForDriver.dart';

import '../../Modules/Sales Executive/views/homeScreen/view/informationScreen/information_Screen.dart';
import '../textWidget/texts_Widget.dart';

class DriverAppbar_WidgetNew extends StatelessWidget
    implements PreferredSizeWidget {
  final String title;
  final String subtitle;
  final double height;
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  const DriverAppbar_WidgetNew({
    super.key,
    required this.title,
    required this.subtitle,
    required this.height,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
  });

//new one
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return Consumer<DriverProvider>(builder: (context1, value, child) {
      return AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        toolbarHeight: height,
        elevation: 0,
        titleSpacing: 0,
        leading: InkWell(
          onTap: () {
            callNext(
              ProfileScreenForDriver(
                userId: addedById,
                userName: addedByName,
                userPhone: addedByPhone,
              ),
              context,
            );
          },
          child: Transform.scale(
            scale: 0.6,
            child: CircleAvatar(
              radius: 15,
              backgroundColor: Colors.white,
              child: ClipOval(
                child: value.currentStaffDetails != null &&
                    value.currentStaffDetails!.staffImage.isNotEmpty
                    ? Image.network(
                  value.currentStaffDetails!.staffImage,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: double.infinity,
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) {
                      return child;
                    } else {
                      return const Center(
                        child: SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.grey,
                          ),
                        ),
                      );
                    }
                  },
                  errorBuilder: (context, error, stackTrace) {
                    return Image.asset('assets/person.png', fit: BoxFit.cover);
                  },
                )
                    : Image.asset('assets/person.png', fit: BoxFit.cover),
              ),
            ),
          ),
        ),


        title: FittedBox(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: title,
                    fontSize: font14,
                    color: blue3F9D,
                    fontweight: wt600,
                  ),
                  Text_Widget(
                    text: subtitle,
                    fontSize: font14,
                    color: grey5454,
                    fontweight: wt600,
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          // Stack(
          //   children: [
          //     Container(
          //       margin: const EdgeInsets.symmetric(horizontal: 10),
          //       height: height,
          //       width: width / 4.8,
          //       child: Icon(
          //         Icons.notifications_none,
          //         color: blue3F9D,
          //         size: 28,
          //       ),
          //     ),
          //     Positioned(
          //       left: 50,
          //       top: 18,
          //       child: CircleAvatar(
          //         radius: 8,
          //         backgroundColor: red3B30,
          //         child: Text_Widget(
          //           text: "3",
          //           fontSize: font12,
          //           fontweight: wt400,
          //           color: whiteFFFF,
          //         ),
          //       ),
          //     )
          //   ],
          // )
          //
          Consumer<DriverProvider>(
              builder: (context4,value4,child) {
              return Stack(
                children: [
                  InkWell(
                    onTap: () async{
                    // await  value4.fetchNotifications();
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => NotificationScreen_Driver(),
                          ));
                    },
                    child: const Icon(
                      Icons.notifications_outlined,
                      size: 28,
                      color: blue3F9D,
                    ),
                  ),
                  Consumer<DriverProvider>(
                    builder: (context1,value,child) {
                      return Positioned(
                        right: 0,
                        top: 0,
                        child: CircleAvatar(
                          radius: 7,
                          backgroundColor: red3B30,
                          child: Center(
                            child: Text_Widget(
                              text: value.notificationList.length.toString(),
                              fontSize: font10,
                              fontweight: wt400,
                              color: whiteFFFF,
                            ),
                          ),
                        ),
                      );
                    }
                  )
                ],
              );
            }
          ),
          sizedBoxWT10,
          IconButton(
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Information_Screen(),
                    ));
              },
              icon: const Icon(
                Icons.info_outline,
                color: blue3F9D,
                size: 28,
              ))
        ],
      );
    });
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
