
// ignore_for_file: deprecated_member_use

import 'dart:convert';
import 'dart:typed_data';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/report_section_widgets.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Controllers/store_manager_web_controller.dart';

class CurrentStatusStoremanager extends StatelessWidget {
  const CurrentStatusStoremanager({super.key});

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<DashboardScreenProviderForStoreManager>(context);
    final providerrrrr = Provider.of<StoreManagerWebProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return providerrrrr.isLoadingCurrent?
    Center(
      child: AnimatedTextKit(
        animatedTexts: [
          ScaleAnimatedText(
      "Loading stock inventory....",
            textStyle: const TextStyle(
              fontSize: 24.0,
              color: Colors.black,
            ),
          ),
        ],
        pause: const Duration(milliseconds: 500),
        displayFullTextOnTap: true,
        stopPauseOnTap: true,
      ),
    )
        :
    Consumer<StoreManagerWebProvider>(
      builder:  (context, inventoryProvider, child) {

        int totalBottles = inventoryProvider.fiveGallonData['filled']! +
            inventoryProvider.fiveGallonData['empty']!;
            // +
            // inventoryProvider.fiveGallonData['damaged']!;

        return Scaffold(
            backgroundColor: whiteFFFF,
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: width / 80, vertical: width / 80),
                      height: height,
                      width: width,
                      // decoration: BoxDecoration(
                      //   border: Border.all(color: greyEBEB),
                      // ),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            ConstrainedBox(
                              constraints: BoxConstraints(
                                  maxWidth:
                                      width), // Use width here to provide finite constraints
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Bottlestatus_Web(
                                      showDamagedSection: true,
                                      title: '5 Gallon Bottles - $totalBottles',
                                      filledCount: inventoryProvider.fiveGallonData['filled'].toString(),
                                      emptyCount: inventoryProvider.fiveGallonData['empty'].toString(),
                                      damagedCount: inventoryProvider.fiveGallonData['damageRemaining'].toString(),
                                    ),
                                  ),
                                  sizedBoxWT15,
                                  Expanded(
                                    child: Padding(
                                      padding: EdgeInsets.only(bottom: height / 18),
                                      child: Row(
                                        children: [
                                          Expanded(
                                            child: InkWell(
                                              onTap: () {
                                                provider.showMinimumOrderScreen();
                                              },
                                              child: Container(
                                                height: 48,
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: width / 80),
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(12),
                                                  color: blueF3FF,
                                                ),
                                                child: Row(
                                                  children: [
                                                    const Image(
                                                      image: AssetImage(
                                                          'assets/icons/order2.png'),
                                                      width: 20,
                                                      color: blue3F9D,
                                                    ),
                                                    sizedBoxWT10,
                                                    Text_Widget(
                                                      text: "Minimum Order Quantity",
                                                      color: blue3F9D,
                                                      fontSize: font14,
                                                    ),
                                                    const Spacer(),
                                                    IconButton(
                                                      onPressed: () {
                                                        provider.showMinimumOrderScreen();
                                                      },
                                                      icon: const Icon(
                                                        Icons.navigate_next_outlined,
                                                        color: blue3F9D,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                          sizedBoxWT15,
                                          ExcelDownloadButton(
                                            height: 48,
                                            borderRadius: 12,
                                            padding: const EdgeInsets.symmetric(horizontal: 16),
                                            isLoading: inventoryProvider.isExportingCurrentStockExcel,
                                            onTap: () {
                                              inventoryProvider.exportCurrentStockStatusExcel();
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                  border: Border.all(color: greyEBEB)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(5),
                                    child: Text_Widget(
                                      text: 'Pet Bottles',
                                      color: black1111,
                                      fontweight: FontWeight.w600,
                                      fontSize: font14,
                                    ),
                                  ),
                                  inventoryProvider.petBottlesData.isEmpty
                                      ? const Padding(
                                    padding: EdgeInsets.all(10),
                                    child: Text('No Pet Bottles Available'),
                                  )
                                      :
                                  ListView.builder(
                                    itemCount: inventoryProvider.petBottlesData.length,
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemBuilder: (BuildContext context, int index) {
                                      String productId = inventoryProvider.petBottlesData.keys.elementAt(index);
                                      Map<String, dynamic> petBottleItem = inventoryProvider.petBottlesData[productId]!;

                                      return _buildItemContainer(width, height, petBottleItem,);
                                    },
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                  border: Border.all(color: greyEBEB)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(5),
                                    child: Text_Widget(
                                      text: 'Accessories',
                                      color: black1111,
                                      fontweight: FontWeight.w600,
                                      fontSize: font14,
                                    ),
                                  ),
                                  inventoryProvider.accessoriesData.isEmpty
                                      ? const Padding(
                                    padding: EdgeInsets.all(10),
                                    child: Text('No Accessories Available'),
                                  )
                                      :
                                  ListView.builder(
                                    itemCount: inventoryProvider.accessoriesData.length,
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemBuilder: (BuildContext context, int index) {
                                      String productId = inventoryProvider.accessoriesData.keys.elementAt(index);
                                      Map<String, dynamic> accessoryItem = inventoryProvider.accessoriesData[productId]!;
                                      return _buildItemContainer(width, height, accessoryItem,);
                                    },
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                  border: Border.all(color: greyEBEB)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(5),
                                    child: Text_Widget(
                                      text: 'Others',
                                      color: black1111,
                                      fontweight: FontWeight.w600,
                                      fontSize: font14,
                                    ),
                                  ),
                                  inventoryProvider.othersData.isEmpty
                                      ? const Padding(
                                    padding: EdgeInsets.all(10),
                                    child: Text('No others Available'),
                                  )
                                      :
                                  ListView.builder(
                                    itemCount: inventoryProvider.othersData.length,
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemBuilder: (BuildContext context, int index) {
                                      String productId = inventoryProvider.othersData.keys.elementAt(index);
                                      Map<String, dynamic> petBottleItem = inventoryProvider.othersData[productId]!;

                                      return _buildItemContainer(width, height, petBottleItem,);
                                    },
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                  border: Border.all(color: greyEBEB)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(5),
                                    child: Text_Widget(
                                      text: 'Service Cooler',
                                      color: black1111,
                                      fontweight: FontWeight.w600,
                                      fontSize: font14,
                                    ),
                                  ),
                                  inventoryProvider.serviceData.isEmpty
                                      ? const Padding(
                                    padding: EdgeInsets.all(10),
                                    child: Text('No Service Available'),
                                  )
                                      :
                                  ListView.builder(
                                    itemCount: inventoryProvider.serviceData.length,
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemBuilder: (BuildContext context, int index) {
                                      String productId = inventoryProvider.serviceData.keys.elementAt(index);
                                      Map<String, dynamic> petBottleItem = inventoryProvider.serviceData[productId]!;

                                      return _buildItemContainer(width, height, petBottleItem,);
                                    },
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 15),

                            Container(
                              decoration: BoxDecoration(
                                  border: Border.all(color: greyEBEB)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(5),
                                    child: Text_Widget(
                                      text: 'Spare Parts',
                                      color: black1111,
                                      fontweight: FontWeight.w600,
                                      fontSize: font14,
                                    ),
                                  ),

                                  inventoryProvider.sparePartsData.isEmpty
                                      ? const Padding(
                                    padding: EdgeInsets.all(10),
                                    child: Text('No Spare Parts Available'),
                                  )
                                      : ListView.builder(
                                    itemCount: inventoryProvider.sparePartsData.length,
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemBuilder: (BuildContext context, int index) {

                                      String productId = inventoryProvider
                                          .sparePartsData.keys.elementAt(index);

                                      Map<String, dynamic> spareItem =
                                      inventoryProvider.sparePartsData[productId]!;

                                      return _buildItemContainer(
                                        width,
                                        height,
                                        spareItem,
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                  border: Border.all(color: greyEBEB)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(5),
                                    child: Text_Widget(
                                      text: 'Coupons',
                                      color: black1111,
                                      fontweight: FontWeight.w600,
                                      fontSize: font14,
                                    ),
                                  ),
                                  inventoryProvider.couponsData.isEmpty
                                      ? const Padding(
                                    padding: EdgeInsets.all(10),
                                    child: Text('No Coupons Available'),
                                  )
                                      :
                                  ListView.builder(
                                    itemCount: inventoryProvider.couponsData.length,
                                    shrinkWrap: true,
                                    physics: const NeverScrollableScrollPhysics(),
                                    itemBuilder: (BuildContext context, int index) {
                                      String couponId = inventoryProvider.couponsData.keys.elementAt(index);
                                      Map<String, dynamic> couponItem = inventoryProvider.couponsData[couponId]!;

                                      return _buildCouponContainer(width, height, couponItem);
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ));
      }
    );
  }
}

// ignore: camel_case_types
class Bottlestatus_Web extends StatelessWidget {
  final String title;
  final String filledCount;
  final String emptyCount;
  final String damagedCount;
  final bool? showDamagedSection;
  const Bottlestatus_Web(
      {super.key,
      required this.title,
      required this.filledCount,
      required this.emptyCount,
      required this.damagedCount,
      this.showDamagedSection});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      width: width / 2,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
      //margin: const EdgeInsets.symmetric(horizontal: 16,),
      decoration: BoxDecoration(
          color: blue4E9E,
          borderRadius: BorderRadius.circular(17),
          image: const DecorationImage(
            image: AssetImage('assets/bottleStatusBG_Img.png'),
            fit: BoxFit.cover,
          )),
      child: Column(
        children: [
          Text_Widget(
            text: title,
            color: whiteFFFF,
            fontSize: width / 80,
            fontweight: wt600,
          ),
          sizedBoxHT10,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SizedBox(
                child: Row(
                  children: [
                    SizedBox(
                        height: height / 14.2,
                        child: const Image(
                            image: AssetImage('assets/bottleFilled_Img.png'))),
                    sizedBoxWT10,
                    SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: filledCount,
                            fontSize: width / 90,
                            fontweight: wt600,
                            color: whiteFFFF,
                          ),
                          Text_Widget(
                            text: 'Filled',
                            fontSize: width / 100,
                            color: whiteFFFF,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                child: Row(
                  children: [
                    SizedBox(
                        height: height / 16,
                        child: const Image(
                            image: AssetImage('assets/bottleEmpty_Img.png'))),
                    sizedBoxWT10,
                    SizedBox(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: emptyCount,
                            fontSize: width / 90,
                            fontweight: wt600,
                            color: whiteFFFF,
                          ),
                          Text_Widget(
                            text: 'Empty',
                            fontSize: width / 100,
                            color: whiteFFFF,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              showDamagedSection == true
                  ? SizedBox(
                      child: Row(
                        children: [
                          SizedBox(
                              height: height / 14.2,
                              child: const Image(
                                  image: AssetImage(
                                      'assets/bottleDamage_Img.png'))),
                          sizedBoxWT10,
                          SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: damagedCount,
                                  fontSize: width / 90,
                                  fontweight: wt600,
                                  color: whiteFFFF,
                                ),
                                Text_Widget(
                                  text: 'Damaged',
                                  fontSize: width / 100,
                                  color: whiteFFFF,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                  : const SizedBox()
            ],
          )
        ],
      ),
    );
  }
}

  Widget _buildItemContainer(double width, double height, Map<String, dynamic> item) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      margin: const EdgeInsets.symmetric(vertical: 5),
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Row(
        children: [
          Container(
            height: height / 19,
            width: 50,
            margin: const EdgeInsets.only(right: 10),
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              boxShadow: const [
                BoxShadow(
                  color: grey0D0D,
                  blurRadius: 1,
                  spreadRadius: 1,
                ),
              ],
              color: whiteFFFF,
            ),
            child: _buildProductImage(item['imageUrl']),
          ),
          Text_Widget(
            text: item['productName'],
            fontSize: font14,
          ),
          const Spacer(),
          Text_Widget(
            text: item['quantity'].toString(),
            fontSize: font16,
            fontweight: wt600,
          ),
        ],
      ),
    );
  }
Widget _buildCouponContainer(double width, double height, Map<String, dynamic> couponItem) {
  // log("${couponItem['couponImage']} couponImage");
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    child: Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        // border: Border.all(color: greyEBEB),
      ),
      child: Row(
        children: [
          // Coupon Image
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(8),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: (couponItem['couponImage'] != null &&
                      couponItem['couponImage'].toString().isNotEmpty)
                  ? Image.network(
                      couponItem['couponImage'].toString().startsWith('http') &&
                              !couponItem['couponImage'].toString().contains('cors-anywhere')
                          ? "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/${couponItem['couponImage']}"
                          : "${couponItem['couponImage']}",
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Image.asset(
                        'assets/coupen_Img.png',
                        fit: BoxFit.cover,
                      ),
                    )
                  : Image.asset(
                      'assets/coupen_Img.png',
                      fit: BoxFit.cover,
                    ),
            ),
          ),

          sizedBoxWT10,

          // Coupon Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  couponItem['productName'] ?? 'N/A',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: black1111,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      'Serial: ${couponItem['serialNumber'] ?? 'N/A'}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'Leafs: ${couponItem['leafCount'] ?? 0}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Stock Count
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: greenFFBA.withOpacity(0.2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              '${couponItem['quantity'] ?? 0}',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.green,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
  Widget _buildProductImage(String? imageUrl) {
    if (imageUrl == null || imageUrl.trim().isEmpty) {
      return Image.asset(
        'assets/bottle_Img.png',
        fit: BoxFit.contain,
      );
    }

    String img = imageUrl.trim();

    // 1. Handle Base64 image
    if (img.startsWith('data:image') ||
        (!img.startsWith('http') &&
            !img.startsWith('assets/') &&
            !img.startsWith('blob:') &&
            img.length > 50)) {
      try {
        String base64Str = img;
        if (base64Str.contains(',')) {
          base64Str = base64Str.split(',').last;
        }
        Uint8List bytes =
            base64Decode(base64Str.replaceAll(RegExp(r'\s+'), ''));
        return SizedBox(
          width: 50,
          height: double.infinity,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.memory(
              bytes,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Image.asset('assets/bottle_Img.png',
                    fit: BoxFit.contain);
              },
            ),
          ),
        );
      } catch (e) {
        // Fallback to network
      }
    }

    // 2. Handle Local Asset image
    if (img.startsWith('assets/')) {
      return SizedBox(
        width: 50,
        height: double.infinity,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            img,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return Image.asset('assets/bottle_Img.png',
                  fit: BoxFit.contain);
            },
          ),
        ),
      );
    }

    // 3. Handle Network image on Web
    String targetUrl = img;
    if (targetUrl.startsWith('http') && !targetUrl.contains('cors-anywhere')) {
      targetUrl =
          'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$targetUrl';
    }

    return SizedBox(
      width: 50,
      height: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(
          targetUrl,
          fit: BoxFit.contain,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) {
              return child;
            }
            return Container(
              color: Colors.grey[200],
              child: const Center(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor:
                        AlwaysStoppedAnimation<Color>(Colors.blue),
                  ),
                ),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return Image.asset(
              'assets/bottle_Img.png',
              fit: BoxFit.contain,
            );
          },
        ),
      ),
    );
  }
