import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../Customer Controller/CustomerApp Controller.dart';
import '../../../GuestCustomer/Views/Profile/Views/profileScreen.dart';
import '../../../SubscriberCustomer/PreviousComplaints/PreviousComplaintPage.dart';
import '../../ActivityLogsPage.dart';
import '../../SubscriptionPendingPage.dart';
import '../Cart/cartpage.dart';
import '../Home Screen/CouponPage/CouponPageLogInApp.dart';
import '../Home Screen/HomeScreenForLoginCustomerApp.dart';
import '../Profile/profilescreen_customer.dart';
import '../Subscription/subScriptionLC.dart';

class BottomNavigationBarForLoginCustomer extends StatelessWidget {
  String userId;
  String userName;
  BottomNavigationBarForLoginCustomer({super.key,required this.userId,required this.userName});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Consumer<CustomerProvider>(
      builder: (context, customerValue, child) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: IndexedStack(
            index: customerValue.loginCustomerAppCurrentIndex,
            children: [
              HomeScreenForLoginCustomerApp(),
              SubScriptionLC(),
              CouponPageLogInApp(),
              Cartpage(),
              ProfilescreenCustomer(),
            ],
          ),

          // Bottom navigation bar
          bottomNavigationBar: Container(
            height: height / 10.45,
            child: BottomNavigationBar(
              backgroundColor: Colors.white,
              currentIndex: customerValue.loginCustomerAppCurrentIndex,
              onTap: (index) =>
                  customerValue.updateLoginCustomerAppBottomBarIndex(index),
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
                      color: customerValue.loginCustomerAppCurrentIndex == 0
                          ? Colors.blue.withOpacity(0.1)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: ColorFiltered(
                      colorFilter: ColorFilter.mode(
                        customerValue.loginCustomerAppCurrentIndex == 0
                            ? blue2C3F
                            : Colors.black,
                        BlendMode.srcIn,
                      ),
                      child: Image.asset(
                        'assets/HomeIconn.png',
                        height: 22,
                        width: 22,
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
                      color: customerValue.loginCustomerAppCurrentIndex == 1
                          ? Colors.blue.withOpacity(0.1)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: ColorFiltered(
                      colorFilter: ColorFilter.mode(
                        customerValue.loginCustomerAppCurrentIndex == 1
                            ? blue2C3F
                            : Colors.black,
                        BlendMode.srcIn,
                      ),
                      child: Image.asset(
                        'assets/icons/Subscri For Bottom.png',
                        height: 22,
                        width: 22,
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
                      color: customerValue.loginCustomerAppCurrentIndex == 2
                          ? Colors.blue.withOpacity(0.1)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: ColorFiltered(
                      colorFilter: ColorFilter.mode(
                        customerValue.loginCustomerAppCurrentIndex == 2
                            ? blue2C3F
                            : Colors.black,
                        BlendMode.srcIn,
                      ),
                      child: Image.asset(
                        'assets/icons/Coupon For Bottom.png',
                        height: 22,
                        width: 22,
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
                      color: customerValue.loginCustomerAppCurrentIndex == 3
                          ? Colors.blue.withOpacity(0.1)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: ColorFiltered(
                      colorFilter: ColorFilter.mode(
                        customerValue.loginCustomerAppCurrentIndex == 3
                            ? blue2C3F
                            : Colors.black,
                        BlendMode.srcIn,
                      ),
                      child: Image.asset(
                        'assets/images/cart For Bottom.png',
                        height: 26,
                        width: 25,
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
                      color: customerValue.loginCustomerAppCurrentIndex == 4
                          ? Colors.blue.withOpacity(0.1)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: ColorFiltered(
                      colorFilter: ColorFilter.mode(
                        customerValue.loginCustomerAppCurrentIndex == 4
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
