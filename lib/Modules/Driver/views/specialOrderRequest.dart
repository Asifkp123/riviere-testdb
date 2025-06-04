import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';

import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../Store Manager/views/Inventory/widgets/inventorywidgets.dart';
import '../../Store Operator/modals/class.dart';
import '../Provider/Driver_provider.dart';
import 'navBarScreen_Driver/navBarScreen_Driver.dart';

class specialOrderRequest extends StatelessWidget {
  const specialOrderRequest({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Special Order Request',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
          child: CustomAlertDialog(
            onSubmit: () {},

          ),
        ),
      ),
    );
  }
}

class markExess extends StatelessWidget {
  const markExess({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Mark Shortage or Excess',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        Provider.of<DriverProvider>(context, listen: false).setExcessShortageTab("Shortage");
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 11),
                        decoration: BoxDecoration(
                          color: Provider.of<DriverProvider>(context).selectedExcessShortageTab == "Shortage"
                              ?Color(0xff008ED0)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            "Shortage",
                            style: TextStyle(
                              color: Provider.of<DriverProvider>(context).selectedExcessShortageTab == "Shortage"
                                  ? Colors.white
                                  : Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: InkWell(
                      onTap: () {

                        Provider.of<DriverProvider>(context, listen: false).setExcessShortageTab("Excess");
                        Provider.of<DriverProvider>(context, listen: false).clearShortageAndExcessValue();

                        },
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 11),
                        decoration: BoxDecoration(
                          color: Provider.of<DriverProvider>(context).selectedExcessShortageTab == "Excess"
                              ? Color(0xff008ED0)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            "Excess",
                            style: TextStyle(
                              color: Provider.of<DriverProvider>(context).selectedExcessShortageTab == "Excess"
                                  ? Colors.white
                                  : Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
              child: CustomAlertDialogForExcess(
                onSubmit: () {},

              ),
            ),
          ],
        ),
      ),
    );
  }
}


