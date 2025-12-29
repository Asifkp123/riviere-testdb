import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/subscriberController.dart';
import '../../../../../../Constants/myColors.dart';
import '../../GuestCustomer/Views/Home Screen/View/Coupon/CouponPage.dart';
import '../AddToCart/addToCartSubApp.dart';
import '../Cart/CartPageSubApp.dart';
import '../Home/views/HomeScreen/CouponPage/CouponPageSubApp.dart';
import '../Home/views/HomeScreen/homeScreenForSubscriberApp.dart';
import '../Profile/profilescreen.dart';

class BottomNavigationBarForSubscriberCustomer extends StatelessWidget {
  String customerId;
  String registerType;
  String customerName;
  BottomNavigationBarForSubscriberCustomer({super.key,required this.customerId,required this.registerType,required this.customerName});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Consumer<SubscriberProvider>(
      builder: (context, customerValue, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: IndexedStack(
            index: customerValue.subscriberCurrentIndex,
            children: [
              HomeScreenForSubscriberApp(customerId: customerId, registerType: registerType, customerName: customerName,),
              CouponPageGuestApp(),
              addToCartSubApp(),
              ProfilescreenSubscriber(customerId: customerId,),
            ],
          ),

          // Bottom navigation bar
          bottomNavigationBar: Container(
            height: height / 10.45,
            child: BottomNavigationBar(
              backgroundColor: Colors.white,
              currentIndex: customerValue.subscriberCurrentIndex,
              onTap: (index) =>
                  customerValue.updateSubscriberAppBottomBarIndex(index),
              type: BottomNavigationBarType.fixed,
              selectedItemColor: Color(0xff2C3F9D).withOpacity(1),
              unselectedItemColor: black0000,
              selectedLabelStyle: GoogleFonts.workSans(
                color: blue2C3F,
                fontSize: width / 34.25,
                fontWeight: wt600,
              ),
              unselectedLabelStyle: GoogleFonts.workSans(
                color: blue2C3F,
                fontSize: width / 34.25,
                fontWeight: wt600,
              ),
              items: [
                //Home.........
                BottomNavigationBarItem(
                  icon: Container(
                    width: width / 7.67,
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: customerValue.subscriberCurrentIndex == 0
                          ? Colors.blue.withOpacity(0.1)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: ColorFiltered(
                      colorFilter: ColorFilter.mode(
                        customerValue.subscriberCurrentIndex == 0
                            ? blue2C3F
                            : Colors.black,
                        BlendMode.srcIn,
                      ),
                      child: Image.asset(
                        'assets/HomeIconn.png',
                        height: 21,
                        width: 21,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  label: 'Home',
                ),

                //SubScr.........
                // BottomNavigationBarItem(
                //   icon: Container(
                //     width: width / 7.67,
                //     padding: EdgeInsets.all(8),
                //     decoration: BoxDecoration(
                //       color: customerValue.subscriberCurrentIndex == 1
                //           ? Colors.blue.withOpacity(0.1)
                //           : Colors.transparent,
                //       borderRadius: BorderRadius.circular(22),
                //     ),
                //     child: ColorFiltered(
                //       colorFilter: ColorFilter.mode(
                //         customerValue.subscriberCurrentIndex == 1
                //             ? blue2C3F
                //             : Colors.black,
                //         BlendMode.srcIn,
                //       ),
                //       child: Image.asset(
                //         'assets/icons/Subscri For Bottom.png',
                //         height: 24,
                //         width: 24,
                //         color: Colors.black,
                //       ),
                //     ),
                //   ),
                //   label: 'Subscription',
                // ),

                //Coupon.........
                BottomNavigationBarItem(
                  icon: Container(
                    width: width / 7.67,
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: customerValue.subscriberCurrentIndex == 1
                          ? Colors.blue.withOpacity(0.1)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: ColorFiltered(
                      colorFilter: ColorFilter.mode(
                        customerValue.subscriberCurrentIndex == 1
                            ? blue2C3F
                            : Colors.black,
                        BlendMode.srcIn,
                      ),
                      child: Image.asset(
                        'assets/icons/Coupon For Bottom.png',
                        height: 21,
                        width: 21,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  label: 'Coupon',
                ),

                // cart.........
                BottomNavigationBarItem(
                  icon: Container(
                    width: width / 7.67,
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: customerValue.subscriberCurrentIndex == 2
                          ? Colors.blue.withOpacity(0.1)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: ColorFiltered(
                      colorFilter: ColorFilter.mode(
                        customerValue.subscriberCurrentIndex == 2
                            ? blue2C3F
                            : Colors.black,
                        BlendMode.srcIn,
                      ),
                      child: Image.asset(
                        'assets/images/cart For Bottom.png',
                        height: 26,
                        width: 26,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  label: 'Cart',
                ),

                // Profile.....
                BottomNavigationBarItem(
                  icon:Container(
                      width: width / 7.67,
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: customerValue.subscriberCurrentIndex == 3
                            ? Colors.blue.withOpacity(0.1)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: ColorFiltered(
                        colorFilter: ColorFilter.mode(
                          customerValue.subscriberCurrentIndex == 3
                              ? blue2C3F
                              : Colors.black,
                          BlendMode.srcIn,
                        ),
                        child: Image.asset(
                          'assets/images/Profile For Bottom.png',
                          height: 24,
                          width: 24,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  label: 'Profile',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
