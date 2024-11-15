import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Store%20Manager/views/Home%20Screen/view/Route_ForStoreManager.dart';
import 'package:riviere/Modules/Store%20Manager/views/Home%20Screen/view/routeScreen_storeManager.dart';

import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/driverAppbar_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';

class RouteScreen extends StatelessWidget {
  const RouteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF7F7,

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 10,
              ),
              Text_Widget(
                text: "Route",
                fontSize: font12,
                color: grey5454,
              ),
              const SizedBox(
                height: 5,
              ),
              const SearchBar_Widget(
                label: "Search Route",
                textColor: grey9B9B,
                iconColor: grey5454,
              ),
              const SizedBox(
                height: 10,
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: const DecorationImage(
                      image: AssetImage('assets/images/routesBG.png'),
                      fit: BoxFit.cover),
                  color: Colors.white,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "Total Routes",
                          fontSize: font14,
                          fontweight: FontWeight.w500,
                        ),
                        const SizedBox(
                          height: 2,
                        ),
                        Text_Widget(
                          text: "Closed",
                          fontSize: font14,
                          color: greenB315,
                          fontweight: FontWeight.w500,
                        ),
                        const SizedBox(
                          height: 2,
                        ),
                        Text_Widget(
                          text: "Pending",
                          fontSize: font14,
                          color: orange9500,
                          fontweight: FontWeight.w500,
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "62",
                          fontSize: font14,
                          fontweight: FontWeight.w500,
                        ),
                        const SizedBox(
                          height: 2,
                        ),
                        Text_Widget(
                          text: "40",
                          fontSize: font14,
                          color: greenB315,
                          fontweight: FontWeight.w500,
                        ),
                        const SizedBox(
                          height: 2,
                        ),
                        Text_Widget(
                          text: "22",
                          fontSize: font14,
                          color: orange9500,
                          fontweight: FontWeight.w500,
                        ),
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              ListView.builder(
                shrinkWrap: true,
                itemCount: 10,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: InkWell(
                      onTap:  () {
                        callNext(RouteScreen_StoreManager(), context);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                        decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12)),
                        child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: const Color(0x26008ED0),
                              child: Image.asset(
                                "assets/icons/routeIcon.png",color: blue3F9D,
                                scale: 2.5,
                              ),
                            ),
                            title: Text_Widget(
                              text: 'Route -105',
                              fontSize: font14,
                              fontweight: FontWeight.w500,
                            ),
                            trailing: Text_Widget(
                              text: index % 2 == 0 ? "Closed" : "",
                              fontSize: font14,
                              fontweight: FontWeight.w600,
                              color: greenB315,
                            )),
                      ),
                    ),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
