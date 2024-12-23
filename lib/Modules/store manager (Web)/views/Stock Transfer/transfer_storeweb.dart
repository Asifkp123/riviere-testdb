import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/Widgets/custom_autocomplete_search.dart';
import '../../../Store Manager/views/Inventory/widgets/inventorywidgets.dart';
import '../../../Store Manager/widgets/loadingUnloading_DropdownContainers.dart';
import '../../Controllers/store_manager_web_controller.dart';

class TransferStoreWeb extends StatelessWidget {
  const TransferStoreWeb({super.key});

  static const List<Map<String, String>> petBottlesData = [
    {
      'data1': '0',
      'icon': 'assets/icons/package-sent.png',
      'productName': '330 ml'
    },
    {
      'data1': '30',
      'icon': 'assets/icons/package-sent.png',
      'productName': '500 ml'
    },
    {
      'data1': '50',
      'icon': 'assets/icons/package-sent.png',
      'productName': '1.5 Ltr'
    },
  ];

  static const List<Map<String, String>> accessoriesData = [
    {
      'data1': '0',
      'icon': 'assets/icons/package-sent.png',
      'productName': 'Hot & Cool Dispenser'
    },
    {
      'data1': '30',
      'icon': 'assets/icons/package-sent.png',
      'productName': 'Mini Water Dispenser'
    },
    {
      'data1': '30',
      'icon': 'assets/icons/package-sent.png',
      'productName': 'Manual Pump'
    },
    {
      'data1': '50',
      'icon': 'assets/icons/package-sent.png',
      'productName': 'Bottle Rak'
    },
  ];

