import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import '../../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'activeCustomersScreen_BM.dart';
import 'inactiveCustomersScreen_BM.dart';

class CustomersScreenBm extends StatelessWidget {
  const CustomersScreenBm({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(width / 106.66),
            border: Border.all(color: whiteEBEB)),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              children: [
                FilterButtons(),
                provider.currentCustomerTab == 'Active Customers'
                    ? ActiveCustomersScreenBm()
                    : InactiveCustomersScreenBm()
              ],
            ),
          ),
        ),
      ),
    );
  }
}
class CustomersScreenGM extends StatelessWidget {
  const CustomersScreenGM({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(width / 106.66),
            border: Border.all(color: whiteEBEB)),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              children: [
                Consumer<MainProvider>(
                  builder: (context, regionProvider, child) {
                    if (regionProvider.isLoadingRegions) {
                      return Container(
                        height: 50,
                        margin: const EdgeInsets.symmetric(horizontal: 30),
                        alignment: Alignment.center,
                        child: const CircularProgressIndicator(),
                      );
                    }

                    if (regionProvider.regions.isEmpty) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        if (!regionProvider.isLoadingRegions &&
                            regionProvider.regions.isEmpty) {
                          regionProvider.fetchRegionsForGM();
                        }
                      });
                      return const SizedBox(
                        height: 50,
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    return Consumer<CustomerCareWebMainProvider>(
                      builder: (context, custPro, child) {
                        return Container(
                          height: 50,
                          margin: const EdgeInsets.only(bottom: 16),
                          width: double.infinity,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            physics: const AlwaysScrollableScrollPhysics(),
                            child: Wrap(
                              spacing: 10.0,
                              runSpacing: 8.0,
                              alignment: WrapAlignment.start,
                              children: regionProvider.regions.map((region) {
                                final isSelected =
                                    custPro.selectedRegionNameForCustomerGM ==
                                        region["name"];

                                return InkWell(
                                  hoverColor: Colors.transparent,
                                  splashColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  onTap: () async {
                                    String currentStatus = provider
                                                .currentCustomerTab ==
                                            'Active Customers'
                                        ? 'ACTIVE'
                                        : (provider.currentCustomerTab ==
                                                'On Vacation'
                                            ? 'VACATION'
                                            : 'INACTIVE');

                                    custPro.selectRegionForCustomerGM(
                                      region["name"]!,
                                      region["id"]!,
                                      currentStatus,
                                    );
                                  },
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 20, vertical: 10),
                                        decoration: BoxDecoration(
                                          color: isSelected
                                              ? blue3F9D
                                              : whiteFFFF,
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          border: Border.all(
                                            color: isSelected
                                                ? blue3F9D
                                                : grey5454.withOpacity(0.3),
                                            width: 1.5,
                                          ),
                                        ),
                                        child: Text(
                                          region["name"]!,
                                          style: GoogleFonts.poppins(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w500,
                                            color: isSelected
                                                ? whiteFFFF
                                                : grey5454,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(left: 8),
                                        child: Image.asset(
                                          "assets/images/location.png",
                                          color: isSelected
                                              ? blue3F9D
                                              : black1111,
                                          height: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
                FilterButtonsGM(),
                provider.currentCustomerTab == 'Active Customers'
                    ? ActiveCustomersScreenGM()
                    : InactiveCustomersScreenGM()
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class FilterButtons extends StatelessWidget {
  FilterButtons({
    Key? key,
  }) : super(key: key);

  final List<String> categories = [
    'Active Customers',
    'Inactive Customers',
    'On Vacation',
  ];

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    final filterProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(width / 106.66),
              border: Border.all(color: whiteEBEB),
            ),
            child: Consumer<CustomerCareWebMainProvider>(
              builder: (context,value,child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: categories.map((category) {
                      // Determine the status for this tab
                      String statusForCount = category == 'Active Customers' ? 'ACTIVE' : category == 'On Vacation' ? 'VACATION' : 'INACTIVE';

                      return Flexible(
                        fit: FlexFit.tight,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: GestureDetector(
                            onTap: () {
                              final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
                              filterProvider.updateCustomerTab(category);

                              print('$category JRKFNRJKRF');
                              provider.refreshBmViewCustomers(statusForCount);
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: height / 120),
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: whiteEBEB,
                                    spreadRadius: 0.5,
                                    blurRadius: 1,
                                    offset: Offset(1, 1),
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(width / 192),
                                color: filterProvider.currentCustomerTab == category
                                    ? blue3F9D
                                    : whiteF3F3,
                              ),
                              child: Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text_Widget(
                                      text: category,
                                      fontSize: width / 130,
                                      color: filterProvider.currentCustomerTab == category
                                          ? whiteFFFF
                                          : black0000,
                                    ),
                                    Container(
                                      margin: EdgeInsets.only(left: 10),
                                      decoration: BoxDecoration(
                                        color: filterProvider.currentCustomerTab == category
                                            ? whiteop2FF
                                            : whiteF5F5,
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      padding: EdgeInsets.symmetric(vertical: 3, horizontal: 8),
                                      child: Center(
                                        child: Text_Widget(
                                          text: (value.counts[statusForCount] ?? 0).toString(),
                                          fontSize: width / 130,
                                          color: filterProvider.currentCustomerTab == category
                                              ? whiteFFFF
                                              : black0000,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList()
,
                );
              }
            ),
          ),
        ),
        SizedBox(
          width: 30,
        ),
        Flexible(
          child: Row(
            children: [
              Expanded(
                child: Consumer<CustomerCareWebMainProvider>(
                  builder: (context,value,child) {
                    return Container(
                      // width: width / 2.99,
                      height: height / 18,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(15),
                        border:
                            Border.all(color: Color(0xFF9B9B9B).withOpacity(0.20)),
                      ),
                      child: TextField(
                        controller: value.searchCustomerCtrl,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.search, color: grey9B9B, size: 20),
                          hintText:
                              "Search Name, Phone Number , ID, Building Name ",
                          hintStyle: TextStyle(color: grey9B9B, fontSize: 14),
                          filled: true,
                          fillColor: Colors.transparent,
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 0, horizontal: 16),
                          alignLabelWithHint: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    );
                  }
                ),
              ),
              Consumer<CustomerCareWebMainProvider>(
                builder: (context11,provider,child) {
                  return InkWell(
                    onTap: (){
                      if(provider.searchCustomerCtrl.text.isNotEmpty) {
                        provider.setSearchQuery(provider.searchCustomerCtrl.text);
                        provider.fetchInitialCustomersBranchWise();
                      }
                    },
                    child: Container(
                      // margin: EdgeInsets.only(top: 10),
                      width: 35,
                      height: 35,
                      // padding: EdgeInsets.all(5),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: blue3F9D,
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.search,
                        color: Colors.white,
                      ),
                    ),
                  );
                }
              ),
              SizedBox(width: 5,),
              Consumer<CustomerCareWebMainProvider>(
                  builder: (context11,provider,child) {
                    return InkWell(
                      onTap: (){
                        CustomerCareWebMainProvider provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
                        DashboardScreenProviderForAdmin provider2 = Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);

                        provider2.updateCustomerTab('Active Customers');
                        provider.refreshBmViewCustomers('ACTIVE');
                      },
                      child: Container(
                        // margin: EdgeInsets.only(top: 10),
                        width: 35,
                        height: 35,
                        // padding: EdgeInsets.all(5),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: blue3F9D,
                        ),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.refresh,
                          color: Colors.white,
                        ),
                      ),
                    );
                  }
              ),
              SizedBox(width: 5,),

            ],
          ),
        ),
      ],
    );
  }
}
class FilterButtonsGM extends StatelessWidget {
  FilterButtonsGM({
    Key? key,
  }) : super(key: key);

  final List<String> categories = [
    'Active Customers',
    'Inactive Customers',
    'On Vacation',
  ];

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    final filterProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(width / 106.66),
              border: Border.all(color: whiteEBEB),
            ),
            child: Consumer<CustomerCareWebMainProvider>(
              builder: (context,value,child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: categories.map((category) {
                      // Determine the status for this tab
                      String statusForCount = category == 'Active Customers' ? 'ACTIVE' : category == 'On Vacation' ? 'VACATION' : 'INACTIVE';

                      return Flexible(
                        fit: FlexFit.tight,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: GestureDetector(
                            onTap: () {
                              final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
                              filterProvider.updateCustomerTab(category);

                              print('$category JRKFNRJKRFdfdfgm');
                              provider.refreshBmViewCustomersGM(statusForCount);
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: height / 120),
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: whiteEBEB,
                                    spreadRadius: 0.5,
                                    blurRadius: 1,
                                    offset: Offset(1, 1),
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(width / 192),
                                color: filterProvider.currentCustomerTab == category
                                    ? blue3F9D
                                    : whiteF3F3,

                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Flexible(
                                    child: Text_Widget(
                                      text: category,
                                      fontSize: width / 130,
                                      maxLine: 1,
                                      textOverflow: TextOverflow.ellipsis,
                                      color: filterProvider.currentCustomerTab == category
                                          ? whiteFFFF
                                          : black0000,
                                    ),
                                  ),

                                  Container(
                                    margin: EdgeInsets.only(left: 10),
                                    decoration: BoxDecoration(
                                      color: filterProvider.currentCustomerTab == category
                                          ? whiteop2FF
                                          : whiteF5F5,
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    padding: EdgeInsets.symmetric(vertical: 3, horizontal: 8),

                                    child: Text_Widget(
                                      text: (value.counts[statusForCount] ?? 0).toString(),
                                      fontSize: width / 130,
                                      maxLine: 1,
                                      textOverflow: TextOverflow.ellipsis,
                                      color: filterProvider.currentCustomerTab == category
                                          ? whiteFFFF
                                          : black0000,
                                    ),
                                  ),
                                ],
                              ),

                            ),
                          ),
                        ),
                      );
                    }).toList()
,
                );
              }
            ),
          ),
        ),
        SizedBox(
          width: 30,
        ),
        Flexible(
          child: Row(
            children: [
              Expanded(
                child: Consumer<CustomerCareWebMainProvider>(
                  builder: (context,value,child) {
                    return Container(
                      // width: width / 2.99,
                      height: height / 18,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(15),
                        border:
                            Border.all(color: Color(0xFF9B9B9B).withOpacity(0.20)),
                      ),
                      child: TextField(
                        controller: value.searchCustomerCtrl,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.search, color: grey9B9B, size: 20),
                          hintText:
                              "Search Name, Phone Number , ID, Building Name ",
                          hintStyle: TextStyle(color: grey9B9B, fontSize: 14),
                          filled: true,
                          fillColor: Colors.transparent,
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 0, horizontal: 16),
                          alignLabelWithHint: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    );
                  }
                ),
              ),
              Consumer<CustomerCareWebMainProvider>(
                builder: (context11,provider,child) {
                  return InkWell(
                    onTap: (){
                      if(provider.searchCustomerCtrl.text.isNotEmpty) {
                        provider.setSearchQuery(provider.searchCustomerCtrl.text);
                        provider.fetchInitialCustomersBranchWiseGM();
                      }
                    },
                    child: Container(
                      // margin: EdgeInsets.only(top: 10),
                      width: 35,
                      height: 35,
                      // padding: EdgeInsets.all(5),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: blue3F9D,
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.search,
                        color: Colors.white,
                      ),
                    ),
                  );
                }
              ),
              SizedBox(width: 5,),
              Consumer<CustomerCareWebMainProvider>(
                  builder: (context11,provider,child) {
                    return InkWell(
                      onTap: (){
                        CustomerCareWebMainProvider provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
                        DashboardScreenProviderForAdmin provider2 = Provider.of<DashboardScreenProviderForAdmin>(context, listen: false);

                        provider2.updateCustomerTab('Active Customers');
                        provider.refreshBmViewCustomersGM('ACTIVE');
                      },
                      child: Container(
                        // margin: EdgeInsets.only(top: 10),
                        width: 35,
                        height: 35,
                        // padding: EdgeInsets.all(5),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: blue3F9D,
                        ),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.refresh,
                          color: Colors.white,
                        ),
                      ),
                    );
                  }
              ),
              SizedBox(width: 5,),

            ],
          ),
        ),
      ],
    );
  }
}

