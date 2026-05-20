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
        title:Text(
          'Choose Your Region',
          textAlign: TextAlign.center,
          style: GoogleFonts.elMessiri(
            fontSize: font19,
            fontWeight: wt700,
          ),
        ),
        centerTitle: true,
        leading: IconButton(onPressed: (){
          back(context);
        }, icon: Icon(CupertinoIcons.back,size: 20,),),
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
                      sizedBoxHT15,
                      Consumer<CustomerProvider>(
                        builder: (context1, custPro, _) {
                          return Expanded(
                            child: GridView.builder(
                              padding: EdgeInsets.symmetric(horizontal: 6, vertical: 8),
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                childAspectRatio: 1.1, // adjust to taste
                              ),
                              itemCount: custPro.regionModelList.length,
                              itemBuilder: (context, index) {
                                var item = custPro.regionModelList[index];
                                return InkWell(
                                  borderRadius: BorderRadius.circular(15),
                                  onTap: () async {
                                    prefs.setString('region', item.regionName);
                                    prefs.setString('regionId', item.regionId);
                                    custPro.setSelectedRegion(item.regionId);
                                    custPro.fetchBanners();
                                    custPro.fetchCoupons();
                                    await custPro.fetchFiveGallon();
                                    custPro.fetchPetBottlesAndAccessories();
                                    await custPro.fetchAllCartProducts();
                                    callNext(
                                      BottomNavigationBarForSubscriberCustomer(
                                        customerId: '',
                                        registerType: '',
                                        customerName: '',
                                        buildingLocation: '',
                                        regionName: item.regionName,
                                      ),
                                      context,
                                    );
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      border: Border.all(color: Color(0xffB9B9B9), width: 1),
                                      borderRadius: BorderRadius.circular(15),
                                      color: Colors.white,
                                    ),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        // City illustration image
                                        Expanded(
                                          child: Padding(
                                            padding: EdgeInsets.fromLTRB(12, 12, 12, 6),
                                            child: Image.asset(
                                              'assets/CustomerApp/regionImage.png',
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                        ),

                                        // City name: English - Arabic
                                        Padding(
                                          padding: EdgeInsets.only(bottom: 12, left: 8, right: 8),
                                          child: Text(
                                            '${item.regionName} - ${item.regionNameInArabic ?? ''}',
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.elMessiri(
                                              fontSize: font14,
                                              fontWeight: wt600,
                                            ),
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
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