  // Extract reusable widgets
  Widget _buildBackButton(BuildContext context) {
    final provider =
        Provider.of<DashboardScreenControllerForStoreManager>(context);
    return InkWell(
      onTap: () => provider.backToPreviousScreen(),
      child: Container(
        height: 30,
        width: 30,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: whiteFFFF,
          boxShadow: const [
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 16,
            ),
          ],
          border: Border.all(color: greyEBEB),
        ),
        child: const Icon(Icons.chevron_left, color: black1111),
      ),
    );
  }

  Widget _buildDateButton(BuildContext context, String text,
      VoidCallback onPressed, double width, double height) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        padding: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
      ),
      onPressed: onPressed,
      child: Container(
        width: width / 8.5,
        height: height / 17,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: greyEBEB),
        ),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(Icons.calendar_month_outlined,
                  color: Colors.black, size: width / 60),
            ),
            Text_Widget(
              text: text,
              fontSize: width / 100,
              fontweight: FontWeight.w500,
              color: grey5454,
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<DashboardScreenControllerForStoreManager>(context);
    final storeManagerProvider =
        Provider.of<StoreManagerWebController>(context);
    final size = MediaQuery.of(context).size;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: const [
                BoxShadow(
                  color: Color(0x14000000),
                  blurRadius: 6.0,
                  spreadRadius: 0.0,
                  offset: Offset(0, 0),
                ),
              ],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    border: Border.all(color: greyEBEB),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildBackButton(context),
                      SizedBox(width: size.width / 50),
                      const Text_Widget(
                        text: "Transfer Status",
                        fontSize: 18,
                        fontweight: FontWeight.w500,
                        color: black1111,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Calendar Section
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      width: size.width / 1.2,
                      padding: const EdgeInsets.all(10),
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: const HorizontalCalendar(),
                    ),
                    Column(
                      children: [
                        Consumer<MainProvider>(
                          builder: (context, value, _) => _buildDateButton(
                            context,
                            "From Date",
                            () => value.selectCusFromDate(context),
                            size.width,
                            size.height,
                          ),
                        ),
                        sizedBoxHT8,
                        Consumer<MainProvider>(
                          builder: (context, value, _) => _buildDateButton(
                            context,
                            "To Date",
                            () => value.selectCusToDate(context),
                            size.width,
                            size.height,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                // Route Selection
                Align(
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    width: size.width / 2,
                    child: CustomAutocomplete(
                      height: 40,
                      title: "Select Route",
                      hintText: "Select Route",
                      options: const [
                        'Route - 101',
                        'Route - 102',
                        'Route - 103',
                        'Route - 104',
                        'Route - 105',
                        'Route - 106'
                      ],
                      onSelected: (String selection) {},
                      borderRadius: 12,
                    ),
                  ),
                ),
                sizedBoxHT20,

                // Main Content
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Loading Section
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text_Widget(
                              text: 'Loading',
                              fontSize: font22,
                              fontweight: wt500,
                              color: black1111,
                            ),
                            sizedBoxHT10,
                            const BottleInputWidget(
                              backgroundColor: greenFFBA,
                              bottleImagePath: 'assets/bottleFilled_Img.png',
                              quantityBoxColor: greenFFD9,
                              bottleText: 'Filled Five Gallon Bottle',
                              packageImagePath:
                                  'assets/icons/package-received.png',
                              bottleImgScale: 2,
                            ),
                            sizedBoxHT10,
                            const BottleInputWidget(
                              backgroundColor: greenFFBA,
                              bottleImagePath: 'assets/bottleEmpty_Img.png',
                              quantityBoxColor: greenFFD9,
                              bottleText: 'Empty Five Gallon Bottle',
                              packageImagePath:
                                  'assets/icons/package-received.png',
                            ),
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
                                  child: Container(
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(color: grey5454),
                                    ),
                                    child: Icon(
                                      storeManagerProvider.isDropdownVisible
                                          ? Icons.keyboard_arrow_up_rounded
                                          : Icons.keyboard_arrow_down,
                                      color: black1111,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (storeManagerProvider.isDropdownVisible) ...[
                              sizedBoxHT10,
                              Column(
                                children: petBottlesData
                                    .map((item) => Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 10),
                                          child:
                                              LoadingAndUnloadingDropdownContainerSM(
                                            isLoading: true,
                                            data1: item['data1']!,
                                            imageIcon_1: item['icon']!,
                                            bgColor: greenFFBA,
                                            productName: item['productName']!,
                                          ),
                                        ))
                                    .toList(),
                              ),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text_Widget(
                                    text: 'Accessories',
                                    fontSize: 16,
                                    fontweight: wt400),
                              ),
                              sizedBoxHT10,
                              Column(
                                children: accessoriesData
                                    .map((item) => Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 10),
                                          child:
                                              LoadingAndUnloadingDropdownContainerSM(
                                            isLoading: true,
                                            data1: item['data1']!,
                                            imageIcon_1: item['icon']!,
                                            bgColor: greenFFBA,
                                            productName: item['productName']!,
                                          ),
                                        ))
                                    .toList(),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: size.width * 0.02),
                    // Unloading Section
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text_Widget(
                              text: 'Unloading',
                              fontSize: font22,
                              fontweight: wt500,
                              color: black1111,
                            ),
                            sizedBoxHT10,
                            const BottleInputWidget(
                              backgroundColor: redD0CA,
                              bottleImagePath: 'assets/bottleFilled_Img.png',
                              quantityBoxColor: redDFDB,
                              bottleText: 'Filled Five Gallon Bottle',
                              packageImagePath:
                                  'assets/icons/package-received.png',
                            ),
                            sizedBoxHT10,
                            const BottleInputWidget(
                              backgroundColor: redD0CA,
                              bottleImagePath: 'assets/bottleEmpty_Img.png',
                              quantityBoxColor: redDFDB,
                              bottleText: 'Empty Five Gallon Bottle',
                              packageImagePath:
                                  'assets/icons/package-received.png',
                            ),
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
                                  child: Container(
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(color: grey5454),
                                    ),
                                    child: Icon(
                                      storeManagerProvider.isDropdownVisible2
                                          ? Icons.keyboard_arrow_up_rounded
                                          : Icons.keyboard_arrow_down,
                                      color: black1111,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (storeManagerProvider.isDropdownVisible2) ...[
                              sizedBoxHT10,
                              Column(
                                children: petBottlesData
                                    .map((item) => Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 10),
                                          child:
                                              LoadingAndUnloadingDropdownContainerSM(
                                            isLoading: false,
                                            data1: item['data1']!,
                                            imageIcon_1: item['icon']!,
                                            bgColor: redD0CA,
                                            productName: item['productName']!,
                                          ),
                                        ))
                                    .toList(),
                              ),
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text_Widget(
                                    text: 'Accessories',
                                    fontSize: 16,
                                    fontweight: wt400),
                              ),
                              sizedBoxHT10,
                              Column(
                                children: accessoriesData
                                    .map((item) => Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 10),
                                          child:
                                              LoadingAndUnloadingDropdownContainerSM(
                                            isLoading: false,
                                            data1: item['data1']!,
                                            imageIcon_1: item['icon']!,
                                            bgColor: redD0CA,
                                            productName: item['productName']!,
                                          ),
                                        ))
                                    .toList(),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                // Continue Button

                sizedBoxHT20,
                // Continue Button
                Row(
                  children: [
                    Expanded(
                        child: SecondaryButton_Widget(
                      text: 'Clear',
                      onPressed: () {
                        provider.backToPreviousScreen();
                      },
                    )),
                    sizedBoxWT20,
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: 'Continue',
                        onPressed: () {
                          provider.showTransferPreviewScreen();
                        },
                        width: width,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
