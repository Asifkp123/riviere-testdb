import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Store%20Operator/views/routeHomeScreen/view/routeScreen/routeScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/driverAppbar_Widget.dart';
import 'package:riviere/Widgets/searchBar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class routeHomeScreen_storeOperator extends StatelessWidget {
  const routeHomeScreen_storeOperator({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF7F7,
      // appBar: DriverAppBarWidget(
      //   title: 'Store Operator',
      //   subtitle: 'Abu Dhabi',
      //   height: height / 13,
      // ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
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
              sizedBoxHT20,
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  image: const DecorationImage(
                      image: AssetImage(
                        'assets/images/routesBG.png',
                      ),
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
                        sizedBoxHT10,
                        Text_Widget(
                          text: "Closed",
                          fontSize: font14,
                          color: greenB315,
                          fontweight: FontWeight.w500,
                        ),
                        sizedBoxHT10,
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
                        sizedBoxHT10,
                        Text_Widget(
                          text: "40",
                          fontSize: font14,
                          color: greenB315,
                          fontweight: FontWeight.w500,
                        ),
                        sizedBoxHT10,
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
                itemCount: 14,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final routeName = 'Route -${105 + index}';
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => RouteScreen_StoreOperator(
                                routeName: routeName,
                              ),
                            ));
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
                              text: routeName,
                              fontSize: font14,
                              fontweight: FontWeight.w500,
                            ),
                            Spacer(),
                            Text_Widget(
                              text: index % 2 == 0 ? "Closed" : "",
                              fontSize: font14,
                              fontweight: FontWeight.w600,
                              color: greenB315,
                            ),
                            Text_Widget(
                              text: index % 2 != 0 ? "Pending" : "",
                              fontSize: font14,
                              fontweight: FontWeight.w600,
                              color: orange9500,
                            )
                          ],
                        ),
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