class CustomButton extends StatelessWidget {
  final String text;
  final FontWeight? fontweight;
  final String text1;
  final double radius;
  final Color backgroundColor;
  final Color textColor;
  final VoidCallback onPressed;
  double? width2;
  double? height;
  double? fontSize;

  CustomButton({
    Key? key,
    required this.text,
    required this.text1,
    required this.radius,
    required this.backgroundColor,
    required this.textColor,
    required this.onPressed,
    this.width2,
    this.height,
    this.fontSize,
    this.fontweight,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 15),
        height: height ?? 30,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: backgroundColor,
        ),
        child: Consumer<MainProvider>(builder: (context1, val, child) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              val.currentCustomerTab == text
                  ? Row(
                      children: [
                        Image(
                          image: AssetImage('assets/web/icons/documentSign.png'),
                          width: width / 180,
                          color: whiteFFFF,
                        ),
                        SizedBox(width: width / 192),
                        Text_Widget(
                          text: text,
                          fontSize: fontSize ?? font13,
                          fontweight: fontweight,
                          color: textColor,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(3),
                          child: CircleAvatar(
                            backgroundColor: white24,
                            radius: radius,
                            child: Text_Widget(
                              text: text1,
                              fontSize: fontSize ?? font13,
                              color: textColor,
                            ),
                          ),
                        ),
                      ],
                    )
                  : Text_Widget(
                      text: text,
                      fontSize: fontSize ?? font13,
                      fontweight: fontweight,
                      color: textColor,
                    ),
            ],
          );
        }),
      ),
    );
  }
}