class MarckDamage extends StatelessWidget {
  const MarckDamage({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text_Widget(
                text: 'Mark Damage',
                fontSize: font16,
                fontweight: wt500,
                color: black1111,
              ),

            ],
          ),
        ),
        // Divider(height: 1, color: Colors.grey.shade300),
        // Content
        Expanded(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
              child: damageDialog(
                onSubmit: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class CustomAlertDialog extends StatelessWidget {
  final VoidCallback onSubmit;

  CustomAlertDialog({required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<DriverProvider>(
      builder: (context1,value,child) {
        List<LoadedClass> petBottlesLoadingList = value.productList
            .where((item) => item.productCategory == "Pet Bottles")
            .toList();

        List<LoadedClass> accessoriesLoadingList = value.productList
            .where((item) => item.productCategory == "Accessories")
            .toList();
        return SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Fivegallon Bottle ....

              BottleInputWidget(
                controller: value.loadingFiveGallonBottleController,
                backgroundColor: whiteFFFF,
                bottleImagePath: 'assets/bottleFilled_Img.png',
                quantityBoxColor: greyF4F5,
                bottleText: value.fiveGallonList.isNotEmpty
                    ? value.fiveGallonList.first.productName
                    : 'loading.....',
                packageImagePath: 'assets/icons/package-received.png',
                // productId:value.fiveGallonList.first.productId  ,
              ),

              // Pet Bottles...
              sizedBoxHT20,
              Align(
                alignment: Alignment.centerLeft,
                child: Text_Widget(
                  text: "Pet Bottles",
                  fontSize: font14,
                  fontweight: wt400,
                  color: black1111,
                ),
              ),
              sizedBoxHT10,
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: petBottlesLoadingList.length,
                itemBuilder: (context, index) {
                  List<LoadedClass> petBottlesLoadingList = value
                      .loadingList
                      .where((item) =>
                  item.productCategory == "Pet Bottles")
                      .toList();
                  final item = petBottlesLoadingList[index];

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: ProductsWidget(
                      controller: item.controller,
                      proImage:'assets/petBottles/220ml.png',
                      productColor: greenFFBA,
                      backgroundColor: Colors.white,
                      quantityBoxColor: whiteF7F7,
                      bottleText: item.productName,
                      packageImagePath: 'assets/icons/package-received.png',
                      // productId: item.productId,
                    ),
                  );
                },
              ),

              // Accessories
              Align(
                alignment: Alignment.centerLeft,
                child: Text_Widget(
                  text: "Accessories",
                  fontSize: font14,
                  fontweight: wt400,
                  color: black1111,
                ),
              ),
              sizedBoxHT10,
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: accessoriesLoadingList.length,
                itemBuilder: (context, index) {
                  final item = accessoriesLoadingList[index];

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: ProductsWidget(
                      controller: item.controller,
                      proImage:'assets/petBottles/220ml.png',
                      productColor: greenFFBA,
                      backgroundColor: Colors.white,
                      quantityBoxColor: whiteF7F7,
                      bottleText: item.productName,
                      packageImagePath:
                      'assets/icons/package-received.png',
                      // productId: item.productId,
                    ),
                  );
                },
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SecondaryButton_Widget(
                      text: "Cancel",
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              backgroundColor: whiteFFFF,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: 'Cancel Order',
                                    fontSize: font16,
                                    fontweight: wt500,
                                  ),
                                  Text_Widget(
                                    text:
                                        'Are you sure you want to cancel this order?',
                                    fontSize: font12,
                                    fontweight: wt400,
                                  ),
                                  sizedBoxHT10,
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          Navigator.pop(context);
                                        },
                                        child: Container(
                                          height: height / 23,
                                          width: width / 5,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(8),
                                            color: blue3F9D,
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "Cancel",
                                              fontSize: font14,
                                              fontweight: wt600,
                                              color: whiteFFFF,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                  sizedBoxWT10,
                  // Expanded(
                  //   child: PrimaryButton_Widget(
                  //     text: "Submit",
                  //     onPressed: () {
                  //       onSubmit();
                  //       showDialog(
                  //         context: context,
                  //         builder: (BuildContext context) {
                  //           return AlertDialog(
                  //             backgroundColor: whiteFFFF,
                  //             shape: RoundedRectangleBorder(
                  //               borderRadius: BorderRadius.circular(15),
                  //             ),
                  //             content: Column(
                  //               mainAxisSize: MainAxisSize.min,
                  //               crossAxisAlignment: CrossAxisAlignment.start,
                  //               children: [
                  //                 Text_Widget(
                  //                   text: 'Submit Request',
                  //                   fontSize: font16,
                  //                   fontweight: wt500,
                  //                 ),
                  //                 Text_Widget(
                  //                   text:
                  //                       'Are you sure you want to submit this request?',
                  //                   fontSize: font12,
                  //                   fontweight: wt400,
                  //                 ),
                  //                 sizedBoxHT10,
                  //                 Row(
                  //                   mainAxisAlignment: MainAxisAlignment.end,
                  //                   children: [
                  //                     InkWell(
                  //                       onTap: () async{
                  //                         value.addSpecialRequest();
                  //                        callNextReplacement(NavBarScreen_Driver(
                  //                          userRouteNumber: '',
                  //                          userName: '',
                  //                          userId: '',
                  //                          userPhone: '',
                  //                          userDesignation: '',
                  //                          userRegion: '',
                  //                          userRegionId: '',
                  //                        ), context);
                  //                       },
                  //                       child: Container(
                  //                         height: height / 23,
                  //                         width: width / 5,
                  //                         decoration: BoxDecoration(
                  //                           borderRadius: BorderRadius.circular(8),
                  //                           color: blue3F9D,
                  //                         ),
                  //                         child: Center(
                  //                           child: Text_Widget(
                  //                             text: "Submit",
                  //                             fontSize: font14,
                  //                             fontweight: wt600,
                  //                             color: whiteFFFF,
                  //                           ),
                  //                         ),
                  //                       ),
                  //                     ),
                  //                   ],
                  //                 ),
                  //               ],
                  //             ),
                  //           );
                  //         },
                  //       );
                  //     },
                  //     textColor: whiteFFFF,
                  //     backgroundColor: blue3F9D,
                  //     fontSize: 13,
                  //     fontweight: FontWeight.w600,
                  //   ),
                  // )
                  Expanded(
                    child: PrimaryButton_Widget(
                      text: "Submit",
                      onPressed: () {
                        bool hasValue = false;

                        // Check ALL controllers in one go - main controller first
                        if (value.loadingFiveGallonBottleController.text.isNotEmpty &&
                            value.loadingFiveGallonBottleController.text != '0') {
                          hasValue = true;
                        }

                        // Then check all other controllers in loadingList
                        for (var item in value.loadingList) {
                          if (item.controller.text.isNotEmpty &&
                              item.controller.text != '0') {
                            hasValue = true;
                            break;  // Exit the loop once we find any value
                          }
                        }
                        // Check accessories if they are not in loadingList
                        for (var item in accessoriesLoadingList) {
                          if (item.controller.text.isNotEmpty &&
                              item.controller.text != '0') {
                            hasValue = true;
                            break;
                          }
                        }

                        if (hasValue) {
                          // If any value exists, continue with submission
                          onSubmit();
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                backgroundColor: whiteFFFF,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: 'Submit Request',
                                      fontSize: font16,
                                      fontweight: wt500,
                                    ),
                                    Text_Widget(
                                      text: 'Are you sure you want to submit this request?',
                                      fontSize: font12,
                                      fontweight: wt400,
                                    ),
                                    sizedBoxHT10,
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        InkWell(
                                          onTap: () async {
                                            value.addSpecialRequest();
                                            callNextReplacement(
                                                NavBarScreen_Driver(
                                                  userRouteNumber: '',
                                                  userName: '',
                                                  userId: '',
                                                  userPhone: '',
                                                  userDesignation: '',
                                                  userRegion: '',
                                                  userRegionId: '',
                                                ),
                                                context
                                            );
                                          },
                                          child: Container(
                                            height: height / 23,
                                            width: width / 5,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(8),
                                              color: blue3F9D,
                                            ),
                                            child: Center(
                                              child: Text_Widget(
                                                text: "Submit",
                                                fontSize: font14,
                                                fontweight: wt600,
                                                color: whiteFFFF,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        } else {
                          // Show snackbar if all controllers are empty
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Please enter at least one product quantity"),
                              backgroundColor: Colors.red,
                              behavior: SnackBarBehavior.floating,
                              duration: Duration(seconds: 2),
                            ),
                          );
                        }
                      },
                      textColor: whiteFFFF,
                      backgroundColor: blue3F9D,
                      fontSize: 13,
                      fontweight: FontWeight.w600,
                    ),
                  )
                ],
              ),
            ],
          ),
        );
      }
    );
  }
}


