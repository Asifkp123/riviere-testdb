import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/customerCardWidget.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import 'package:provider/provider.dart';
import '../../../controllers/Route_Controllers.dart';
import 'active_customer_details_for_route.dart';


class CustomersForRoute extends StatelessWidget {
  const CustomersForRoute({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: "Customers",
        fontSize: 16,
        fontWeight: wt600,
      ),
      body: Consumer<RouteProvider>(
        builder: (context, customerProvider, child) {
          return SingleChildScrollView(
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: SearchBar_Widget(
                    label: "Search Customer",
                    textColor: grey5454,
                    iconColor: grey5454,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: customerProvider.itemCount,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: (){
                          callNext(const ActiveCustomerDetailsForRoute(), context);
                        },
                        child:  Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Container(
                              decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child:const Padding(
                                padding: EdgeInsets.symmetric(horizontal: 12,vertical: 10),
                                child: CustomerCardWidget(showContactButtons:true),
                              )
                            // Padding(
                            //       padding:
                            //           const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                            //       child:
                            // Column(
                            //   children: [
                            //     Row(
                            //       children: [
                            //         Image.asset(
                            //           "assets/images/user 2.png",
                            //           width: 28.5,
                            //           height: 28.5,
                            //         ),
                            //         sizedBoxWT5,
                            //         Column(
                            //           crossAxisAlignment: CrossAxisAlignment.start,
                            //           children: [
                            //             Text_Widget(
                            //               text: 'Muhammed Al Waris P Khamarudheen',
                            //               fontSize: 14,
                            //               fontweight: wt600,
                            //             ),
                            //             Text_Widget(
                            //               text: '+0548392361',
                            //               fontSize: 14,
                            //               fontweight: wt400,
                            //             ),
                            //             Text_Widget(
                            //               text: 'J14602',
                            //               fontSize: 14,
                            //               fontweight: wt400,
                            //             )
                            //           ],
                            //         ),
                            //       ],
                            //     ),
                            //     sizedBoxHT5,
                            //     Row(
                            //       children: [
                            //         const Icon(
                            //           Icons.corporate_fare_outlined,
                            //           color: black0000,
                            //           size: 18,
                            //         ),
                            //         sizedBoxWT5,
                            //         Text_Widget(
                            //           text: 'Shadiya Buliding - 101 A',
                            //           fontSize: 14,
                            //           fontweight: wt400,
                            //         )
                            //       ],
                            //     ),
                            //     sizedBoxHT10,
                            //     Row(
                            //       children: [
                            //         Image.asset(
                            //           'assets/images/Frame 15893.png',
                            //           scale: 4,
                            //         ),
                            //         sizedBoxWT3,
                            //         Text_Widget(
                            //           text: '109',
                            //           fontSize: 14,
                            //           fontweight: wt400,
                            //         ),
                            //         sizedBoxWT10,
                            //         Image.asset(
                            //           "assets/icons/Frame 15909.png",
                            //           scale: 4,
                            //         ),
                            //         sizedBoxWT3,
                            //         Text_Widget(
                            //           text: '5',
                            //           fontSize: 14,
                            //           fontweight: wt400,
                            //         ),
                            //         sizedBoxWT10,
                            //         Image.asset(
                            //           "assets/images/bed.png",
                            //           scale: 4,
                            //         ),
                            //         sizedBoxWT3,
                            //         Text_Widget(
                            //           text: '306',
                            //           fontSize: 14,
                            //           fontweight: wt400,
                            //         ),
                            //         const Spacer(),
                            //         Row(
                            //           children: [
                            //             Image.asset(
                            //               'assets/mapButton.png',
                            //               scale: 3,
                            //             ),
                            //             sizedBoxWT5,
                            //             Image.asset(
                            //               'assets/whatsAppButton.png',
                            //               scale: 3,
                            //             ),
                            //             sizedBoxWT5,
                            //             Image.asset(
                            //               'assets/callButton.png',
                            //               scale: 3,
                            //             ),
                            //           ],
                            //         ),
                            //       ],
                            //     ),
                            //   ],
                            // ),
                            // ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                sizedBoxHT10,
                Container(
                  width: MediaQuery.of(context).size.width,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  color: blueF3FF,
                  child: Center(
                    child: PrimaryButton_Widget(
                      text: 'Show More',
                      onPressed: customerProvider.loadMoreItems, // Calls loadMoreItems to show all
                      backgroundColor: blue8ED0,
                      height: 48,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
