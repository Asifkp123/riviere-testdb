import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/myColors.dart';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';

import '../../Branch Controller/dashboardScreenProviderforBM.dart';
import '../../Providers/branch_manager_provider.dart';

class CurrentStatusScreenBm extends StatelessWidget {
  final String? from;

  const CurrentStatusScreenBm({
    super.key,
    this.from,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForStoreManager>(context);
    final value = Provider.of<DashboardScreenProviderForBM>(context);
    final providerrrrr = Provider.of<BranchManagerProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return providerrrrr.isLoadingCurrent?
    Center(
      child: AnimatedTextKit(
        animatedTexts: [
          ScaleAnimatedText(
            "Loading stock inventory....",
            textStyle: TextStyle(
              fontSize: 24.0,
              color: Colors.black,
              decoration: TextDecoration.none,
            ),
          ),
        ],
        pause: const Duration(milliseconds: 500),
        displayFullTextOnTap: true,
        stopPauseOnTap: true,
      ),
    )
        :
    Consumer<BranchManagerProvider>(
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
                      from == "route"?
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                         back(context);
                            },
                            child: const Icon(Icons.arrow_back_ios_new, size: 18, color: black1B1F),
                          ),
                          sizedBoxWT10,
                          Text_Widget(
                            text: 'Current Status',
                            fontSize: 16,
                            fontweight: wt600,
                            color: black1111,
                          ),
                        ],
                      ):SizedBox(),
                      sizedBoxHT25,
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: width / 80, vertical: width / 80),
                        height: height,
                        width: width,
                        decoration: BoxDecoration(
                          border: Border.all(color: greyEBEB),
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              ConstrainedBox(
                                constraints: BoxConstraints(
                                    maxWidth:
                                    width),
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
                                  ],
                                ),
                              ),
                              SizedBox(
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
                              SizedBox(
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
                              SizedBox(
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
                              SizedBox(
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
                              sizedBoxHT10,
                              from == "route"?
                              Container(
                                color: Colors.transparent,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    providerrrrr.shortageItems.isEmpty
                                        ? const SizedBox()
                                        : Row(
                                      children: [
                                        Image.asset("assets/icons/shortege_Icon.png", scale: 2),
                                        const SizedBox(width: 4),
                                        Text_Widget(
                                          text: "Shortage",
                                          fontSize: 14,
                                          color: black0000,
                                          fontweight: FontWeight.w500,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 16),
                                    providerrrrr.shortageItems.isEmpty
                                        ? const SizedBox()
                                        : Text_Widget(
                                      text: "Shortage Items ",
                                      fontSize: 15,
                                      color: Colors.black,
                                      fontweight: FontWeight.w500,
                                    ),
                                    sizedBoxHT10,
                                    providerrrrr.shortageItems.isEmpty
                                        ? const SizedBox()
                                        : Wrap(
                                      spacing: 5,
                                      runSpacing: 5,
                                      children: providerrrrr.shortageItems.map((item) {
                                        return Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(8),
                                            color: const Color.fromARGB(255, 255, 232, 229),
                                          ),
                                          child: Text_Widget(
                                            text: "${item['name']} : ${item['count']}",
                                            fontSize: 14,
                                            color: Colors.black,
                                            fontweight: FontWeight.w500,
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ],
                                ),
                              ):SizedBox(),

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
class CurrentStatusScreenGM extends StatelessWidget {
  final String? from;

  const CurrentStatusScreenGM({
    super.key,
    this.from,
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForStoreManager>(context);
    final value = Provider.of<DashboardScreenProviderForBM>(context);
    final providerrrrr = Provider.of<BranchManagerProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // return providerrrrr.isLoadingCurrent?
    // Center(
    //   child: AnimatedTextKit(
    //     animatedTexts: [
    //       ScaleAnimatedText(
    //         "Loading stock inventory....",
    //         textStyle: TextStyle(
    //           fontSize: 24.0,
    //           color: Colors.black,
    //           decoration: TextDecoration.none,
    //         ),
    //       ),
    //     ],
    //     pause: const Duration(milliseconds: 500),
    //     displayFullTextOnTap: true,
    //     stopPauseOnTap: true,
    //   ),
    // )
    //     :
    return  Consumer<BranchManagerProvider>(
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
                      from == "route"?
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                         back(context);
                            },
                            child: const Icon(Icons.arrow_back_ios_new, size: 18, color: black1B1F),
                          ),
                          sizedBoxWT10,
                          Text_Widget(
                            text: 'Current Status',
                            fontSize: 16,
                            fontweight: wt600,
                            color: black1111,
                          ),
                        ],
                      ):SizedBox(),
                      sizedBoxHT25,
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: width / 80, vertical: width / 80),
                        height: height,
                        width: width,
                        decoration: BoxDecoration(
                          border: Border.all(color: greyEBEB),
                        ),
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              ConstrainedBox(
                                constraints: BoxConstraints(
                                    maxWidth:
                                    width),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Bottlestatus_Web(
                                      showDamagedSection: true,
                                      title: '5 Gallon Bottles - $totalBottles',
                                      filledCount: inventoryProvider.fiveGallonData['filled'].toString(),
                                      emptyCount: inventoryProvider.fiveGallonData['empty'].toString(),
                                      damagedCount: inventoryProvider.fiveGallonData['damageRemaining'].toString(),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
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
                              SizedBox(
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
                              SizedBox(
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
                              SizedBox(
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
                              sizedBoxHT10,
                              from == "route"?
                              Container(
                                color: Colors.transparent,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    providerrrrr.shortageItems.isEmpty
                                        ? const SizedBox()
                                        : Row(
                                      children: [
                                        Image.asset("assets/icons/shortege_Icon.png", scale: 2),
                                        const SizedBox(width: 4),
                                        Text_Widget(
                                          text: "Shortage",
                                          fontSize: 14,
                                          color: black0000,
                                          fontweight: FontWeight.w500,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 16),
                                    providerrrrr.shortageItems.isEmpty
                                        ? const SizedBox()
                                        : Text_Widget(
                                      text: "Shortage Items ",
                                      fontSize: 15,
                                      color: Colors.black,
                                      fontweight: FontWeight.w500,
                                    ),
                                    sizedBoxHT10,
                                    providerrrrr.shortageItems.isEmpty
                                        ? const SizedBox()
                                        : Wrap(
                                      spacing: 5,
                                      runSpacing: 5,
                                      children: providerrrrr.shortageItems.map((item) {
                                        return Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(8),
                                            color: const Color.fromARGB(255, 255, 232, 229),
                                          ),
                                          child: Text_Widget(
                                            text: "${item['name']} : ${item['count']}",
                                            fontSize: 14,
                                            color: Colors.black,
                                            fontweight: FontWeight.w500,
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ],
                                ),
                              ):SizedBox(),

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
                  : SizedBox()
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

Widget _buildProductImage(String? imageUrl) {

  if (imageUrl != null && imageUrl.isNotEmpty) {
    String corsProxyUrl = 'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$imageUrl';

    return Container(
      width: 50,
      height: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(
          corsProxyUrl,
          scale: 10,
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
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                  ),
                ),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.grey[100],
              child: Image.asset(
                'assets/bottle_Img.png',
                fit: BoxFit.contain,
              ),
            );
          },
        ),
      ),
    );
  } else {
    return Image.asset(
      'assets/bottle_Img.png',
      fit: BoxFit.contain,
    );
  }
}

Widget _buildCouponContainer(double width, double height, Map<String, dynamic> couponItem) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    child: Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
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