class CustomAlertDialogForExcess extends StatelessWidget {
  final VoidCallback onSubmit;

  CustomAlertDialogForExcess({required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<DriverProvider>(
        builder: (context1,value,child) {
          List<LoadedClass> petBottlesLoadingList = value.loadingList
              .where((item) => item.productCategory == "Pet Bottles")
              .toList();

          List<LoadedClass> accessoriesLoadingList = value.loadingList
              .where((item) => item.productCategory == "Accessories")
              .toList();
          // for (var item in petBottlesLoadingList) {
          //   item.controller.clear();
          // }
          // for (var item in accessoriesLoadingList) {
          //   item.controller.clear();
          // }



          return SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Fivegallon Bottle ....

                BottleInputWidget(
                  controller: value.loadingFiveGallonBottleController,
                  backgroundColor: whiteFFFF,
                  bottleImagePath: 'assets/bottleFilled_Img.png',
                  quantityBoxColor: greyF4F5,
                  bottleText: value.fiveGallonList.isNotEmpty
                      ? value.fiveGallonList.first.productName
                      : 'loading.....',
                  packageImagePath: 'assets/icons/package-received.png',
                  // productId:value.fiveGallonList.first.productId  ,
                ),
                sizedBoxHT10,
                BottleInputWidget(
                  controller: value.loadedEmptyFiveGallonBottleController,
                  backgroundColor: whiteFFFF,
                  bottleImagePath: 'assets/emptySmall.png',
                  quantityBoxColor: greyF4F5,
                  bottleText: "Empty Five Gallon Bottle",
                  packageImagePath: 'assets/icons/package-received.png',
                  // productId:value.fiveGallonList.first.productId  ,
                ),

                // Pet Bottles...
                sizedBoxHT20,
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text_Widget(
                    text: "Pet Bottles",
                    fontSize: font14,
                    fontweight: wt400,
                    color: black1111,
                  ),
                ),
                sizedBoxHT10,
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: petBottlesLoadingList.length,
                  itemBuilder: (context, index) {
                    List<LoadedClass> petBottlesLoadingList = value
                        .loadingList
                        .where((item) =>
                    item.productCategory == "Pet Bottles")
                        .toList();
                    final item = petBottlesLoadingList[index];

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: ProductsWidget(
                        controller: item.controller,
                        proImage:'assets/petBottles/220ml.png',
                        productColor: greenFFBA,
                        backgroundColor: Colors.white,
                        quantityBoxColor: whiteF7F7,
                        bottleText: item.productName,
                        packageImagePath: 'assets/icons/package-received.png',
                        // productId: item.productId,
                      ),
                    );
                  },
                ),

                // Accessories
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text_Widget(
                    text: "Accessories",
                    fontSize: font14,
                    fontweight: wt400,
                    color: black1111,
                  ),
                ),
                sizedBoxHT10,
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: accessoriesLoadingList.length,
                  itemBuilder: (context, index) {
                    final item = accessoriesLoadingList[index];

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: ProductsWidget(
                        controller: item.controller,
                        proImage:'assets/petBottles/220ml.png',
                        productColor: greenFFBA,
                        backgroundColor: Colors.white,
                        quantityBoxColor: whiteF7F7,
                        bottleText: item.productName,
                        packageImagePath:
                        'assets/icons/package-received.png',
                        // productId: item.productId,
                      ),
                    );
                  },
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: SecondaryButton_Widget(
                        text: "Cancel",
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                backgroundColor: whiteFFFF,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                content: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: 'Cancel Order',
                                      fontSize: font16,
                                      fontweight: wt500,
                                    ),
                                    Text_Widget(
                                      text:
                                      'Are you sure you want to cancel this order?',
                                      fontSize: font12,
                                      fontweight: wt400,
                                    ),
                                    sizedBoxHT10,
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            Navigator.pop(context);
                                          },
                                          child: Container(
                                            height: height / 23,
                                            width: width / 5,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(8),
                                              color: blue3F9D,
                                            ),
                                            child: Center(
                                              child: Text_Widget(
                                                text: "Cancel",
                                                fontSize: font14,
                                                fontweight: wt600,
                                                color: whiteFFFF,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                    sizedBoxWT10,
                    // Expanded(
                    //   child: PrimaryButton_Widget(
                    //     text: "Submit",
                    //     onPressed: () {
                    //       onSubmit();
                    //       showDialog(
                    //         context: context,
                    //         builder: (BuildContext context) {
                    //           return AlertDialog(
                    //             backgroundColor: whiteFFFF,
                    //             shape: RoundedRectangleBorder(
                    //               borderRadius: BorderRadius.circular(15),
                    //             ),
                    //             content: Column(
                    //               mainAxisSize: MainAxisSize.min,
                    //               crossAxisAlignment: CrossAxisAlignment.start,
                    //               children: [
                    //                 Text_Widget(
                    //                   text: 'Submit Request',
                    //                   fontSize: font16,
                    //                   fontweight: wt500,
                    //                 ),
                    //                 Text_Widget(
                    //                   text:
                    //                   'Are you sure you want to submit this request?',
                    //                   fontSize: font12,
                    //                   fontweight: wt400,
                    //                 ),
                    //                 sizedBoxHT10,
                    //                 Row(
                    //                   mainAxisAlignment: MainAxisAlignment.end,
                    //                   children: [
                    //                     InkWell(
                    //                       onTap: () async{
                    //                         value.addExcessOrShortage();
                    //                         callNextReplacement(NavBarScreen_Driver(
                    //                           userRouteNumber: '',
                    //                           userName: '',
                    //                           userId: '',
                    //                           userPhone: '',
                    //                           userDesignation: '',
                    //                           userRegion: '',
                    //                           userRegionId: '',
                    //                         ), context);
                    //                       },
                    //                       child: Container(
                    //                         height: height / 23,
                    //                         width: width / 5,
                    //                         decoration: BoxDecoration(
                    //                           borderRadius: BorderRadius.circular(8),
                    //                           color: blue3F9D,
                    //                         ),
                    //                         child: Center(
                    //                           child: Text_Widget(
                    //                             text: "Submit",
                    //                             fontSize: font14,
                    //                             fontweight: wt600,
                    //                             color: whiteFFFF,
                    //                           ),
                    //                         ),
                    //                       ),
                    //                     ),
                    //                   ],
                    //                 ),
                    //               ],
                    //             ),
                    //           );
                    //         },
                    //       );
                    //     },
                    //     textColor: whiteFFFF,
                    //     backgroundColor: blue3F9D,
                    //     fontSize: 13,
                    //     fontweight: FontWeight.w600,
                    //   ),
                    // )
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: "Submit",
                        onPressed: () {
                          bool hasValue = false;


                          if (value.loadingFiveGallonBottleController.text.isNotEmpty &&
                              value.loadingFiveGallonBottleController.text != '0') {
                            hasValue = true;
                          }

                          for (var item in value.loadingList) {
                            if (item.controller.text.isNotEmpty &&
                                item.controller.text != '0') {
                              hasValue = true;
                              break;
                            }
                          }

                          if (hasValue) {

                            onSubmit();
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  backgroundColor: whiteFFFF,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: 'Submit Request',
                                        fontSize: font16,
                                        fontweight: wt500,
                                      ),
                                      Text_Widget(
                                        text: 'Are you sure you want to submit this request?',
                                        fontSize: font12,
                                        fontweight: wt400,
                                      ),
                                      sizedBoxHT10,
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.end,
                                        children: [
                                          InkWell(
                                            onTap: () async {
                                              await value.addExcessOrShortage();
                                              for (var item in value.loadingList) {
                                                if (item.productCategory == "Pet Bottles" ||
                                                    item.productCategory == "Accessories") {
                                                  item.controller.clear();
                                                }
                                              }
                                              callNextReplacement(
                                                  NavBarScreen_Driver(
                                                    userRouteNumber: '',
                                                    userName: '',
                                                    userId: '',
                                                    userPhone: '',
                                                    userDesignation: '',
                                                    userRegion: '',
                                                    userRegionId: '',
                                                  ),
                                                  context
                                              );
                                            },
                                            child: Container(
                                              height: height / 23,
                                              width: width / 5,
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(8),
                                                color: blue3F9D,
                                              ),
                                              child: Center(
                                                child: Text_Widget(
                                                  text: "Submit",
                                                  fontSize: font14,
                                                  fontweight: wt600,
                                                  color: whiteFFFF,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Please enter at least one product quantity"),
                                backgroundColor: Colors.red,
                                behavior: SnackBarBehavior.floating,
                                duration: Duration(seconds: 2),
                              ),
                            );
                          }
                        },
                        textColor: whiteFFFF,
                        backgroundColor: blue3F9D,
                        fontSize: 13,
                        fontweight: FontWeight.w600,
                      ),
                    )
                  ],
                ),
              ],
            ),
          );
        }
    );
  }
}


