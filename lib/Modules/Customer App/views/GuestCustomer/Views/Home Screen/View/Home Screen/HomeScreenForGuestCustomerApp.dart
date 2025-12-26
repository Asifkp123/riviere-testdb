import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Sales%20Men/branch_buildings_with_floorCard.dart';
import 'package:riviere/Modules/Customer%20App/views/GuestCustomer/Views/Home%20Screen/View/FiveGallonBottle/Five%20GallonBottle%20Page.dart';
import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import 'package:provider/provider.dart';

import '../../../../../../Customer Controller/CustomerApp Controller.dart';
import '../../../GuestModule/chatWithUs.dart';
import '../Accessories/Accessories Page.dart';
import '../Coupon/CouponPage.dart';
import '../Widget/NotificationAnimationWidget.dart';
import '../Widget/lastDownListGuestApp.dart';
import '../bestOfferScreen.dart';
import '../smallBottle/smallBottleScreen.dart';
import '../Widget/Carousal Builder.dart';
import '../Widget/CustomerSupport Container Widget.dart';
import '../Widget/LastList Widget.dart';
import '../Widget/LocationSelection Widget.dart';
import '../Widget/Search Bar Widget.dart';

class HomeScreenForGuestCustomerApp extends StatelessWidget {
  List<String> imageForGrid = [
    "assets/Coupons For Grid.png",
    "assets/galonBottle For Grid.png",
    "assets/accessForGrid.png",
    "assets/small bottles For Grid.png",
  ];

  List<String> gridNames = [
    "Coupons",
    "Five Gallon Bottle",
    "Accessories",
    "Small Bottles",
  ];

  List<String> downNmae = [
    "item",
    "item",
    "item",
    "item",
  ];
  List<String> lastImage = [
    "assets/hot_and_cool_dispenser[1].png",
    "assets/hot_and_cool_dispenser[1].png",
    "assets/hot_and_cool_dispenser[1].png",
  ];
  List<String> lastListNmaes = [
    "Hot & Cool Dispenser",
    "Hot & Cool Dispenser",
    "Hot & Cool Dispenser",
  ];
  List<String> comListNmae = [
    "Fueling the Passion",
    "Fueling the Passion",
  ];
  List<String> comListSub = [
    "Fueling the Passion",
    "Fueling the Passion",
  ];
  List<String> comListImage = [
    "assets/icons/watterboyImage.png",
    "assets/icons/watterboyImage.png",
  ];
  List<String> lastListSubTexts = [
    "very kick, every goal, every triumph begins with hydration\n"
        "Stay on top of your game by staying hydrated\n"
        "One sip at a time, conquer the field!",
    "very kick, every goal, every triumph begins with hydration\n"
        "Stay on top of your game by staying hydrated\n"
        "One sip at a time, conquer the field!",
  ];
  final List<Widget> pages = [
    CouponPageGuestApp(),
    FiveGallonBottlePageGuestApp(),
    const AccessoriesPage(),
    const SmallBottleScreen(),
  ];

