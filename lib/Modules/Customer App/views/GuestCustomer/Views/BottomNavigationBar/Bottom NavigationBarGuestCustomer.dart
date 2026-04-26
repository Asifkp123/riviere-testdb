import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../Customer Controller/CustomerApp Controller.dart';
import '../../../LoginCustomer/Views/Home Screen/HomeScreenForLoginCustomerApp.dart';
import '../../../SubscriberCustomer/Cart/cartpage_subscriber.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';
import '../AddToCart/AddToCartGuestApp.dart';
import '../Home Screen/View/Coupon/CouponPage.dart';
import '../Home Screen/View/FiveGallonBottle/FiveGallonBottle DetailsPageGuestApp.dart';
import '../Home Screen/View/Home Screen/HomeScreenForGuestCustomerApp.dart';
import '../Profile/Views/profileScreen.dart';
import '../Subscription/Views/subscriptionScreen.dart';

class BottomNavigationBarForGuestCustomerApp extends StatelessWidget {
  BottomNavigationBarForGuestCustomerApp({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Consumer<CustomerProvider>(
      builder: (context, customerValue, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: IndexedStack(
            index: customerValue.currentIndex,
            children: [
              HomeScreenForGuestCustomerApp(),
              SubscriptionScreen(),
              CouponPageGuestApp(from: '',),
              customerValue.cartModelList.isEmpty
                  ? const addToCartGuestApp()
                  : CartpageSubscriber(
                      customerId: "", // Will be fetched inside CartpageSubscriber fallback
                      registerType: "FALSE",
                      customerName: "Guest",
                      buildingLocation: "",
                    ),
              ProfileScreen(),
            ],
          ),

          // Bottom navigation bar
          bottomNavigationBar: Container(
            height: 80,
            child: BottomNavigationBar(
              backgroundColor: Colors.white,
              currentIndex: customerValue.currentIndex,
              onTap: (index) {
                customerValue.updatedIndexForCustomerAppBottomBar(index);
                if (index == 3) {
                  customerValue.fetchAllCartProducts();
                }
              },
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
                      color: customerValue.currentIndex == 0
                          ? Colors.blue.withOpacity(0.1)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: ColorFiltered(
                      colorFilter: ColorFilter.mode(
                        customerValue.currentIndex == 0
                            ? blue2C3F
                            : Colors.black,
                        BlendMode.srcIn,
                      ),
                      child: Image.asset(
                        'assets/HomeIconn.png',
                        height: 24,
                        width: 24,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  label: 'Home',
                ),

                //SubScr.........
                BottomNavigationBarItem(
                  icon: Container(
                    width: width / 7.67,
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: customerValue.currentIndex == 1
                          ? Colors.blue.withOpacity(0.1)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: ColorFiltered(
                      colorFilter: ColorFilter.mode(
                        customerValue.currentIndex == 1
                            ? blue2C3F
                            : Colors.black,
                        BlendMode.srcIn,
                      ),
                      child: Image.asset(
                        'assets/icons/Subscri For Bottom.png',
                        height: 24,
                        width: 24,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  label: 'Subscription',
                ),

                //Coupon.........
                BottomNavigationBarItem(
                  icon: Container(
                    width: width / 7.67,
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: customerValue.currentIndex == 2
                          ? Colors.blue.withOpacity(0.1)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: ColorFiltered(
                      colorFilter: ColorFilter.mode(
                        customerValue.currentIndex == 2
                            ? blue2C3F
                            : Colors.black,
                        BlendMode.srcIn,
                      ),
                      child: Image.asset(
                        'assets/icons/Coupon For Bottom.png',
                        height: 23,
                        width: 23,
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
                      color: customerValue.currentIndex == 3
                          ? Colors.blue.withOpacity(0.1)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: ColorFiltered(
                      colorFilter: ColorFilter.mode(
                        customerValue.currentIndex == 3
                            ? blue2C3F
                            : Colors.black,
                        BlendMode.srcIn,
                      ),
                      child: Image.asset(
                        'assets/images/cart For Bottom.png',
                        height: 28,
                        width: 28,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  label: 'Cart',
                ),

                // Profile.....
                BottomNavigationBarItem(
                  icon: Container(
                    width: width / 7.67,
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: customerValue.currentIndex == 4
                          ? Colors.blue.withOpacity(0.1)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: ColorFiltered(
                      colorFilter: ColorFilter.mode(
                        customerValue.currentIndex == 4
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