class damageDialog extends StatelessWidget {
  final VoidCallback onSubmit;

  damageDialog({required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<DriverProvider>(
      builder: (context1,value,child) {
        List<LoadedClass> petBottlesLoadingList = value.productList
            .where((item) => item.productCategory == "Pet Bottles")
            .toList();

        List<LoadedClass> accessoriesLoadingList = value.productList
            .where((item) => item.productCategory == "Accessories")
            .toList();
        return SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Fivegallon Bottle ....

              BottleInputWidget(
                controller: value.loadingFiveGallonBottleController,
                backgroundColor: whiteFFFF,
                bottleImagePath: 'assets/bottleFilled_Img.png',
                quantityBoxColor: greyF4F5,
                bottleText: value.fiveGallonList.isNotEmpty
                    ? value.fiveGallonList.first.productName
                    : 'loading.....',
                packageImagePath: 'assets/icons/package-received.png',
                // productId:value.fiveGallonList.first.productId  ,
              ),
              sizedBoxHT10,
              BottleInputWidget(
                controller: value.loadedEmptyFiveGallonBottleController,
                backgroundColor: whiteFFFF,
                bottleImagePath: 'assets/emptySmall.png',
                quantityBoxColor: greyF4F5,
                bottleText: "Empty Five Gallon Bottle",
                packageImagePath: 'assets/icons/package-received.png',
                // productId:value.fiveGallonList.first.productId  ,
              ),

sizedBoxHT15,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SecondaryButton_Widget(
                      text: "Cancel",
                      onPressed: () {
                        value.loadingFiveGallonBottleController.clear();
                        value.loadedEmptyFiveGallonBottleController.clear();

                        for (var item in value.loadingList) {
                          item.controller.clear();
                        }
                        back(context);
                      },
                    ),
                  ),
                  sizedBoxWT10,
                  Expanded(
                    child: PrimaryButton_Widget(
                      text: "Submit",
                      onPressed: () {
                        bool hasValue = false;


                        if (value.loadingFiveGallonBottleController.text.isNotEmpty &&
                            value.loadingFiveGallonBottleController.text != '0') {
                          hasValue = true;
                        }


                        for (var item in value.loadingList) {
                          if (item.controller.text.isNotEmpty &&
                              item.controller.text != '0') {
                            hasValue = true;
                            break;
                          }
                        }

                        if (hasValue) {

                          onSubmit();
                          value.addDamage();

                        } else {

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Please enter at least one product quantity"),
                              backgroundColor: Colors.red,
                              behavior: SnackBarBehavior.floating,
                              duration: Duration(seconds: 2),
                            ),
                          );
                        }
                      },
                      textColor: whiteFFFF,
                      backgroundColor: blue3F9D,
                      fontSize: 13,
                      fontweight: FontWeight.w600,
                    ),
                  )
                ],
              ),
            ],
          ),
        );
      }
    );
  }
}




