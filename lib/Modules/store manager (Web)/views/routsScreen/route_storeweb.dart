import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class RouteStoreweb extends StatelessWidget {
  RouteStoreweb({super.key});

  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<DashboardScreenControllerForStoreManager>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Container(
        padding:
            EdgeInsets.symmetric(horizontal: width / 80, vertical: width / 80),
        height: height,
        //width: width,
        decoration: BoxDecoration(
          color: whiteFFFF,
          border: Border.all(color: greyEBEB),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white,
                    border: Border.all(color: greyEBEB)),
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
                          text: "Pending For Approvel",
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
              SizedBox(
                height: 10,
              ),
              TextField(
                textAlign: TextAlign.left,
                decoration: InputDecoration(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    borderSide: BorderSide(width: 0.5, color: greyEBEB),
                  ),
                  focusedBorder: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    borderSide:
                        BorderSide(width: 0.5, color: greyEBEB), // grey5454
                  ),
                  enabledBorder: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    borderSide:
                        BorderSide(width: 0.5, color: greyEBEB), // grey5454
                  ),
                  hintText: "Select Routes",
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    color: grey9B9B,
                  ),
                  hintStyle: TextStyle(
                    color: grey9B9B,
                    fontSize: 14,
                    fontFamily: 'Poppins',
                    fontWeight: wt500,
                    height: 0,
                  ),
                ),
                style: TextStyle(fontWeight: wt400, fontSize: 14),
              ),
              sizedBoxHT10,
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
                        provider.showRouteBottleStoreWebScreen();
                        // callNext(RouteBottleStoreweb(), context);
                      },
                      child: Container(
                        margin: EdgeInsets.only(bottom: 5, left: 2, right: 2),
                        height: 48,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                        ),
                        decoration: BoxDecoration(
                            color: whiteFFFF,
                            boxShadow: [
                              BoxShadow(
                                color: Color(
                                    0x0F000000), // Equivalent to #0000000F (6% opacity)
                                offset: Offset(0, 1), // No offset
                                blurRadius: 16, // Blur radius
                                spreadRadius: 0, // Spread radius
                              ),
                            ],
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
                              text: index == 0 ||
                                      index == 1 ||
                                      index == 2 ||
                                      index == 3 ||
                                      index == 4
                                  ? "Closed"
                                  : "",
                              fontSize: font12,
                              fontweight: FontWeight.w600,
                              color: greenB315,
                            ),
                            Text_Widget(
                              text: index == 5 ||
                                      index == 6 ||
                                      index == 7 ||
                                      index == 8 ||
                                      index == 9 ||
                                      index == 10 ||
                                      index == 11 ||
                                      index == 12 ||
                                      index == 13
                                  ? "Pending For Approvel"
                                  : "",
                              fontSize: font12,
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