  HomeScreenForGuestCustomerApp({super.key});
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        title: Row(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Consumer<CustomerProvider>(
              builder: (context,custPro,_) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text_Widget(
                      text: custPro.cityName,
                      fontSize: font16,
                      fontweight: wt600,
                    ),
                    Text_Widget(
                      text: custPro.subLocality,
                      fontSize: font12,
                      fontweight: wt400,
                      color: grey5454,
                    ),
                  ],
                );
              }
            ),
            SizedBox(
              width: width / 45.67,
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 13),
              child: InkWell(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16),
                          topRight: Radius.circular(16),
                        ),
                      ),
                      builder: (context) => LocationSelectionWidget(),
                    );
                  },
                  child: Image.asset(
                    "assets/images/dropdownArow.png",
                    scale: 2,
                  )),
            ),
            const Spacer(),
            InkWell(
                onTap: () {
                  callNext(const chatWithUs(), context);
                },
                child:  Image.asset(
                  "assets/gif/chatGif.gif",
                  width: 70,
                  height: 70,
                ),),
            const NotificationBellWidget(),
          ],
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // Search bar...
              SearchBarWidgetForCustomerApp(context),

              // First Carousal......
              SizedBox(
                height: height / 44.78,
              ),
              Consumer<CustomerProvider>(
                builder: (context,custPro,_) {
                  return
                    custPro.listBannersLoader?const Center(
                      child: SizedBox(
                        width: 35,
                        height: 35,
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    ):
                    custPro.bannersList.isEmpty?const Center(child: Text("No banners available")):const CustomCarousel();
                }
              ),

              // Gride View
              SizedBox(
                height: height / 44.78,
              ),
              Consumer<CustomerProvider>(
                builder: (context1,custPro,_) {
                  return Padding(
                    padding: const EdgeInsets.all(3.0),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const ScrollPhysics(),
                      padding: EdgeInsets.zero,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 8.0,
                          mainAxisSpacing: 18.0,
                          childAspectRatio: 1.35),
                      itemCount: imageForGrid.length,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            callFunctionsForGrid(index,custPro,context);
                            callNext(pages[index], context);
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: grey5A5A, width: 0.10),
                              borderRadius: BorderRadius.circular(33),
                              boxShadow: [
                                BoxShadow(
                                  color:
                                      Colors.blue.withOpacity(0.2), // Blue shadow
                                  offset: const Offset(0, 4),
                                  blurRadius: 10,
                                  spreadRadius: -4,
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Flexible(
                                  child: FittedBox(
                                    child: Image.asset(
                                      imageForGrid[index],
                                      fit: BoxFit.scaleDown,
                                      scale: index == 1 ? 4 : 3.99,
                                    ),
                                  ),
                                ),
                                FittedBox(
                                  child: Text(
                                    gridNames[index],
                                    style: GoogleFonts.balooChettan2(
                                      fontSize: 13,
                                      color: blue3F9D,
                                      fontWeight: wt900,
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                }
              ),
              //Divider
              Center(
                child: SizedBox(
                  width: width / 1.11,
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 10),
                          height: 1,
                          color: const Color(0xffEDEDED).withOpacity(1),
                        ),
                      ),
                      Text_Widget(
                        text: 'Coupons',
                        fontSize: font14,
                        fontweight: wt500,
                        color: black5454,
                      ),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(left: 10),
                          height: 1,
                          color: const Color(0xffEDEDED).withOpacity(1),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Stack(
              //   children: [
              //     Container(padding: EdgeInsets.all(10),
              //      height: 450,
              //       // color: Colors.red,
              //       child: Consumer<CustomerProvider>(
              //         builder: (context,custPro,_) {
              //           return ListView(
              //             scrollDirection: Axis.horizontal,
              //             children: List.generate(downNmae.length, (subIndex) {
              //               var item = custPro.couponsDataList[subIndex];
              //               return InkWell(
              //                 onTap: () {
              //                   callNext(BestOfferScreen(couponData: item,), context);
              //                 },
              //                 highlightColor: Colors.transparent,
              //                 splashColor: Colors.transparent,
              //                 child: Stack(
              //                   alignment: Alignment.center,
              //                   children: [
              //                     // Main Card Container with Shadow
              //                     FittedBox(
              //                       child: Container(margin: EdgeInsets.all(5),
              //                         decoration: BoxDecoration(
              //                           color: Colors.white,
              //                           borderRadius: BorderRadius.circular(28),
              //                           boxShadow: [
              //                             BoxShadow(
              //                               color: Colors.black.withOpacity(0.10),
              //                               spreadRadius: 0,
              //                               blurRadius: 7,
              //                               offset: Offset(0, 5),
              //                             ),
              //                           ],
              //                         ),
              //                         child: Column(
              //                           mainAxisAlignment: MainAxisAlignment.start,
              //                           crossAxisAlignment: CrossAxisAlignment.start,
              //                           children: [
              //                             // Gradient Container
              //                             Container(
              //                               width: width / 1.50,
              //                               height: height / 3.50,
              //                               decoration: BoxDecoration(
              //                                 gradient: LinearGradient(
              //                                   colors: [
              //                                     Color(0xFFE0F7FA),
              //                                     Colors.blue.withOpacity(0.44),
              //                                   ],
              //                                   begin: Alignment.centerLeft,
              //                                   end: Alignment.centerRight,
              //                                 ),
              //                                 borderRadius: BorderRadius.only(
              //                                   topLeft: Radius.circular(28),
              //                                   topRight: Radius.circular(28),
              //                                 ),
              //                               ),
              //                               child: ClipRRect(
              //                                 borderRadius: BorderRadius.only(
              //                                   topLeft: Radius.circular(28),
              //                                   topRight: Radius.circular(28),
              //                                 ),
              //                                 child: Image.asset(
              //                                   "assets/watterbackground.png",
              //                                   fit: BoxFit.fill,
              //                                 ),
              //                               ),
              //                             ),
              //                             // Spacer for the overlapped image
              //                             SizedBox(height: 20),
              //                             Padding(
              //                               padding: EdgeInsets.symmetric(horizontal: 12,vertical: 15),
              //                               child: Column(
              //                                 crossAxisAlignment: CrossAxisAlignment.start,
              //                                 mainAxisAlignment: MainAxisAlignment.start,
              //                                 children: [
              //                                   Text(
              //                                     "Buy 60 Five Gallon Bottle",
              //                                     style: GoogleFonts.poppins(
              //                                       fontSize: 14,
              //                                       fontWeight: FontWeight.w400,
              //                                     ),
              //                                   ),
              //                                   SizedBox(height: height / 130.78),
              //                                   Container(
              //                                    padding: EdgeInsets.symmetric(horizontal:8),
              //                                     decoration: BoxDecoration(
              //                                       borderRadius: BorderRadius.circular(34),
              //                                       color: Colors.red.withOpacity(0.15),
              //                                     ),
              //                                     child: Center(
              //                                       child: Text(
              //                                         "Add-Ons",
              //                                         style: GoogleFonts.poppins(
              //                                           fontSize: 12,
              //                                           color: Color(0xffD64700).withOpacity(1),
              //                                           fontWeight: wt400,
              //                                         ),
              //                                       ),
              //                                     ),
              //                                   ),
              //                                   SizedBox(height: height / 130.78),
              //                                   Text(
              //                                     "10 FIVE GALLON +",
              //                                     style: GoogleFonts.poppins(
              //                                       fontSize: 15,
              //                                       fontWeight: FontWeight.w400,
              //                                     ),
              //                                   ),
              //                                   SizedBox(height: 2),
              //                                   Text(
              //                                     "COOLER FREE",
              //                                     style: GoogleFonts.poppins(
              //                                       fontSize: 15,
              //                                       fontWeight: FontWeight.w400,
              //                                     ),
              //                                   ),
              //                                 ],
              //                               ),
              //                             ),
              //                           ],
              //                         ),
              //                       ),
              //                     ),
              //                     // Overlapping Bottle Group Image
              //                     Positioned(
              //                       top: 45,
              //                       child: Image.asset(
              //                         "assets/bottleGroup.png",
              //                         scale: 6.5,
              //                       ),
              //                     ),
              //                     // Positioned Price Text
              //                     Positioned(
              //                       left: width / 2.56,
              //                       bottom: height / 2.40,
              //                       child: Text(
              //                         "420 AED",
              //                         style: GoogleFonts.balooChettan2(
              //                           color: Colors.white,
              //                           fontSize: font22,
              //                           fontWeight: wt800,
              //                         ),
              //                       ),
              //                     ),
              //                     // Add the GIF Positioned on the left
              //                     Positioned(
              //                       left: width / 44.56,
              //                       bottom: height / 2.80,
              //                       child: Image.asset(
              //                         "assets/gif/offer.gif",
              //                         width: 120,
              //                         height: 120,
              //                       ),
              //                     ),
              //                   ],
              //                 ),
              //               );
              //             }),
              //           );
              //         }
              //       ),
              //     ),
              //   ],
              // ),
              Consumer<CustomerProvider>(
                  builder: (context1,custPro1,_) {
                  return  custPro1.couponListLoader?const Center(child: SizedBox(
                    width: 35,
                      height: 35,
                      child: CircularProgressIndicator())):
                  custPro1.couponsDataList.isEmpty?const Center(child: Padding(
                    padding: EdgeInsets.only(top: 10.0),
                    child: Text("No Coupons Available"),
                  )):Stack(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        height: 450,
                        // color: Colors.red,
                        child: Consumer<CustomerProvider>(
                            builder: (context2,custPro,_) {
                              return
                                ListView(
                                scrollDirection: Axis.horizontal,
                                children: List.generate(custPro.couponsDataList.length, (subIndex) {
                                  var item = custPro.couponsDataList[subIndex];
                                  return
                                    InkWell(
                                    onTap: () {
                                      if(custPro.similarCouponLoader){
                                        return;
                                      }
                                      custPro.fetchSimilarCoupons(item.couponId);
                                      callNext(BestOfferScreen(couponData: item,), context);
                                    },
                                    highlightColor: Colors.transparent,
                                    splashColor: Colors.transparent,
                                    child: Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        // Main Card Container with Shadow
                                        FittedBox(
                                          child: Container(margin: const EdgeInsets.all(5),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(28),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.black.withOpacity(0.10),
                                                  spreadRadius: 0,
                                                  blurRadius: 7,
                                                  offset: const Offset(0, 5),
                                                ),
                                              ],
                                            ),
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                // Gradient Container
                                                Container(
                                                  width: width / 1.50,
                                                  height: height / 3.50,
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        const Color(0xFFE0F7FA),
                                                        Colors.blue.withOpacity(0.44),
                                                      ],
                                                      begin: Alignment.centerLeft,
                                                      end: Alignment.centerRight,
                                                    ),
                                                    borderRadius: const BorderRadius.only(
                                                      topLeft: Radius.circular(28),
                                                      topRight: Radius.circular(28),
                                                    ),
                                                  ),
                                                  child: ClipRRect(
                                                    borderRadius: const BorderRadius.only(
                                                      topLeft: Radius.circular(28),
                                                      topRight: Radius.circular(28),
                                                    ),
                                                    child: Image.asset(
                                                      "assets/watterbackground.png",
                                                      fit: BoxFit.fill,
                                                    ),
                                                  ),
                                                ),
                                                // Spacer for the overlapped image
                                                const SizedBox(height: 20),
                                                Padding(
                                                  padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 15),
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                    children: [
                                                      Text(
                                                        "Buy 60 Five Gallon Bottle",
                                                        style: GoogleFonts.poppins(
                                                          fontSize: 14,
                                                          fontWeight: FontWeight.w400,
                                                        ),
                                                      ),
                                                      SizedBox(height: height / 130.78),
                                                      Container(
                                                        padding: const EdgeInsets.symmetric(horizontal:8),
                                                        decoration: BoxDecoration(
                                                          borderRadius: BorderRadius.circular(34),
                                                          color: Colors.red.withOpacity(0.15),
                                                        ),
                                                        child: Center(
                                                          child: Text(
                                                            "Add-Ons",
                                                            style: GoogleFonts.poppins(
                                                              fontSize: 12,
                                                              color: const Color(0xffD64700).withOpacity(1),
                                                              fontWeight: wt400,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(height: height / 130.78),
                                                      Text(
                                                        "10 FIVE GALLON +",
                                                        style: GoogleFonts.poppins(
                                                          fontSize: 15,
                                                          fontWeight: FontWeight.w400,
                                                        ),
                                                      ),
                                                      const SizedBox(height: 2),
                                                      Text(
                                                        "COOLER FREE",
                                                        style: GoogleFonts.poppins(
                                                          fontSize: 15,
                                                          fontWeight: FontWeight.w400,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        // Overlapping Bottle Group Image
                                        Positioned(
                                          // top: 45,
                                          child: Container(
                                              width: width / 1.50,
                                              child: Image.network(item.couponImage,fit: BoxFit.fitWidth,)),
                                        ),
                                        // Positioned Price Text
                                        Positioned(
                                          right: width/25.5,
                                          bottom: height / 2.26,
                                          child: Text(
                                            "${item.couponPrice.toString()} AED",
                                            style: GoogleFonts.balooChettan2(
                                              color: Colors.white,
                                              fontSize: font22,
                                              fontWeight: wt800,
                                            ),
                                          ),
                                        ),
                                        // Add the GIF Positioned on the left
                                        Positioned(
                                          left: 0,
                                          top: 1,
                                          child: Padding(
                                            padding: const EdgeInsets.only(right: 8.0),
                                            child: Image.asset(
                                              "assets/gif/offer.gif",
                                              width: 120,
                                              height: 120,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }),
                              );
                            }
                        ),
                      ),
                    ],
                  );
                }
              ),

              //CustommerSupport Container
              CustomerSupportContainer(),

              //last List....
              SizedBox(
                height: height / 23.87,
              ),
              Consumer<CustomerProvider>(
                builder: (context1,custPro,_) {
                  return custPro.productPetBottlesAndAccessoriesLoader?const Center(child: SizedBox(
                      width: 35,
                      height: 35,
                      child: CircularProgressIndicator())):
                  custPro.productPetBottlesAndAccessoriesList.isEmpty?const Center(child: Padding(
                    padding: EdgeInsets.only(top: 10.0),
                    child: Text("No Coupons Available"),
                  )):
                  LastList();
                }
              ),

              SizedBox(
                height: height / 23.87,
              ),
              Center(
                child: SizedBox(
                  width: width / 1.11,
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(right: 10),
                          height: 1,
                          color: const Color(0xffEDEDED).withOpacity(1),
                        ),
                      ),
                      Text_Widget(
                        text: 'Why Us?',
                        fontSize: font14,
                        fontweight: wt500,
                        color: black5454,
                      ),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(left: 10),
                          height: 1,
                          color: const Color(0xffEDEDED).withOpacity(1),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const PageDownLastListGuestApp(),

            ],
          ),
        ),
      ),
    );

  }
}

void callFunctionsForGrid(int index, CustomerProvider custPro, BuildContext context) {
  switch (index) {
    case 0:
      custPro.fetchCoupons();
      break;
    case 1:
      custPro.fetchFiveGallon("Al Barsha");
      break;
    case 2:
      custPro.fetchAccessories("Al Barsha");
      break;
    case 3:
      custPro.fetchPetBottles("Al Barsha");
      break;
    default:
      custPro.fetchCoupons();
      break;
  }
}

