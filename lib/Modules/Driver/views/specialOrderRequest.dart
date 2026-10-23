import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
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
import 'package:shared_preferences/shared_preferences.dart';

import '../../Store Manager/views/Inventory/widgets/inventorywidgets.dart';
import '../../Store Operator/modals/class.dart';
import '../../Store Operator/views/stockTransferScreen/stockTranscferWithContinue2_ForStoreOperator.dart';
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
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
            child: CustomAlertDialog(
              onSubmit: () {},
        
            ),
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
        title: 'Mark Shortage',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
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
                          padding: const EdgeInsets.symmetric(vertical: 11),
                          decoration: BoxDecoration(
                            color: Provider.of<DriverProvider>(context).selectedExcessShortageTab == "Shortage"
                                ?const Color(0xff008ED0)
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
                    const SizedBox(width: 10),
                    Expanded(
                      child: InkWell(
                        onTap: () {
        
                          Provider.of<DriverProvider>(context, listen: false).setExcessShortageTab("Excess");
                          Provider.of<DriverProvider>(context, listen: false).clearShortageAndExcessValue();
        
                          },
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 11),
                          decoration: BoxDecoration(
                            color: Provider.of<DriverProvider>(context).selectedExcessShortageTab == "Excess"
                                ? const Color(0xff008ED0)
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
                child: shortageOrExcess(
                  onSubmit: () {},
        
                ),
              ),
            ],
          ),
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
            .where((item) => item.productCategory == "Accessories"|| item.productCategory == "Others")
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
                      proImage: item.productImage,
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
                      proImage: item.productImage,
                      productColor: greenFFBA,
                      backgroundColor: Colors.white,
                      quantityBoxColor: whiteF7F7,
                      bottleText: item.productName,
                      packageImagePath:
                      'assets/icons/package-received.png',
                      scale: (index >= accessoriesLoadingList.length - 2) ? 30.0 : 14.0,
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
                                            finish(context);
                                            finish(context);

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
                            const SnackBar(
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
class shortageOrExcess extends StatelessWidget {
  final VoidCallback onSubmit;

  shortageOrExcess({required this.onSubmit});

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
              .where((item) => item.productCategory == "Accessories"|| item.productCategory == "Others")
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
                  controller:
                  value.loadedEmptyFiveGallonBottleController,
                  backgroundColor: whiteFFFF,
                  bottleImagePath: 'assets/bottleEmpty_Img.png',
                  quantityBoxColor: greyF4F5,
                  bottleText: value.emptyFiveGallonList.isNotEmpty
                      ? value.emptyFiveGallonList.first.productName
                      : 'Loading...',
                  packageImagePath:
                  'assets/icons/package-received.png',
                  // productId:value1.fiveGallonList.first.productId  ,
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
                    final item = petBottlesLoadingList[index];

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: ProductsWidget(
                        controller: item.controller,
                        proImage: item.productImage,
                        productColor: greenFFBA,
                        backgroundColor: Colors.white,
                        quantityBoxColor: whiteF7F7,
                        bottleText: item.productName,
                        packageImagePath: 'assets/icons/package-received.png',
                        scale: (index >= accessoriesLoadingList.length - 2) ? 30.0 : 14.0,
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
                        proImage: item.productImage,
                        productColor: greenFFBA,
                        backgroundColor: Colors.white,
                        quantityBoxColor: whiteF7F7,
                        bottleText: item.productName,
                        packageImagePath:
                        'assets/icons/package-received.png',
                        scale: (index >= accessoriesLoadingList.length - 2) ? 30.0 : 14.0,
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
                      Expanded(
                        child: PrimaryButton_Widget(
                          text: "Submit",
                          onPressed: () {
                            bool hasValue = false;


                            if (value.loadingFiveGallonBottleController.text.isNotEmpty &&
                                value.loadingFiveGallonBottleController.text != '0') {
                              hasValue = true;
                            }
                            if (value.loadedEmptyFiveGallonBottleController.text.isNotEmpty &&
                                value.loadedEmptyFiveGallonBottleController.text != '0') {
                              hasValue = true;
                            }
                            for (var item in value.loadingList) {
                              if (item.controller.text.isNotEmpty &&
                                  item.controller.text != '0') {
                                hasValue = true;
                                break;
                              }
                            }
                            for (var item in value.productList) {
                              if (item.controller.text.isNotEmpty &&
                                  item.controller.text != '0') {
                                hasValue = true;
                                break;
                              }
                            }

                            if (hasValue) {
                              showRemarkDialog(context, (String remark) {
                                value.currentRemark = remark;
                              onSubmit();
                              showDialog(
                                context: context,
                                barrierDismissible: false,
                                builder: (BuildContext context) {
                                  return Consumer<DriverProvider>(
                                    builder: (context, value, child) {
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

                                            if (value.isShortageLoading)
                                              Center(
                                                child: Column(
                                                  children: [
                                                    Image.asset(
                                                      'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                                                      scale: 5,
                                                    ),
                                                    const SizedBox(height: 10),
                                                    Text_Widget(
                                                      text: "Submitting...",
                                                      fontSize: font12,
                                                      fontweight: wt400,
                                                    ),
                                                  ],
                                                ),
                                              )
                                            else
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  // Cancel Button
                                                  InkWell(
                                                    onTap: () {
                                                      Navigator.pop(context);
                                                    },
                                                    child: Container(
                                                      height: height / 23,
                                                      width: width / 6,
                                                      decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(8),
                                                        color: Colors.grey[400],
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

                                                  // Submit Button
                                                  InkWell(
                                                    onTap: () async {
                                                      value.isShortageLoading = true;
                                                      value.notifyListeners();

                                                      await value.addExcessOrShortage();

                                                      for (var item in value.loadingList) {
                                                        if (item.productCategory == "Pet Bottles" ||
                                                            item.productCategory == "Others" ||
                                                            item.productCategory == "Accessories") {
                                                          item.controller.clear();
                                                        }
                                                      }

                                                      value.isShortageLoading = false;
                                                      value.notifyListeners();

                                                      Navigator.pop(context);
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
                                },
                              );});

                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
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

void showRemarkDialog(BuildContext context, Function(String remark) onSubmit) {
  TextEditingController remarkController = TextEditingController();

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          "Add Remark",
          style: TextStyle(fontWeight: FontWeight.bold,fontSize: 17),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: remarkController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Remark',
                // hintText: 'Enter your remark',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 1),

              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    "Cancel",
                    style: TextStyle(color: Colors.red),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () {
                    String remark = remarkController.text.trim();
                    if (remark.isNotEmpty) {
                      Navigator.pop(context);
                      onSubmit(remark);
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Please enter a remark"),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2C3F91),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text("Confirm", style: TextStyle(color: Colors.white)),
                ),
              ],
            )
          ],
        ),
      );
    },
  );
}

// class damageDialog extends StatelessWidget {
//   final VoidCallback onSubmit;
//
//   damageDialog({required this.onSubmit});
//
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Consumer<DriverProvider>(
//       builder: (context1,value,child) {
//         List<LoadedClass> petBottlesLoadingList = value.productList
//             .where((item) => item.productCategory == "Pet Bottles")
//             .toList();
//
//         List<LoadedClass> accessoriesLoadingList = value.productList
//             .where((item) => item.productCategory == "Accessories")
//             .toList();
//         return SingleChildScrollView(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//
//               // Fivegallon Bottle ....
//
//               BottleInputWidget(
//                 controller: value.loadingFiveGallonBottleController,
//                 backgroundColor: whiteFFFF,
//                 bottleImagePath: 'assets/bottleFilled_Img.png',
//                 quantityBoxColor: greyF4F5,
//                 bottleText: value.fiveGallonList.isNotEmpty
//                     ? value.fiveGallonList.first.productName
//                     : 'loading.....',
//                 packageImagePath: 'assets/icons/package-received.png',
//                 // productId:value.fiveGallonList.first.productId  ,
//               ),
//               sizedBoxHT10,
//               BottleInputWidget(
//                 controller: value.loadedEmptyFiveGallonBottleController,
//                 backgroundColor: whiteFFFF,
//                 bottleImagePath: 'assets/emptySmall.png',
//                 quantityBoxColor: greyF4F5,
//                 bottleText: "Empty Five Gallon Bottle",
//                 packageImagePath: 'assets/icons/package-received.png',
//                 // productId:value.fiveGallonList.first.productId  ,
//               ),
//
// sizedBoxHT15,
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Expanded(
//                     child: SecondaryButton_Widget(
//                       text: "Cancel",
//                       onPressed: () {
//                         value.loadingFiveGallonBottleController.clear();
//                         value.loadedEmptyFiveGallonBottleController.clear();
//
//                         for (var item in value.loadingList) {
//                           item.controller.clear();
//                         }
//                         back(context);
//                       },
//                     ),
//                   ),
//                   sizedBoxWT10,
//                   Expanded(
//                     child: PrimaryButton_Widget(
//                       text: "Submit",
//                       onPressed: () async {
//                         bool hasValue = false;
//
//                         if (value.loadingFiveGallonBottleController.text.isNotEmpty ||
//                             (value.loadedEmptyFiveGallonBottleController.text.isNotEmpty &&
//                                 value.loadedEmptyFiveGallonBottleController.text != '0')) {
//                           hasValue = true;
//                         }
//
//                         for (var item in value.loadingList) {
//                           if (item.controller.text.isNotEmpty &&
//                               item.controller.text != '0') {
//                             hasValue = true;
//                             break;
//                           }
//                         }
//
//                         if (hasValue) {
//                           onSubmit();
//
//                           if (value.hasTodayDamageData) {
//                             final damageData = await value.fetchTodayDamage();
//                             if (damageData != null) {
//                               await value.updateDamage(damageData.id);
//                             }
//                           } else {
//                             await value.addDamage();
//                           }
//
//                           value.checkTodayDamageData();
//                         } else {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             SnackBar(
//                               content: Text("Please enter at least one product quantity"),
//                               backgroundColor: Colors.red,
//                               behavior: SnackBarBehavior.floating,
//                               duration: Duration(seconds: 2),
//                             ),
//                           );
//                         }
//                       },
//                       textColor: whiteFFFF,
//                       backgroundColor: blue3F9D,
//                       fontSize: 13,
//                       fontweight: FontWeight.w600,
//                     ),
//                   ),
//
//                 ],
//               ),
//             ],
//           ),
//         );
//       }
//     );
//   }
// }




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
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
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
          const SizedBox(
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
            padding: const EdgeInsets.symmetric(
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
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    constraints: BoxConstraints(maxWidth: 40),
                    contentPadding: EdgeInsets.only(left: 3, bottom: 4),
                  ),
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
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
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      margin: const EdgeInsets.only(bottom: 10),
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
              const SizedBox(width: 10),
              Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
            ],
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.remove_circle_outline, color: Colors.grey),
                onPressed: () {
                  setState(() {
                    quantities[title] = (quantities[title] ?? 0) - 1;
                    if (quantities[title]! < 0) {
                      quantities[title] = 0;
                    }
                  });
                },
              ),
              Text(
                "${quantities[title] ?? 0}",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: const Icon(Icons.add_circle_outline, color: Colors.blue),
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
          padding: const EdgeInsets.all(16),
          width:double.infinity,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("Select Items", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
            
                // 5 Gallon List
                const Text("5 Gallon Bottle", style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black)),
                sizedBoxHT10,
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: value.fiveGallonList.length,
                  itemBuilder: (context, index) {
                    return _buildListItem(
                    value.fiveGallonList[index].productName,
                      fiveGallonList[index]["image"]!,
                    );
                  },
                ),
                const SizedBox(height: 10),
            
                // Pet Bottles List
                const Text("Pet Bottles", style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black)),
                sizedBoxHT10,
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: value.petBottlesList.length,
                  itemBuilder: (context, index) {
                    return _buildListItem(
                      value.petBottlesList[index].productName,
                      value.petBottlesList[index].productImage,
                    );
                  },
                ),
                const SizedBox(height: 10),
            
                // Accessories List
                const Text("Accessories", style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black)),
                sizedBoxHT10,
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: value.accessoriesList.length,
                  itemBuilder: (context, index) {
                    return _buildListItem(
                      value.accessoriesList[index].productName,
                        value.accessoriesList[index].productImage
                    );
                  },
                ),
                const SizedBox(height: 15),
            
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
                    const SizedBox(width: 10),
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
  final double scale;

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
    this.scale = 14.0,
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
                  padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 5),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.withOpacity(0.12)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Image.network(
                      proImage,
                      scale: scale,
                      fit: BoxFit.cover,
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
                  padding: const EdgeInsets.symmetric(horizontal: 10),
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




class damageDialog extends StatelessWidget {
  final VoidCallback onSubmit;

  damageDialog({required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Consumer<DriverProvider>(
        builder: (context1, value, child) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Tab Bar
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: TabBar(
                  indicator: BoxDecoration(
                    color: blue3F9D,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.black54,
                  tabs: [
                    const Tab(text: "Filled Gallon"),
                    const Tab(text: "Empty Gallon"),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Tab Content
              SizedBox(
                height: 300,
                child: TabBarView(
                  children: [
                    // Filled Gallon Tab
                    _buildDamageList(
                      value: value,
                      category: "Five Gallon Filled Damage Bottle",
                    ),

                    // Empty Gallon Tab
                    _buildDamageList(
                      value: value,
                      category: "Five Gallon Empty Damage Bottle",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SecondaryButton_Widget(
                      text: "Cancel",
                      onPressed: () {
                        value.loadingFiveGallonBottleController.clear();
                        value.loadedEmptyFiveGallonBottleController.clear();

                        for (var item in value.unloadedList) {
                          item.controller.clear();
                          if (item.additionalController != null) {
                            item.additionalController!.clear();
                          }
                        }
                        back(context);
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: PrimaryButton_Widget(
                      text: "Submit",
                      onPressed: () async {
                        // Calculate totals from damage items
                        int totalFilledCount = 0;
                        int totalEmptyCount = 0;
                        bool hasValue = false;

                        for (var item in value.unloadedList) {
                          int quantity = int.tryParse(item.controller.text) ?? 0;
                          if (quantity > 0) {
                            hasValue = true;
                            if (item.productCategory == "Five Gallon Filled Damage Bottle") {
                              totalFilledCount += quantity;
                            } else if (item.productCategory == "Five Gallon Empty Damage Bottle") {
                              totalEmptyCount += quantity;
                            }
                          }
                        }

                        if (hasValue) {
                          // Set totals to existing controllers
                          value.loadingFiveGallonBottleController.text = totalFilledCount.toString();
                          value.loadedEmptyFiveGallonBottleController.text = totalEmptyCount.toString();

                          onSubmit();

                          // Use existing addDamage() function
                          if (value.hasTodayDamageData) {
                            final damageData = await value.fetchTodayDamage();
                            if (damageData != null) {
                              await value.updateDamage(damageData.id);
                            }
                          } else {
                            print("Adding new damage record");
                            await value.addDamage();
                          }

                          // value.checkTodayDamageData();
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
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
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildDamageList({
    required DriverProvider value,
    required String category,
  }) {
    final damageList = value.unloadedList
        .where((item) => item.productCategory == category)
        .toList();
    for (var item in value.unloadedList) {
      print("DEBUG ITEM => name: '${item.productName}' | category: '${item.productCategory}' | length: ${item.productCategory.length}");
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
      itemCount: damageList.length,
      itemBuilder: (context, index) {
        final item = damageList[index];

        if (item.additionalController == null && item.productName == "Others") {
          item.additionalController = TextEditingController();
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: 2),
          child: damageTextFiled(
            controller: item.controller,
            iconData: Icons.arrow_downward_sharp,
            productColor: redD0CA,
            backgroundColor: Colors.white,
            quantityBoxColor: whiteF7F7,
            bottleText: item.productName,
            packageImagePath: 'assets/icons/package-received.png',
            showAdditionalTextField: item.productName == "Others",
            additionalController: item.additionalController,
            additionalHint: 'Type here',
          ),
        );
      },
    );
  }
}


/// for salesMan replace.....

class damageDialogSalesMan extends StatelessWidget {
  final VoidCallback onSubmit;

  damageDialogSalesMan({required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 1,
      child: Consumer<DriverProvider>(
        builder: (context1, value, child) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Tab Bar
              const Text(
                "Filled Gallon",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 16),

              // Tab Content
              SizedBox(
                height: 300,
                child: TabBarView(
                  children: [
                    // Filled Gallon Tab
                    _buildDamageListMSales(
                      value: value,
                      category: "Five Gallon Filled Damage Bottle",
                    ),

                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: SecondaryButton_Widget(
                      text: "Cancel",
                      onPressed: () {
                        value.loadingFiveGallonBottleController.clear();
                        value.loadedEmptyFiveGallonBottleController.clear();

                        for (var item in value.unloadedList) {
                          item.controller.clear();
                          if (item.additionalController != null) {
                            item.additionalController!.clear();
                          }
                        }
                        back(context);
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: PrimaryButton_Widget(
                      text: "Submit",
                      onPressed: () async {
                        // Calculate totals from damage items
                        int totalFilledCount = 0;
                        int totalEmptyCount = 0;
                        bool hasValue = false;

                        for (var item in value.unloadedList) {
                          int quantity = int.tryParse(item.controller.text) ?? 0;
                          if (quantity > 0) {
                            hasValue = true;
                            if (item.productCategory == "Five Gallon Filled Damage Bottle") {
                              totalFilledCount += quantity;
                            } else if (item.productCategory == "Five Gallon Empty Damage Bottle") {
                              totalEmptyCount += quantity;
                            }
                          }
                        }

                        if (hasValue) {
                          // Set totals to existing controllers
                          value.loadingFiveGallonBottleController.text = totalFilledCount.toString();
                          value.loadedEmptyFiveGallonBottleController.text = totalEmptyCount.toString();

                          onSubmit();

                          // Use existing addDamage() function
                          if (value.hasTodayDamageData) {
                            final damageData = await value.fetchTodayDamage();
                            if (damageData != null) {
                              await value.updateDamage(damageData.id);
                            }
                          } else {
                            await value.addDamage();
                          }

                          // value.checkTodayDamageData();
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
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
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }


  Widget _buildDamageListMSales({
    required DriverProvider value,
    required String category,
  }) {
    final damageList = value.unloadedList
        .where((item) =>
    item.productCategory == category && item.productName != "Others")
        .toList();

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
      itemCount: damageList.length,
      itemBuilder: (context, index) {
        final item = damageList[index];

        if (item.productName == "Others") {
          return const SizedBox.shrink();
        }


        return Padding(
          padding: const EdgeInsets.only(bottom: 2),
          child: damageTextFiled(
            controller: item.controller,
            iconData: Icons.arrow_downward_sharp,
            productColor: redD0CA,
            backgroundColor: Colors.white,
            quantityBoxColor: whiteF7F7,
            bottleText: item.productName,
            packageImagePath: 'assets/icons/package-received.png',
            showAdditionalTextField: item.productName == "Others",
            // additionalController: item.additionalController,
            // additionalHint: 'Type here',
          ),
        );
      },
    );
  }
}

class MarkDamagePage extends StatefulWidget {
  @override
  State<MarkDamagePage> createState() => _MarkDamagePageState();
}
class _MarkDamagePageState extends State<MarkDamagePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 2, vsync: this);

    _tabController.addListener(() {
      if (_tabController.indexIsChanging) {
        final provider = Provider.of<DriverProvider>(context, listen: false);


        for (var item in provider.unloadedList) {
          item.controller.clear();
          if (item.additionalController != null) {
            item.additionalController!.clear();
          }
        }

        setState(() {});
      }
    });
  }
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(              // 👈 DefaultTabController wrapper വേണ്ട, remove ചെയ്യുക
      backgroundColor: whiteFFFF,
      appBar: Appbar_Widget(
        title: 'Mark Damage',
        fontSize: font16,
        fontWeight: wt600,
        onBackPressed: () => Navigator.pop(context),
      ),
      body: SafeArea(
        child: Consumer<DriverProvider>(
          builder: (context, value, child) {
            return Column(
              children: [
                Container(
                  color: whiteFFFF,
                  child: TabBar(
                    controller: _tabController,   // 👈 add this
                    indicatorColor: Colors.black,
                    labelColor: Colors.black,
                    unselectedLabelColor: Colors.blue,
                    tabs: const [
                      Tab(text: "Filled Gallon"),
                      Tab(text: "Empty Gallon"),
                    ],
                  ),
                ),

                sizedBoxHT10,
                Expanded(
                  child: TabBarView(
                    controller: _tabController,   // 👈 add this
                    children: [
                      _KeepAliveWrapper(
                        child: _buildDamageList(
                          value: value,
                          category: "Five Gallon Filled Damage Bottle",
                        ),
                      ),
                      _KeepAliveWrapper(
                        child: _buildDamageList(
                          value: value,
                          category: "Empty Gallon Damage Bottle",
                        ),
                      ),
                    ],
                  ),
                ),
          
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(0, -2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: SecondaryButton_Widget(
                            text: "Cancel",
                            onPressed: () {
                              value.loadingFiveGallonBottleController.clear();
                              value.loadedEmptyFiveGallonBottleController.clear();
          
                              for (var item in value.unloadedList) {
                                item.controller.clear();
                                if (item.additionalController != null) {
                                  item.additionalController!.clear();
                                }
                              }
                              back(context);
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: PrimaryButton_Widget(
                            text: "Submit",
                            onPressed: () async {
                              bool hasValue = false;
          
                              for (var item in value.unloadedList) {
                                int quantity = int.tryParse(item.controller.text) ?? 0;
                                if (quantity > 0) {
                                  hasValue = true;
                                  break;
                                }
                              }
          
                              if (hasValue) {
                                int totalFilledCount = 0;
                                int totalEmptyCount = 0;
          
                                for (var item in value.unloadedList) {
                                  int quantity = int.tryParse(item.controller.text) ?? 0;
                                  if (quantity > 0) {
                                    if (item.productCategory == "Five Gallon Filled Damage Bottle") {
                                      totalFilledCount += quantity;
                                    } else if (item.productCategory == "Empty Gallon Damage Bottle") {
                                      totalEmptyCount += quantity;
                                    }
                                  }
                                }
          
                                SharedPreferences prefs = await SharedPreferences.getInstance();
                                String? driverId = prefs.getString('driverrouteId');
          
                                if (driverId == null || driverId.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Driver ID not found"),
                                      backgroundColor: Colors.red,
                                      behavior: SnackBarBehavior.floating,
                                      duration: Duration(seconds: 2),
                                    ),
                                  );
                                  return;
                                }

                                showDialog(
                                  context: context,
                                  barrierDismissible: false,
                                  builder: (BuildContext context) {
                                    return const Center(child: CircularProgressIndicator());
                                  },
                                );

                                bool isStockValid = await value.validateDamageStockBeforeSubmit(
                                  context, driverId, totalFilledCount, totalEmptyCount,
                                );



                                if (!isStockValid) return;

                                Navigator.pop(context);
                                bool? confirm = await showDialog<bool>(
                                  context: context,
                                  barrierDismissible: false,
                                  builder: (BuildContext context) {
                                    return AlertDialog(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      title: const Text(
                                        "Confirm Submit",
                                        style: TextStyle(fontWeight: FontWeight.w600),
                                      ),
                                      content: SingleChildScrollView(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            const Text("Are you sure you want to submit the damage item?"),
                                            const SizedBox(height: 16),

                                            ...value.unloadedList
                                                .where((item) => (int.tryParse(item.controller.text) ?? 0) > 0)
                                                .map((item) {
                                              int qty = int.tryParse(item.controller.text) ?? 0;
                                              return Padding(
                                                padding: const EdgeInsets.symmetric(vertical: 3),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        item.productName,
                                                        style: const TextStyle(fontSize: 14),
                                                      ),
                                                    ),
                                                    Text(
                                                      "$qty",
                                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }),

                                            const Divider(height: 20),

                                            if (totalFilledCount > 0)
                                              Padding(
                                                padding: const EdgeInsets.symmetric(vertical: 4),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    const Text("Total Filled Gallon:",
                                                        style: TextStyle(fontWeight: FontWeight.w600)),
                                                    Text(
                                                      "$totalFilledCount",
                                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                                    ),
                                                  ],
                                                ),
                                              ),

                                            if (totalEmptyCount > 0)
                                              Padding(
                                                padding: const EdgeInsets.symmetric(vertical: 4),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    const Text("Total Empty Gallon:",
                                                        style: TextStyle(fontWeight: FontWeight.w600)),
                                                    Text(
                                                      "$totalEmptyCount",
                                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                          ],
                                        ),
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () => Navigator.pop(context, false),
                                          child: const Text("Cancel"),
                                        ),
                                        TextButton(
                                          onPressed: () => Navigator.pop(context, true),
                                          child: const Text("Submit"),
                                        ),
                                      ],
                                    );
                                  },
                                );
          
                                if (confirm == true) {
                                  showDialog(
                                    context: context,
                                    barrierDismissible: false,
                                    builder: (BuildContext context) {
                                      return WillPopScope(
                                        onWillPop: () async => false,
                                        child: Dialog(
                                          backgroundColor: Colors.transparent,
                                          child: Center(
                                            child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 5),
                                          ),
                                        ),
                                      );
                                    },
                                  );
          
                                  value.loadingFiveGallonBottleController.text =
                                      totalFilledCount.toString();
                                  value.loadedEmptyFiveGallonBottleController.text =
                                      totalEmptyCount.toString();
          
                                  await value.submitDamageSeparately(
                                    totalFilledCount: totalFilledCount,
                                    totalEmptyCount: totalEmptyCount,
                                  );
          
                                  for (var item in value.unloadedList) {
                                    item.controller.clear();
                                    if (item.additionalController != null) {
                                      item.additionalController!.clear();
                                    }
                                  }
          
                                  Navigator.pop(context);
                                  back(context);
                                }
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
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
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
    );
  }

  Widget _buildDamageList({
    required DriverProvider value,
    required String category,
  }) {
    final damageList =
    value.unloadedList.where((item) => item.productCategory == category).toList();

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: damageList.length,
      itemBuilder: (context, index) {
        final item = damageList[index];

        if (item.additionalController == null &&
            item.productName == "Others") {
          item.additionalController = TextEditingController();
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: damageTextFiled(
            controller: item.controller,
            iconData: Icons.arrow_downward_sharp,
            productColor: redD0CA,
            backgroundColor: Colors.white,
            quantityBoxColor: whiteF7F7,
            bottleText: item.productName,
            packageImagePath: 'assets/icons/package-received.png',
            showAdditionalTextField: item.productName == "Others",
            additionalController: item.additionalController,
            additionalHint: 'Type here',
          ),
        );
      },
    );
  }
}


/// for salesMan replce





class _KeepAliveWrapper extends StatefulWidget {
  final Widget child;

  const _KeepAliveWrapper({required this.child});

  @override
  State<_KeepAliveWrapper> createState() => _KeepAliveWrapperState();
}
class _KeepAliveWrapperState extends State<_KeepAliveWrapper>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}
