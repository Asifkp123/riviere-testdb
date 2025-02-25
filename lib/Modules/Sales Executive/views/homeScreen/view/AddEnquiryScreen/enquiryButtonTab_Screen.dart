import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveHomeScreenProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import 'addEnqCorporate_Screen.dart';
import 'addEnquiryResidence_Screen.dart';
import 'addEnquiryShop_Screen.dart';
import 'addEnquiryWatchman_Screen.dart';

class EnquiryButtonTabScreen extends StatelessWidget {
  String userId,userName,userPhone,region,regionId,fromWhere,enquiryId;
  EnquiryButtonTabScreen({super.key,required this.userId,required this.userName,required this.userPhone,
    required this.region,required this.regionId,required this.fromWhere,required this.enquiryId});

  Future<void> _refreshData(BuildContext context) async {
    MainProvider mainProvider = Provider.of<MainProvider>(context, listen: false);
    mainProvider.setLoading(true); // Set loading state to true

    // Simulate a network call or data refresh
    await Future.delayed(const Duration(seconds: 1));

    mainProvider.setLoading(false); // Reset loading state to false
  }
  final formKey = GlobalKey<FormState>();
  final List<String> buttonName = [
    "Residence Customer",
    "Watchman",
    "Corporate Customer",
    "Shop",
  ];
  final List<String> demoImage = [
    'assets/icons/person.png',
    'assets/icons/watchman.png',
    'assets/icons/corporate.png',
    'assets/icons/shop.png',
  ];

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    SalesExecutiveProvider salesExecutiveProvider=Provider.of<SalesExecutiveProvider>(context,listen: false);
    return PopScope(
       canPop: true,
        onPopInvoked: (bool didPop) async {
          salesExecutiveProvider.clearAddEnquiryControllers();
        },
      child: Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: 'Add Enquiry',
          backgroundColor: whiteFFFF,
          onBackPressed: () {
            Navigator.pop(context);
          },
          height: height / 12.7,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text_Widget(
                  text: 'Select Route',
                  fontSize: font13,
                  color: grey5454,
                ),
                const SizedBox(height: 7),
                Container(
                  height: 32,
                  color: whiteF7F7,
                  child: Consumer<SalesExecutiveProvider>(
                      builder: (context56, value, child) {
                    return value.salesExecutiveRouteList.isNotEmpty?
                      ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: value.salesExecutiveRouteList.length,
                      shrinkWrap: true,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (BuildContext context12, int index) {
                        var item=value.salesExecutiveRouteList[index];
                        bool isSelected = value.selectedRouteIndex == index;
                        return GestureDetector(
                          onTap: () {
                            value.selectRoute(index);
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(horizontal: 6),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 5),
                            decoration: BoxDecoration(
                              boxShadow: const [
                                BoxShadow(
                                  offset: Offset(0, 0),
                                  color: grey0D0D,
                                  blurRadius: 1,
                                  spreadRadius: 1,
                                ),
                              ],
                              borderRadius: BorderRadius.circular(16),
                              color: value.selectedRoute==item
                                  ? blue8ED0
                                  : Colors
                                      .white, // Change color based on selection
                            ),
                            child: Center(
                              child: Text(
                                value.salesExecutiveRouteList[index],
                                style: TextStyle(
                                    color: value.selectedRoute==item ? whiteFFFF : black0000,
                                    fontSize: 14),
                              ),
                            ),
                          ),
                        );
                      },
                    ):const SizedBox.shrink();
                  }),
                ),
                const SizedBox(
                  height: 15,
                ),
                Row(
                  children: [
                    Text_Widget(
                      text: 'Select Customer Category',
                      fontSize: font13,
                      color: grey5454,
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Container(
                  padding: const EdgeInsets.only(),
                  child: Consumer<SalesExecutiveProvider>(
                    builder: (context52, value, child) {
                      return Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                flex: 3,
                                child: GestureDetector(
                                  onTap: () {
                                    value.clearAddEnquiryControllers();
                                    value.updateIndex(buttonName[0]);
                                    value.setSelectedCategory(buttonName[0]);
                                  },
                                  child: ButtonContainer(
                                    IconColor: value.selectedCustomerCategory==buttonName[0]
                                        ? whiteFFFF
                                        : grey5454,
                                    TextColor: value.selectedCustomerCategory==buttonName[0]
                                        ? whiteFFFF
                                        : grey5454,
                                    IconImage: demoImage[0],
                                    buttonName: buttonName[0],
                                    backgroundColor: value.selectedCustomerCategory==buttonName[0]
                                        ? blue8ED0
                                        : whiteFFFF,
                                  ),
                                ),
                              ),
                              sizedBoxWT10,
                              Expanded(
                                flex: 2,
                                child: GestureDetector(
                                  onTap: () {
                                    value.clearAddEnquiryControllers();
                                    value.updateIndex(buttonName[1]);
                                    value.setSelectedCategory(buttonName[1]);
                                  },
                                  child: ButtonContainer(
                                    IconColor: value.selectedCustomerCategory==buttonName[1]
                                        ? whiteFFFF
                                        : grey5454,
                                    TextColor: value.selectedCustomerCategory==buttonName[1]
                                        ? whiteFFFF
                                        : grey5454,
                                    IconImage: demoImage[1],
                                    buttonName: buttonName[1],
                                    backgroundColor:value.selectedCustomerCategory==buttonName[1]
                                        ? blue8ED0
                                        : whiteFFFF,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          sizedBoxHT10,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                flex: 3,
                                child: GestureDetector(
                                  onTap: () {
                                    value.clearAddEnquiryControllers();
                                    value.updateIndex(buttonName[2]);
                                    value.setSelectedCategory(buttonName[2]);
                                  },
                                  child: ButtonContainer(
                                    IconColor: value.selectedCustomerCategory==buttonName[2]
                                        ? whiteFFFF
                                        : grey5454,
                                    TextColor: value.selectedCustomerCategory==buttonName[2]
                                        ? whiteFFFF
                                        : grey5454,
                                    IconImage: demoImage[2],
                                    buttonName: buttonName[2],
                                    backgroundColor: value.selectedCustomerCategory==buttonName[2]
                                        ? blue8ED0
                                        : whiteFFFF,
                                  ),
                                ),
                              ),
                              sizedBoxWT10,
                              Flexible(
                                flex: 2,
                                child: GestureDetector(
                                  onTap: () {
                                    value.clearAddEnquiryControllers();
                                    value.updateIndex(buttonName[3]);
                                    value.setSelectedCategory(buttonName[3]);
                                  },
                                  child: ButtonContainer(
                                    IconColor: value.selectedCustomerCategory==buttonName[3]
                                        ? whiteFFFF
                                        : grey5454,
                                    TextColor: value.selectedCustomerCategory==buttonName[3]
                                        ? whiteFFFF
                                        : grey5454,
                                    IconImage: demoImage[3],
                                    buttonName: buttonName[3],
                                    backgroundColor:value.selectedCustomerCategory==buttonName[3]
                                        ? blue8ED0
                                        : whiteFFFF,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  ),
                ),
                Consumer<SalesExecutiveProvider>(
                  builder: (context89, value, child) {
                    return value.currentIndexName == "Residence Customer"
                        ? AddEnquiryResidence_Screen(formKey: formKey,userId:userId ,userName:userName ,userPhone:userPhone ,region:region ,regionId:regionId,fromWhere:fromWhere,enquiryId:enquiryId,)
                        : value.currentIndexName == "Watchman"
                        ? AddEnquiryWatchman_Screen(formKey: formKey,userId:userId ,userName:userName ,userPhone:userPhone ,region:region ,regionId:regionId,fromWhere:fromWhere,enquiryId:enquiryId)
                        : value.currentIndexName == "Corporate Customer"
                        ?  AddEnquiryCorporate_Screen(formKey: formKey,userId:userId ,userName:userName ,userPhone:userPhone ,region:region ,regionId:regionId,fromWhere:fromWhere,enquiryId:enquiryId)
                        : AddEnquiryShop_Screen(formKey: formKey,userId:userId ,userName:userName ,userPhone:userPhone ,region:region ,regionId:regionId,fromWhere:fromWhere,enquiryId:enquiryId);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ButtonContainer extends StatelessWidget {
  const ButtonContainer({
    super.key,
    required this.IconImage,
    required this.buttonName,
    required this.backgroundColor,
    required this.IconColor,
    required this.TextColor, // Add background color parameter
  });

  final String IconImage;
  final String buttonName;
  final Color backgroundColor; // Background color variable
  final Color IconColor; // Background color variable
  final Color TextColor; // Background color variable

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 34,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              IconImage,
              scale: 2,
              color: IconColor,
            ),
            sizedBoxWT5,
            Text_Widget(
              color: TextColor,
              text: buttonName,
              fontSize: 12,
              fontweight: FontWeight.w400,
            )
          ],
        ),
      ),
    );
  }
}