class SpecialOrderStatusCard extends StatelessWidget {
  const SpecialOrderStatusCard(
      {super.key,
      required this.text,
      required this.iconName,
      required this.count});
  final String text;
  final String iconName;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      height: 65,
      decoration: BoxDecoration(
          color: whiteFFFF, borderRadius: BorderRadius.circular(13)),
      child: Row(
        children: [
          Container(
            height: 37,
            width: 37,
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(9),
              boxShadow: const [
                BoxShadow(
                  color: Color.fromARGB(255, 155, 150, 150),
                  spreadRadius: 0.05,
                  offset: Offset(.05, 0.05),
                ),
              ],
            ),
            child: Center(
              child: Image.asset(iconName),
            ),
          ),
          SizedBox(
            width: 8,
          ),
          Expanded(
            child: Text_Widget(
              text: text,
              color: black0000,
              fontSize: 13,
              fontweight: FontWeight.w400,
            ),
          ),
          //   Spacer(),
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 10,
            ),
            //height: 40,
            decoration: BoxDecoration(
                color: greyF4F5, borderRadius: BorderRadius.circular(6)),
            child: Row(
              children: [
                Image.asset(
                  "assets/icons/package-sent.png",
                  scale: 4,
                  color: black0000,
                ),

                // Text_Widget(
                //   color: black0000,
                //   text: count.toString(),
                //   fontSize: 15,
                //   fontweight: FontWeight.w600,
                // ),
                TextFormField(
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    constraints: BoxConstraints(maxWidth: 40),
                    contentPadding: EdgeInsets.only(left: 3, bottom: 4),
                  ),
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                  textAlign: TextAlign.left,
                  initialValue: count.toString(),
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(3),
                  ],
                ),
                //Text('     ')
              ],
            ),
          ),
        ],
      ),
    );
  }
}



void showSpecialOrderDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Dialog(
          insetPadding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: SpecialOrderRequest(),
        ),
      );
    },
  );
}




class SpecialOrderRequest extends StatefulWidget {
  @override
  _SpecialOrderRequestState createState() => _SpecialOrderRequestState();
}

class _SpecialOrderRequestState extends State<SpecialOrderRequest> {
  final Map<String, int> quantities = {
    "5 Gallon Bottle": 0,
    "350 ML": 0,
    "500 ML": 0,
    "1 L": 10,
    "Dispenser": 2,
    "Cooler": 0,
    "Bottle Rack": 0,
  };

  final List<Map<String, String>> fiveGallonList = [
    {"title": "5 Gallon Bottle", "image": "assets/petBottles/petBottle.png"},
  ];

  final List<Map<String, String>> petBottlesList = [
    {"title": "350 ML", "image": "assets/petBottles/petBottle.png"},
    {"title": "500 ML", "image": "assets/petBottles/petBottle.png"},
    {"title": "1 L", "image": "assets/petBottles/petBottle.png"},
    {"title": "1 L", "image": "assets/petBottles/petBottle.png"},

  ];

  final List<Map<String, String>> accessoriesList = [
    {"title": "Dispenser", "image": "assets/petBottles/petBottle.png"},
    {"title": "Cooler", "image": "assets/petBottles/petBottle.png"},
    {"title": "Bottle Rack", "image": "assets/petBottles/petBottle.png"},
    {"title": "Bottle Rack", "image": "assets/petBottles/petBottle.png"},
    {"title": "Bottle Rack", "image": "assets/petBottles/petBottle.png"},
  ];

