import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/addEnquiryCamp_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/addEnquiryResidence_Screen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../../Sales Executive/views/homeScreen/view/AddEnquiryScreen/addEnqCorporate_Screen.dart';
import '../../../../../Sales Executive/views/homeScreen/view/AddEnquiryScreen/addEnquiryShop_Screen.dart';
import '../../../../../Sales Executive/views/homeScreen/view/AddEnquiryScreen/addEnquiryWatchman_Screen.dart';
import '../../../../../Sales Executive/views/homeScreen/view/AddEnquiryScreen/add_enquiry_residence_screen_demo.dart';

class CustomerAddEnquiryScreen extends StatelessWidget {
  final String userId;
  final String userName;
  final String userPhone;
  final String region;
  final String regionId;
  final String fromWhere;
  final String enquiryId;
  final String route;
  final String taskId;

  CustomerAddEnquiryScreen({
    super.key,
    required this.userId,
    required this.userName,
    required this.userPhone,
    required this.region,
    required this.regionId,
    required this.fromWhere,
    required this.enquiryId,
    required this.route,
    required this.taskId,
  });

  final formKey = GlobalKey<FormState>();

  final List<String> customerCategoryList = [
    "Residence Customer",
    "Watchman",
    "Corporate Customer",
    "Shop",
    "Camp Customer",
  ];

