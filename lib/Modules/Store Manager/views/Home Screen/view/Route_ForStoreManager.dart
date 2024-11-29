
import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/storeManagerProvider.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import 'package:provider/provider.dart';
import '../../../widgets/loadingUnloading_DropdownContainers.dart';
import '../../../widgets/search_DropdownWidgets.dart';
import '../../Inventory/widgets/inventorywidgets.dart';
import '../../stockTransferScreen/view/stockTransfer3_ForStoreManager.dart';

// ignore: camel_case_types
class Route_ForStoreManager extends StatelessWidget {
  const Route_ForStoreManager({super.key});

  @override
  Widget build(BuildContext context) {
    final storeManagerProvider = Provider.of<StoreManagerProvider>(context);
    var height = MediaQuery.of(context).size.height;

    List<Map<String, String>> petBottlesData = [
      {'data1': '0', 'icon': 'assets/icons/package-sent.png','productName': '330 ml'},
      {'data1': '30', 'icon': 'assets/icons/package-sent.png','productName': '500 ml'},
      {'data1': '50', 'icon': 'assets/icons/package-sent.png','productName': '1.5 Ltr'},
    ];
    List<Map<String, String>> accessoriesData = [
      {'data1': '0', 'icon': 'assets/icons/package-sent.png','productName': 'Hot & Cool Dispenser'},
      {'data1': '30', 'icon': 'assets/icons/package-sent.png','productName': 'Mini Water Dispenser'},
      {'data1': '30', 'icon': 'assets/icons/package-sent.png','productName': 'Manual Pump'},
      {'data1': '50', 'icon': 'assets/icons/package-sent.png','productName': 'Bottle Rak'},
    ];

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Route',
        onBackPressed: () {
          back(context);
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 10),
          child: Column(
            children: [
              Consumer<StoreManagerProvider>(
                builder: (context, routeProvider, child) {
                  return SearchableRouteDropdown(
                    routes: SearchableRouteDropdown.generateRoutes(),
                    selectedRoute: routeProvider.selectedRoute,
                    onRouteSelected: (route) {
                      routeProvider.setSelectedRoute(route ?? 'All');

                    },
                  );
                },
              ),
              sizedBoxHT15,
              Row(
                children: [
                  Text_Widget(
                    text: 'Loading',
                    fontSize: font22,
                    fontweight: wt500,
                    color: black1111,
                  ),

                ],
              ),
              sizedBoxHT10,
              const BottleInputWidget(backgroundColor: greenFFBA, bottleImagePath: 'assets/icons/filledGallonBottle.png', quantityBoxColor: greenFFD9, bottleText: 'Filled Five Gallon Bottle', packageImagePath: 'assets/icons/package-received.png',),
              sizedBoxHT10,
              const BottleInputWidget(backgroundColor: greenFFBA, bottleImagePath: 'assets/icons/emptyGallonBottle.png', quantityBoxColor: greenFFD9, bottleText: 'Filled Five Gallon Bottle', packageImagePath: 'assets/icons/package-received.png',),
              sizedBoxHT10,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: "Pet Bottles",
                    fontSize: font16,
                    fontweight: wt400,
                    color: black1111,
                  ),
                  InkWell(
                    onTap: storeManagerProvider.toggleDropdown,
                    child: storeManagerProvider.isDropdownVisible
                        ? Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: grey5454),
                      ),
                      child: const Icon(Icons.keyboard_arrow_up_rounded, color: black1111),
                    ):Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: grey5454),
                      ),
                      child: const Icon(Icons.keyboard_arrow_down, color: black1111),
                    )
                  ),
                ],
              ),
              if (storeManagerProvider.isDropdownVisible)
                Column(
                  children: [
                    sizedBoxHT10,
                    ListView.builder(
                      shrinkWrap: true,
                      itemCount: petBottlesData.length,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final item = petBottlesData[index];
                      return  Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: LoadingAndUnloadingDropdownContainerSM(
                          isLoading: true,
                          data1: item['data1']!,
                          imageIcon_1: item['icon']!, bgColor: greenFFBA,
                          productName: item['productName']!,
                        ),
                      );
                    },),
                    Align(
                      alignment: Alignment.centerLeft,
                        child: Text_Widget(text: 'Accessories', fontSize: 16,fontweight: wt400,)),
                    sizedBoxHT10,
                    ListView.builder(
                      shrinkWrap: true,
                      itemCount: accessoriesData.length,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final item = accessoriesData[index];
                        return  Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: LoadingAndUnloadingDropdownContainerSM(
                            isLoading: true,
                            data1: item['data1']!,
                            imageIcon_1: item['icon']!, bgColor: greenFFBA,
                            productName: item['productName']!,
                          ),
                        );
                      },),
                  ],
                ),
              sizedBoxHT15,
              Row(
                children: [
                  Text_Widget(
                    text: 'Unloading',
                    fontSize: font22,
                    fontweight: wt500,
                    color: black1111,
                  ),
                ],
              ),
              sizedBoxHT10,
              const BottleInputWidget(backgroundColor: redD0CA, bottleImagePath: 'assets/icons/filledGallonBottle.png', quantityBoxColor: redDFDB, bottleText: 'Filled Five Gallon Bottle', packageImagePath: 'assets/icons/package-received.png',),
              sizedBoxHT10,
              const BottleInputWidget(backgroundColor: redD0CA, bottleImagePath: 'assets/icons/emptyGallonBottle.png', quantityBoxColor: redDFDB, bottleText: 'Filled Five Gallon Bottle', packageImagePath: 'assets/icons/package-received.png',),
              sizedBoxHT10,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: "Pet Bottles",
                    fontSize: font16,
                    fontweight: wt400,
                    color: black1111,
                  ),
                  InkWell(
                    onTap: storeManagerProvider.toggleDropdown2,
                    child:  storeManagerProvider.isDropdownVisible2 ? Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: grey5454),
                      ),
                      child: const Icon(Icons.keyboard_arrow_up_rounded, color: black1111),
                    ):Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: grey5454),
                      ),
                      child: const Icon(Icons.keyboard_arrow_down, color: black1111),
                  ),
                  ),
                ],
              ),
              if (storeManagerProvider.isDropdownVisible2)
                Column(
                  children: [
                    sizedBoxHT10,
                    ListView.builder(
                      shrinkWrap: true,
                      itemCount: petBottlesData.length,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final item = petBottlesData[index];
                        return  Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: LoadingAndUnloadingDropdownContainerSM(
                            isLoading: false,
                            data1: item['data1']!,
                            imageIcon_1: item['icon']!, bgColor: redD0CA,
                            productName: item['productName']!,
                          ),
                        );
                      },),
                    Align(
                        alignment: Alignment.centerLeft,
                        child: Text_Widget(text: 'Accessories', fontSize: 16,fontweight: wt400,)),
                    sizedBoxHT10,
                    ListView.builder(
                      shrinkWrap: true,
                      itemCount: accessoriesData.length,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final item = accessoriesData[index];
                        return  Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: LoadingAndUnloadingDropdownContainerSM(
                             isLoading: false,
                            data1: item['data1']!,
                            imageIcon_1: item['icon']!, bgColor: redD0CA,
                            productName: item['productName']!,
                          ),
                        );
                      },),
                  ],
                ),
              sizedBoxHT25,
              PrimaryButton_Widget(
                text: 'Continue',
                onPressed: () {
                  callNext( stockTransfer3_ForStoreManager(), context);
                },
                height: height / 18,
                width: 365,
              ),
              sizedBoxWT40,
            ],
          ),
        ),
      ),
    );
  }
}