  Widget _buildListItem(String title, String imagePath) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      margin: EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 5),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Image.asset(imagePath, width: 40, height: 40),
              SizedBox(width: 10),
              Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
            ],
          ),
          Row(
            children: [
              IconButton(
                icon: Icon(Icons.remove_circle_outline, color: Colors.grey),
                onPressed: () {
                  setState(() {
                    quantities[title] = (quantities[title] ?? 0) - 1;
                    if (quantities[title]! < 0) {
                      quantities[title] = 0; // Negative count avoid ചെയ്യാൻ
                    }
                  });
                },
              ),
              Text(
                "${quantities[title] ?? 0}",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: Icon(Icons.add_circle_outline, color: Colors.blue),
                onPressed: () {
                  setState(() {
                    quantities[title] = (quantities[title] ?? 0) + 1;
                  });
                },
              ),
            ],
          ),

        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DriverProvider>(
      builder: (context2,value,child) {
        return Container(
          decoration: BoxDecoration(
              color: whiteF7F7,
            borderRadius: BorderRadius.circular(12)
          ),
          padding: EdgeInsets.all(16),
          width:double.infinity,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Select Items", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
            
                // 5 Gallon List
                Text("5 Gallon Bottle", style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black)),
                sizedBoxHT10,
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: value.fiveGallonList.length,
                  itemBuilder: (context, index) {
                    return _buildListItem(
                    value.fiveGallonList[index].productName,
                      fiveGallonList[index]["image"]!,
                    );
                  },
                ),
                SizedBox(height: 10),
            
                // Pet Bottles List
                Text("Pet Bottles", style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black)),
                sizedBoxHT10,
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: value.petBottlesList.length,
                  itemBuilder: (context, index) {
                    return _buildListItem(
                      value.petBottlesList[index].productName,
                      petBottlesList[index]["image"]!,
                    );
                  },
                ),
                SizedBox(height: 10),
            
                // Accessories List
                Text("Accessories", style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black)),
                sizedBoxHT10,
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: value.accessoriesList.length,
                  itemBuilder: (context, index) {
                    return _buildListItem(
                      value.accessoriesList[index].productName,
                      accessoriesList[index]["image"]!,
                    );
                  },
                ),
                SizedBox(height: 15),
            
                // Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: SecondaryButton_Widget(
                        text: "Cancel",
                        onPressed: () {
                         back(context);
                        },
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: "Submit",
                        onPressed: () {
                          final provider = Provider.of<DriverProvider>(context, listen: false);


                          quantities.forEach((name, count) {
                            if (count > 0) {
                              // provider.addShortageItem(name, count);
                            }
                          });

                          // provider.submitShortageToFirebase();
                          back(context);
                        },
                        textColor: Colors.white,
                        fontSize: 13,
                        fontweight: FontWeight.w600,
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        );
      }
    );
  }
}