  final List<String> demoImage = [
    'assets/icons/person.png',
    'assets/icons/watchman.png',
    'assets/icons/corporate.png',
    'assets/icons/shop.png',
    'assets/icons/person.png',
  ];

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Add Enquiry',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
                                    value.fetchWaterPriceByRegion();
                                    value.clearAddEnquiryControllersForCategory();
                                    value.updateIndex(customerCategoryList[0]);
                                    value.setSelectedCategory(customerCategoryList[0]);
                                  },
                                  child: ButtonContainer(
                                    iconColor: value.selectedCustomerCategory == customerCategoryList[0]
                                        ? whiteFFFF
                                        : grey5454,
                                    textColor: value.selectedCustomerCategory == customerCategoryList[0]
                                        ? whiteFFFF
                                        : grey5454,
                                    iconImage: demoImage[0],
                                    buttonName: customerCategoryList[0],
                                    backgroundColor: value.selectedCustomerCategory == customerCategoryList[0]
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
                                    value.fetchWaterPriceByRegion();
                                    value.clearAddEnquiryControllersForCategory();
                                    value.updateIndex(customerCategoryList[1]);
                                    value.setSelectedCategory(customerCategoryList[1]);
                                  },
                                  child: ButtonContainer(
                                    iconColor: value.selectedCustomerCategory == customerCategoryList[1]
                                        ? whiteFFFF
                                        : grey5454,
                                    textColor: value.selectedCustomerCategory == customerCategoryList[1]
                                        ? whiteFFFF
                                        : grey5454,
                                    iconImage: demoImage[1],
                                    buttonName: customerCategoryList[1],
                                    backgroundColor: value.selectedCustomerCategory == customerCategoryList[1]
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
                                    value.fetchWaterPriceByRegion();
                                    value.clearAddEnquiryControllersForCategory();
                                    value.updateIndex(customerCategoryList[2]);
                                    value.setSelectedCategory(customerCategoryList[2]);
                                  },
                                  child: ButtonContainer(
                                    iconColor: value.selectedCustomerCategory == customerCategoryList[2]
                                        ? whiteFFFF
                                        : grey5454,
                                    textColor: value.selectedCustomerCategory == customerCategoryList[2]
                                        ? whiteFFFF
                                        : grey5454,
                                    iconImage: demoImage[2],
                                    buttonName: customerCategoryList[2],
                                    backgroundColor: value.selectedCustomerCategory == customerCategoryList[2]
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
                                    value.fetchWaterPriceByRegion();
                                    value.clearAddEnquiryControllersForCategory();
                                    value.updateIndex(customerCategoryList[3]);
                                    value.setSelectedCategory(customerCategoryList[3]);
                                  },
                                  child: ButtonContainer(
                                    iconColor: value.selectedCustomerCategory == customerCategoryList[3]
                                        ? whiteFFFF
                                        : grey5454,
                                    textColor: value.selectedCustomerCategory == customerCategoryList[3]
                                        ? whiteFFFF
                                        : grey5454,
                                    iconImage: demoImage[3],
                                    buttonName: customerCategoryList[3],
                                    backgroundColor: value.selectedCustomerCategory == customerCategoryList[3]
                                        ? blue8ED0
                                        : whiteFFFF,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          sizedBoxHT10,
                          Row(
                            children: [
                              Expanded(
                                flex: 3,
                                child: GestureDetector(
                                  onTap: () {
                                    value.fetchWaterPriceByRegion();
                                    value.clearAddEnquiryControllersForCategory();
                                    value.clearAddEnquiryControllersForCategory();
                                    value.updateIndex(customerCategoryList[4]);
                                    value.setSelectedCategory(customerCategoryList[4]);
                                  },
                                  child: ButtonContainer(
                                    iconColor: value.selectedCustomerCategory == customerCategoryList[4]
                                        ? whiteFFFF
                                        : grey5454,
                                    textColor: value.selectedCustomerCategory == customerCategoryList[4]
                                        ? whiteFFFF
                                        : grey5454,
                                    iconImage: demoImage[4],
                                    buttonName: customerCategoryList[4],
                                    backgroundColor: value.selectedCustomerCategory == customerCategoryList[4]
                                        ? blue8ED0
                                        : whiteFFFF,
                                  ),
                                ),
                              ),
                              sizedBoxWT10,
                              const Expanded(
                                flex: 2,
                                child: SizedBox.shrink(),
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
                        ? AddEnquiryResidence_Screen(
                            formKey: formKey,
                            userId: userId,
                            userName: userName,
                            userPhone: userPhone,
                            customerPhone: ',',
                            region: region,
                            regionId: regionId,
                            fromWhere: fromWhere,
                            enquiryId: enquiryId,
                            loginUserType: 'SALESMAN',
                            route: route,
                            from: fromWhere,
                            taskId: taskId,
                            isFromTask: false,
                            customerId: '',
                            logId: '',
                            callType: '',
                            isFromCustReq: false,
                          )
                        : value.currentIndexName == "Watchman"
                            ? AddEnquiryWatchman_Screen(
                                formKey: formKey,
                                userId: userId,
                                userName: userName,
                                userPhone: userPhone,
                                customerPhone: ',',
                                region: region,
                                regionId: regionId,
                                fromWhere: fromWhere,
                                enquiryId: enquiryId,
                                loginUserType: 'SALESMAN',
                                route: route,
                                from: fromWhere,
                                taskId: taskId,
                                isFromTask: false,
                                customerId: '',
                                logId: '',
                                callType: '',
                                isFromCustReq: false,
                              )
                            : value.currentIndexName == "Corporate Customer"
                                ? AddEnquiryCorporate_Screen(
                                    formKey: formKey,
                                    userId: userId,
                                    userName: userName,
                                    userPhone: userPhone,
                                    customerPhone: ',',
                                    region: region,
                                    regionId: regionId,
                                    fromWhere: fromWhere,
                                    enquiryId: enquiryId,
                                    loginUserType: 'SALESMAN',
                                    route: route,
                                    from: fromWhere,
                                    taskId: taskId,
                                    isFromTask: false,
                                    customerId: '',
                                    logId: '',
                                    callType: '',
                                    isFromCustReq: false,
                                  )
                                : value.currentIndexName == "Camp Customer"
                                    ? AddEnquiryCamp_Screen(
                                        formKey: formKey,
                                        userId: userId,
                                        userName: userName,
                                        userPhone: userPhone,
                                        customerPhone: ',',
                                        region: region,
                                        regionId: regionId,
                                        fromWhere: fromWhere,
                                        enquiryId: enquiryId,
                                        loginUserType: 'SALESMAN',
                                        route: route,
                                        from: fromWhere,
                                        taskId: taskId,
                                        isFromTask: false,
                                        customerId: '',
                                        logId: '',
                                        callType: '',
                                        isFromCustReq: false,
                                      )
                                    : AddEnquiryShop_Screen(
                                        formKey: formKey,
                                        userId: userId,
                                        userName: userName,
                                        userPhone: userPhone,
                                        customerPhone: ',',
                                        region: region,
                                        regionId: regionId,
                                        fromWhere: fromWhere,
                                        enquiryId: enquiryId,
                                        loginUserType: 'SALESMAN',
                                        route: route,
                                        from: fromWhere,
                                        taskId: taskId,
                                        isFromTask: false,
                                        customerId: '',
                                        logId: '',
                                        callType: '',
                                        isFromCustReq: false,
                                      );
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
    required this.iconImage,
    required this.buttonName,
    required this.backgroundColor,
    required this.iconColor,
    required this.textColor,
  });

  final String iconImage;
  final String buttonName;
  final Color backgroundColor;
  final Color iconColor;
  final Color textColor;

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
              iconImage,
              scale: 2,
              color: iconColor,
            ),
            sizedBoxWT5,
            Text_Widget(
              color: textColor,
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
