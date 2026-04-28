// location_selection_widget.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../../../Constants/SizedBox.dart';
import '../../../../../../../../Constants/myColors.dart';
import '../../../../../../../../Constants/my_functions.dart';
import '../../../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../Customer Controller/CustomerApp Controller.dart';
import '../../../../BottomNavigation Bar/BottomNavigatioBarForSubscriberCustomer.dart';


class LocationSelectionWidgetSubApp extends StatelessWidget {
  LocationSelectionWidgetSubApp({super.key});

  Future<SharedPreferences> _getPrefs() async {
    return await SharedPreferences.getInstance();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return FutureBuilder<SharedPreferences>(
        future: _getPrefs(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final prefs = snapshot.data!;
        return SafeArea(
          child: Container(
            height: height / 1.3,
            padding:  EdgeInsets.all(16),
            decoration:  BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Container(
                //   decoration: BoxDecoration(
                //     color: Colors.white,
                //     borderRadius: BorderRadius.circular(22),
                //     boxShadow: [
                //       BoxShadow(
                //         color: Colors.black.withOpacity(0.1),
                //         blurRadius: 8,
                //         offset: Offset(4, 4),
                //       ),
                //     ],
                //   ),
                //   child: TextField(
                //     decoration: InputDecoration(
                //       hintText: 'Search your Location here',
                //       hintStyle: GoogleFonts.roboto(
                //           fontWeight: wt400,
                //           color:grey9B9B,
                //           fontSize: font14
                //       ),
                //       suffixIcon: Padding(
                //         padding:  EdgeInsets.only(right: 10),
                //         child: Image.asset('assets/SearchIcon.png',scale: 5,),
                //       ),
                //       enabledBorder: OutlineInputBorder(
                //         borderRadius: BorderRadius.circular(8),
                //         borderSide: BorderSide(color: Colors.transparent),
                //       ),
                //       focusedBorder: OutlineInputBorder(
                //         borderRadius: BorderRadius.circular(8),
                //         borderSide: BorderSide(color: Colors.transparent),
                //       ),
                //       contentPadding: EdgeInsets.symmetric(horizontal: 16),
                //     ),
                //   ),
                // ),
          
                // SizedBox(height: 16),
                // ElevatedButton.icon(
                //   onPressed: () {},
                //   icon: Image.asset(
                //     "assets/icons/Location White.png",scale: 4,
                //     fit: BoxFit.contain,
                //   ),
                //   label: Text(
                //     'Use my current location',
                //     style: GoogleFonts.inter(
                //       color: Colors.white,
                //       fontSize: font14,
                //       fontWeight: wt500,
                //     ),
                //   ),
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor: blue3F9D,
                //     minimumSize:  Size(double.infinity, 48),
                //     shape: RoundedRectangleBorder(
                //       borderRadius: BorderRadius.circular(25),
                //     ),
                //   ),
                // ),
          
                SizedBox(height: 16),
                SizedBox(
                  width: width / 1.11,
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          margin:  EdgeInsets.only(right: 10),
                          height: 1,
                          color: Color(0xffEDEDED).withOpacity(1),
                        ),
                      ),
                      Text_Widget(
                        text: 'Choose Your Emirate',
                        fontSize: font14,
                        fontweight: wt500,
                        color: black5454,
                      ),
                      sizedBoxHT10,
                      Expanded(
                        child: Container(
                          margin:  EdgeInsets.only(left: 10),
                          height: 1,
                          color: Color(0xffEDEDED).withOpacity(1),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 8),
                // _buildLocationItem('Shabiya', 'Mohamed Bin Zayed City, 62968, Shabiya,26, Abu dhabi'),
                // _buildLocationItem('Al Mushrif', 'Mohamed Bin Zayed City, 62968, Shabiya,26, Abu dhabi'),
                // _buildLocationItem('Al Bateen', 'Mohamed Bin Zayed City, 62968, Shabiya,26, Abu dhabi'),
                // _buildLocationItem('Al Danah', 'Mohamed Bin Zayed City, 62968, Shabiya,26, Abu dhabi'),
                Consumer<CustomerProvider>(
                    builder: (context1,custPro,_) {
                      return Expanded(
                        child: ListView.separated(
                          separatorBuilder: (BuildContext context, int index){
                            return sizedBoxHT10;
                          },
                          itemCount: custPro.regionModelList.length,
                          shrinkWrap: true,
                          physics: ScrollPhysics(),
                          itemBuilder: (context, index) {
                            var item = custPro.regionModelList[index];
                            return  InkWell(
                              onTap: () async {
                                prefs.setString('region', item.regionName);
                                prefs.setString('regionId', item.regionId);
                                custPro.setSelectedRegion(item.regionId);
                                custPro.fetchBanners();
                                custPro.fetchCoupons();
                                await custPro.fetchFiveGallon();
                                custPro.fetchPetBottlesAndAccessories();
                                await custPro.fetchAllCartProducts();
                                callNext(BottomNavigationBarForSubscriberCustomer(customerId: '', registerType: '', customerName: '', buildingLocation: '', regionName: item.regionName,), context);
          
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 18,horizontal: 25),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                      color: greyEDED, width: 1
                                  ),
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: Text_Widget(text: item.regionName, fontSize: font14,fontweight: wt500,),
                              ),
                            );
                          },),
                      );
                    }
                )
              ],
            ),
          ),
        );
      }
    );
  }

  Widget _buildLocationItem(String title, String address) {
    return Padding(
      padding:  EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Image.asset("assets/icons/LocationRound.png",scale: 4,),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style:  TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  address,
                  style:  TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
