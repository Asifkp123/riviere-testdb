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
import '../Driver/Provider/Driver_provider.dart';
import '../Driver/Transfer.dart';
import '../Store Operator/modals/class.dart';
import 'controller/salesExecutiveProvider.dart';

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
                          Provider.of<SalesExecutiveProvider>(context, listen: false).setExcessShortageTab("Shortage");
                        },
                        child:  Container(
                          padding: EdgeInsets.symmetric(vertical: 11),
                          decoration: BoxDecoration(
                            color: Provider.of<SalesExecutiveProvider>(context).selectedExcessShortageTab == "Shortage"
                                ?Color(0xff008ED0)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              "Shortage",
                              style: TextStyle(
                                color: Provider.of<SalesExecutiveProvider>(context).selectedExcessShortageTab == "Shortage"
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
        
                          Provider.of<SalesExecutiveProvider>(context, listen: false).setExcessShortageTab("Excess");
                          Provider.of<SalesExecutiveProvider>(context, listen: false).clearShortageAndExcessValue();
        
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 11),
                          decoration: BoxDecoration(
                            color: Provider.of<SalesExecutiveProvider>(context).selectedExcessShortageTab == "Excess"
                                ? Color(0xff008ED0)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Center(
                            child: Text(
                              "Excess",
                              style: TextStyle(
                                color: Provider.of<SalesExecutiveProvider>(context).selectedExcessShortageTab == "Excess"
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

class shortageOrExcess extends StatelessWidget {
  final VoidCallback onSubmit;

  shortageOrExcess({required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesExecutiveProvider>(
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

                            onSubmit();
                            showRemarkDialog(context, (String remark) {
                        value.currentRemark = remark;
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (BuildContext context) {
                                return Consumer<SalesExecutiveProvider>(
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
                                                  SizedBox(height: 10),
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
                                              mainAxisAlignment: MainAxisAlignment.end,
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
                                                sizedBoxWT15,

                                                // Submit Button
                                                InkWell(
                                                  onTap: () async {
                                                    value.isShortageLoading = true;
                                                    value.notifyListeners();

                                                    await value.addExcessOrShortageExe();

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
class damageDialog extends StatelessWidget {
  final VoidCallback onSubmit;

  damageDialog({required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesExecutiveProvider>(
        builder: (context1,value,child) {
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
                  onChanged: (value){
                    if(value.isEmpty){
                      return;
                    }
                    final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
                    provider.checkBottleStock('FILLED', value, context);

                  },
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
                  onChanged: (value){
                    if(value.isEmpty){
                      return;
                    }
                    final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
                    provider.checkBottleStock('EMPTY', value, context);

                  },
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
                    // Expanded(
                    //   child: PrimaryButton_Widget(
                    //     text: "Submit",
                    //     onPressed: () {
                    //       bool hasValue = false;
                    //
                    //       if (value.loadingFiveGallonBottleController.text.isNotEmpty ||
                    //           (value.loadedEmptyFiveGallonBottleController.text.isNotEmpty &&
                    //               value.loadedEmptyFiveGallonBottleController.text != '0')) {
                    //         hasValue = true;
                    //       }
                    //
                    //
                    //       for (var item in value.loadingList) {
                    //         if (item.controller.text.isNotEmpty &&
                    //             item.controller.text != '0') {
                    //           hasValue = true;
                    //           break;
                    //         }
                    //       }
                    //
                    //       if (hasValue) {
                    //
                    //         onSubmit();
                    //         value.addDamageExe();
                    //
                    //       } else {
                    //
                    //         ScaffoldMessenger.of(context).showSnackBar(
                    //           SnackBar(
                    //             content: Text("Please enter at least one product quantity"),
                    //             backgroundColor: Colors.red,
                    //             behavior: SnackBarBehavior.floating,
                    //             duration: Duration(seconds: 2),
                    //           ),
                    //         );
                    //       }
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
                        onPressed: () async {
                          bool hasValue = false;

                          if (value.loadingFiveGallonBottleController.text.isNotEmpty ||
                              (value.loadedEmptyFiveGallonBottleController.text.isNotEmpty &&
                                  value.loadedEmptyFiveGallonBottleController.text != '0')) {
                            hasValue = true;
                          }

                          for (var item in value.loadingList) {
                            if (item.controller.text.isNotEmpty &&
                                item.controller.text != '0') {
                              hasValue = true;
                              break;
                            }
                          }

                          // if (hasValue) {
                          //   onSubmit();
                          //
                          //   if (value.hasTodayDamageData) {
                          //     final damageData = await value.fetchTodayDamage();
                          //     if (damageData != null) {
                          //       await value.updateDamage(damageData.id);
                          //     }
                          //   } else {
                          //     await value.addDamageExe();
                          //   }
                          //
                          //   value.checkTodayDamageData();
                          // }
                          if (hasValue) {
                            onSubmit();
                            print("hasValue true");
                            await value.addDamageExe();
                            // value.checkTodayDamageData();
                          }
                          else {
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
                    ),
                  ],
                ),
              ],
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
                  padding: EdgeInsets.symmetric(horizontal: 15,vertical: 5),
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
                      onChanged: onChanged,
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