class ProductsWidget extends StatelessWidget {
  final Color backgroundColor;
  final Color quantityBoxColor;
  final Color productColor;
  final String bottleText;
  final String packageImagePath;
  final String quantityHint;
  final TextEditingController? controller;
  final Function(String)? onChanged;
  final double? imageScale;
  final String proImage;

  const ProductsWidget({
    super.key,
    required this.backgroundColor,
    required this.quantityBoxColor,
    required this.productColor,
    required this.bottleText,
    required this.packageImagePath,
    this.quantityHint = 'Quantity',
    this.controller,
    this.onChanged,
    this.imageScale = 4.0,
    required this.proImage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        // border: Border.all(color: blue8ED0),
        color: backgroundColor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 15,vertical: 5),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.withOpacity(0.12)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Image.asset(
                      proImage,
                      scale: 4,
                      errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.error),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    bottleText,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: quantityBoxColor,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  packageImagePath,
                  scale: imageScale,
                  errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.error),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 60,
                      minHeight: 28,
                      maxHeight: 35,
                    ),
                    child: TextField(
                      controller: controller,
                      onChanged: onChanged,
                      textAlign: TextAlign.left,
                      decoration: InputDecoration(
                        hintText: quantityHint,
                        hintStyle: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(vertical: 6),
                      ),
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      style: const TextStyle(fontSize: 14),
                    ),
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



class BottleInputWidget extends StatelessWidget {
  final Color backgroundColor;
  final String bottleImagePath;
  final Color quantityBoxColor;
  final String bottleText;
  final double? bottleImgScale;
  final String packageImagePath;
  final String quantityHint;
  final TextEditingController? controller;
  final Function(String)? onChanged;
  final double? imageScale;
  final String? productId;

  const BottleInputWidget({
    super.key,
    required this.backgroundColor,
    required this.bottleImagePath,
    required this.quantityBoxColor,
    required this.bottleText,
    required this.packageImagePath,
    this.quantityHint = 'Quantity',
    this.controller,
    this.onChanged,
    this.imageScale = 4.0,
    this.bottleImgScale=4.0,
    this.productId,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DbProviderForStoreOperator>(context, listen: false);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: backgroundColor,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.withOpacity(0.12)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Image.asset(
                      bottleImagePath,
                      scale: 4,
                      errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.error),
                    ),
                  ),
                ),

                const SizedBox(width: 5),
                Expanded(
                  child: Text(
                    bottleText,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: Colors.black,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: quantityBoxColor,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  packageImagePath,
                  scale: imageScale,
                  errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.error),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 60,
                      minHeight: 28,
                      maxHeight: 35,
                    ),
                    child: TextField(
                      controller: controller,
                      // onChanged: (value) async {
                      //   // Check if quantity exceeds available stock
                      //   if (value.isNotEmpty) {
                      //     bool isValid = await provider.validateStockQuantity(
                      //       productId??'',
                      //       value,
                      //       bottleText,
                      //       context,
                      //     );
                      //
                      //     if (!isValid) {
                      //       // Get available stock to show in the message
                      //       int availableStock = await provider.getAvailableStockForProduct(productId??"");
                      //
                      //       // Show out of stock message
                      //       provider.showOutOfStockSnackBar(context, bottleText, availableStock);
                      //
                      //     }
                      //   }
                      //
                      //   // Call the original onChanged if provided
                      //   if (onChanged != null) {
                      //     onChanged!(value);
                      //   }
                      // },
                      textAlign: TextAlign.left,
                      decoration: InputDecoration(
                        hintText: quantityHint,
                        hintStyle: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(vertical: 6),
                      ),
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      style: const TextStyle(fontSize: 14),
                    ),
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