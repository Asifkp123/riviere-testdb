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

import '../../../../../../../Constants/fontSize.dart';
import '../../../../../../../Constants/fontWeights.dart';
import '../../../../SubscriberCustomer/BottomNavigation Bar/BottomNavigatioBarForSubscriberCustomer.dart';
import '../../BottomNavigationBar/Bottom NavigationBarGuestCustomer.dart';


class LocationScreenCa extends StatelessWidget {
  LocationScreenCa({super.key});



  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: whiteF9F9,
        title: Text_Widget(text: 'Location', fontSize: font18,fontweight: wt500,),
        centerTitle: true,
        leading: IconButton(onPressed: (){}, icon: Icon(CupertinoIcons.back,size: 20,),),
      ),
      body: SafeArea(
        child: Container(
          color: whiteFFFF,
          height: height,
          width: width,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 29),
                    child: Container(
                      height: 50,
                      width: width,
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: whiteFFFF,
                        boxShadow: [
                          BoxShadow(
                            color: whiteF3F3,
                            blurRadius: 4,
                            spreadRadius: 1,
                            offset: Offset(0,0)
                          )
                        ]
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: "Search you Location here",
                                border: UnderlineInputBorder(borderSide: BorderSide.none),
                                disabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
                                hintStyle: GoogleFonts.poppins(textStyle: TextStyle(
                                  fontSize: font14,
                                  fontWeight: wt400,
                                  color: grey9B9B
                                )),),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 25),
                            child: Container(
                              height: 30,
                              width: 1,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(colors: [whiteFFFF,grey7A7A,whiteFFFF,],
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter
                                ),),),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: Container(
                              padding: EdgeInsets.all(6),
                              decoration: BoxDecoration(
                              shape: BoxShape.circle,
                                  color: whiteFFFF,
                                  boxShadow: [
                                    BoxShadow(
                                        color: whiteF3F3,
                                        blurRadius: 4,
                                        spreadRadius: 1,
                                        offset: Offset(0,0)
                                    )
                                  ]),
                              child:Center(child: SvgPicture.asset('assets/icons/search-01.svg',width: 16,))
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  Container(
                    height: height/1.32,
                    padding: EdgeInsets.symmetric(vertical: 24),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: whiteFFFF,
                        boxShadow: [
                          BoxShadow(
                              color: whiteF3F3,
                              blurRadius: 4,
                              spreadRadius: 1,
                              offset: Offset(0,0)
                          )
                        ]
                    ),
                    child: Column(
                      children: [
                        Consumer<CustomerProvider>(
                          builder: (context,custPro,_) {
                            return ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                                backgroundColor:blue3F9D,
                                elevation: 5,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20), // Rounded corners
                                ),
                              ),
                              onPressed: () async {
                               await custPro.getCurrentLocationDetails();
                               custPro.fetchBanners();
                               custPro.fetchCoupons();
                               custPro.fetchFiveGallon();
                               custPro.fetchPetBottlesAndAccessories();
                                callNext(BottomNavigationBarForSubscriberCustomer(customerId: '', registerType: '', customerName: '', buildingLocation: '',), context);
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SvgPicture.asset('assets/icons/location-05.svg'),
                                  sizedBoxWT12,
                                  Text_Widget(text: "Use my current location", fontSize: font14,fontweight: wt500,color: whiteFFFF,)
        
                                ],
                              ),
                            );
                          }
                        ),
                        sizedBoxHT27,
                        Row(
                          children: [
                            Expanded(child: Divider(color: greyEDED,height: 1,indent: 10,endIndent: 10,)),
                            Expanded(child: Text_Widget(text: 'Recent Searches', fontSize: font14,fontweight: wt500,color: grey5454,)),
                            Expanded(child: Divider(color: greyEDED,height: 1,endIndent: 10,)),
                          ],
                        ),
                        sizedBoxHT15,
                        ListView.builder(
                          itemCount: 4,
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                          return  Container(
                              padding: EdgeInsets.symmetric(vertical: 8,horizontal: 25),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      SvgPicture.asset('assets/icons/share-location-01.svg'),
                                      sizedBoxWT5,
                                      Text_Widget(text: 'Shabiya', fontSize: font14,fontweight: wt500,),
                                    ],
                                  ),
                                  sizedBoxHT5,
                                  Text_Widget(text: 'Mohamed Bin Zayed City, 62968, Shabiya,26, Abu dhabi', fontSize: font11,color: grey9B9B,)
                                ],
                              ),
                            );
                          },)
              
                      ],
                    ),
                  )
              
              
                ],
              ),
            ),
          ),
        ),
      ),


    );
  }
}
