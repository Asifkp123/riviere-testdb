import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../../Constants/fontSize.dart';
import '../../../../../../../Constants/fontWeights.dart';
import '../../../../SubscriberCustomer/BottomNavigation Bar/BottomNavigatioBarForSubscriberCustomer.dart';
import '../../BottomNavigationBar/Bottom NavigationBarGuestCustomer.dart';


class LocationScreenCa extends StatelessWidget {
  LocationScreenCa({super.key});

  Future<SharedPreferences> _getPrefs() async {
    return await SharedPreferences.getInstance();
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: whiteF9F9,
        title: Text_Widget(text: 'Emirate', fontSize: font18,fontweight: wt500,),
        centerTitle: true,
        leading: IconButton(onPressed: (){}, icon: Icon(CupertinoIcons.back,size: 20,),),
      ),
      body: SafeArea(
        child: FutureBuilder<SharedPreferences>(
            future: _getPrefs(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }

              final prefs = snapshot.data!;
            return Container(
              color: whiteFFFF,
              height: height,
              width: width,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                    children: [
                      // Consumer<CustomerProvider>(
                      //   builder: (context,custPro,_) {
                      //     return ElevatedButton(
                      //       style: ElevatedButton.styleFrom(
                      //         padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      //         backgroundColor:blue3F9D,
                      //         elevation: 5,
                      //         shape: RoundedRectangleBorder(
                      //           borderRadius: BorderRadius.circular(20), // Rounded corners
                      //         ),
                      //       ),
                      //       onPressed: () async {
                      //        await custPro.getCurrentLocationDetails();
                      //        custPro.fetchBanners();
                      //        custPro.fetchCoupons();
                      //        custPro.fetchFiveGallon();
                      //        custPro.fetchPetBottlesAndAccessories();
                      //         callNext(BottomNavigationBarForSubscriberCustomer(customerId: '', registerType: '', customerName: '', buildingLocation: '',), context);
                      //       },
                      //       child: Row(
                      //         mainAxisSize: MainAxisSize.min,
                      //         children: [
                      //           SvgPicture.asset('assets/icons/location-05.svg'),
                      //           sizedBoxWT12,
                      //           Text_Widget(text: "Use my current location", fontSize: font14,fontweight: wt500,color: whiteFFFF,)
                      //
                      //         ],
                      //       ),
                      //     );
                      //   }
                      // ),
                      // sizedBoxHT27,
                      Row(
                        children: [
                          Expanded(child: Divider(color: greyEDED,height: 1,indent: 10,endIndent: 10,)),
                          Expanded(child: Text_Widget(text: 'Choose Your Emirate', fontSize: font14,fontweight: wt500,color: grey5454,)),
                          Expanded(child: Divider(color: greyEDED,height: 1,endIndent: 10,)),
                        ],
                      ),
                      sizedBoxHT15,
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
        ),
      ),


    );
  }
}
