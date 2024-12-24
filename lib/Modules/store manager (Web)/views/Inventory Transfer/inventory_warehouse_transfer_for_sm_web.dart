import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/TextFormField_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Store Manager/views/Inventory/widgets/inventorywidgets.dart';
import '../../../Store Manager/widgets/loadingUnloading_DropdownContainers.dart';
import '../../Controllers/store_manager_web_controller.dart';

class InventoryWarehouseTransferForSmWeb extends StatelessWidget {
  InventoryWarehouseTransferForSmWeb({super.key});

  @override
  Widget build(BuildContext context) {
    final storeManagerProvider =
        Provider.of<StoreManagerWebController>(context);
    final size = MediaQuery.of(context).size;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.only(
                    top: 8, bottom: 8, left: 16, right: 16),
                decoration: BoxDecoration(
                    color: whiteFFFF,
                    border: Border.all(color: whiteEBEB),
                    borderRadius: BorderRadius.circular(12)),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildBackButton(context),
                    SizedBox(width: size.width / 50),
                    const Text_Widget(
                      text: "Inventory Transfer",
                      fontSize: 18,
                      fontweight: FontWeight.w500,
                      color: black1111,
                    ),
                  ],
                ),
              ),
              sizedBoxHT20,
              Container(
                padding: const EdgeInsets.only(
                    top: 8, bottom: 8, left: 16, right: 16),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x14000000),
                      offset: Offset(0, 0),
                      blurRadius: 6,
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Warehouse',
                          style: GoogleFonts.poppins(
                            textStyle: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                              fontWeight: FontWeight.w400,
                            ),
                          )),
                    ),
                    const SizedBox(height: 10),
                    _buildInventoryDropdown(),
                    const SizedBox(height: 10),
                    _buildWarehouseContent(
                        storeManagerProvider.selectedUnit, context),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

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

  final List<String> warehouseUnits = ['Dubai', 'Sharjah', 'Al Ain'];

  List<Map<String, String>> petBottlesData = [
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
  List<Map<String, String>> accessoriesData = [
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

  Widget _buildInventoryDropdown() {
    return Consumer<StoreManagerWebController>(
      builder: (context, val1, child) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: whiteF5F5,
            border: Border.all(color: Colors.grey.shade300),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: val1.selectedUnit,
              isExpanded: true,
              hint: Text(
                "Select",
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              items: warehouseUnits.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(value),
                  ),
                );
              }).toList(),
              onChanged: (newValue) {
                val1.selectUnit(newValue);
                val1.clearControllers();
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildWarehouseContent(String? selectedUnit, BuildContext context) {
    final storeManagerProvider =
        Provider.of<StoreManagerWebController>(context);
    switch (selectedUnit) {
      case 'Dubai':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text_Widget(
              text: 'Loading',
              fontSize: font22,
              fontweight: wt500,
            ),
            sizedBoxHT10,
            const BottleInputWidget(
              backgroundColor: greenFFBA,
              bottleImagePath: 'assets/bottleFilled_Img.png',
              quantityBoxColor: greenFFD9,
              bottleText: 'Filled Five Gallon Bottle',
              packageImagePath: 'assets/icons/package-received.png',
            ),
            sizedBoxHT10,
            const BottleInputWidget(
              backgroundColor: greenFFBA,
              bottleImagePath: 'assets/bottleEmpty_Img.png',
              quantityBoxColor: greenFFD9,
              bottleText: 'Empty Two Gallon Bottle',
              packageImagePath: 'assets/icons/package-received.png',
            ),
            sizedBoxHT10,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text_Widget(
                  text: 'Pet Bottles',
                  fontSize: font16,
                  fontweight: wt400,
                ),
                InkWell(
                    onTap: storeManagerProvider.toggleDropdown,
                    child: storeManagerProvider.isDropdownVisible
                        ? Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: grey5454),
                            ),
                            child: const Icon(Icons.keyboard_arrow_up_rounded,
                                color: black1111),
                          )
                        : Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: grey5454),
                            ),
                            child: const Icon(Icons.keyboard_arrow_down,
                                color: black1111),
                          )),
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
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: LoadingAndUnloadingDropdownContainerSM(
                          isLoading: true,
                          data1: item['data1']!,
                          imageIcon_1: item['icon']!,
                          bgColor: greenFFBA,
                          productName: item['productName']!,
                        ),
                      );
                    },
                  ),
                  Align(
                      alignment: Alignment.centerLeft,
                      child: Text_Widget(
                        text: 'Accessories',
                        fontSize: 16,
                        fontweight: wt400,
                      )),
                  sizedBoxHT10,
                  ListView.builder(
                    shrinkWrap: true,
                    itemCount: accessoriesData.length,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final item = accessoriesData[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: LoadingAndUnloadingDropdownContainerSM(
                          isLoading: true,
                          data1: item['data1']!,
                          imageIcon_1: item['icon']!,
                          bgColor: greenFFBA,
                          productName: item['productName']!,
                        ),
                      );
                    },
                  ),
                ],
              ),
            sizedBoxHT20,
            Text_Widget(
              text: 'UnLoading',
              fontSize: font22,
              fontweight: wt500,
            ),
            sizedBoxHT10,
            const BottleInputWidget(
              backgroundColor: redD0CA,
              bottleImagePath: 'assets/bottleFilled_Img.png',
              quantityBoxColor: redDFDB,
              bottleText: 'Filled Five Gallon Bottle',
              packageImagePath: 'assets/icons/package-received.png',
            ),
            sizedBoxHT10,
            const BottleInputWidget(
              backgroundColor: redD0CA,
              bottleImagePath: 'assets/bottleEmpty_Img.png',
              quantityBoxColor: redDFDB,
              bottleText: 'Empty Two Gallon Bottle',
              packageImagePath: 'assets/icons/package-received.png',
            ),
            sizedBoxHT10,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text_Widget(
                  text: 'Pet Bottles',
                  fontSize: font16,
                  fontweight: wt400,
                ),
                InkWell(
                  onTap: storeManagerProvider.toggleDropdown2,
                  child: storeManagerProvider.isDropdownVisible2
                      ? Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: grey5454),
                          ),
                          child: const Icon(Icons.keyboard_arrow_up_rounded,
                              color: black1111),
                        )
                      : Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: grey5454),
                          ),
                          child: const Icon(Icons.keyboard_arrow_down,
                              color: black1111),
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
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: LoadingAndUnloadingDropdownContainerSM(
                          isLoading: false,
                          data1: item['data1']!,
                          imageIcon_1: item['icon']!,
                          bgColor: redD0CA,
                          productName: item['productName']!,
                        ),
                      );
                    },
                  ),
                  Align(
                      alignment: Alignment.centerLeft,
                      child: Text_Widget(
                        text: 'Accessories',
                        fontSize: 16,
                        fontweight: wt400,
                      )),
                  sizedBoxHT10,
                  ListView.builder(
                    shrinkWrap: true,
                    itemCount: accessoriesData.length,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final item = accessoriesData[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: LoadingAndUnloadingDropdownContainerSM(
                          isLoading: false,
                          data1: item['data1']!,
                          imageIcon_1: item['icon']!,
                          bgColor: redD0CA,
                          productName: item['productName']!,
                        ),
                      );
                    },
                  ),
                ],
              ),
            sizedBoxHT10,
            TextFormField_Widget(
              title: "Remarks",
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter Remarks';
                }
                return null;
              },
            ),
            sizedBoxHT20,
            SizedBox(
              height: 50,
              width: double.infinity,
              child: PrimaryButton_Widget(
                text: 'Submit',
                fontSize: font14,
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertBox_ProcessCompleted();
                    },
                  );
                },
              ),
            ),
            sizedBoxHT45,
          ],
        );
      case 'Sharjah':
        return const Text("Content specific to Sharjah warehouse");
      case 'Al Ain':
        return const Text("Content specific to Al Ain warehouse");
      default:
        return const Text("Please select a warehouse to see its contents");
    }
  }
}

class AlertBox_ProcessCompleted extends StatelessWidget {
  AlertBox_ProcessCompleted({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<DashboardScreenControllerForStoreManager>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: whiteFFFF,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text_Widget(
                text: 'Process Completed',
                fontSize: font16,
                fontweight: wt500,
              ),
              Text_Widget(
                text:
                    'Process successfully completed. Confirm to update inventory records.',
                fontSize: font12,
                fontweight: wt400,
              ),
            ],
          ),
          sizedBoxHT25,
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
                  width: width / 5,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: greyF4F4,
                  ),
                  child: Center(
                    child: Text_Widget(
                      text: "Cancel",
                      fontSize: font14,
                      fontweight: wt600,
                      color: black1111,
                    ),
                  ),
                ),
              ),
              sizedBoxWT10,
              InkWell(
                onTap: () {
                  Navigator.pop(context);

                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (BuildContext context) {
                      Future.delayed(Duration(seconds: 1), () {
                        back(context);
                        provider.backToPreviousScreen();
                      });

                      return AlertDialog(
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        content: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.check_circle,
                              color: Colors.white,
                              size: 38,
                            ),
                            sizedBoxHT8,
                            Text_Widget(
                              text: 'Process Completed',
                              fontSize: font16,
                              fontweight: wt600,
                              color: whiteFFFF,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      );
                    },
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
                      text: "Confirm",
                      fontSize: font14,
                      fontweight: wt600,
                      color: whiteFFFF,
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class AlertBox_SuccessfullyAssigned extends StatelessWidget {
  AlertBox_SuccessfullyAssigned({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return AlertDialog(
      backgroundColor: whiteFFFF,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                        image: AssetImage('assets/images/Right gif.gif'))),
              ),
              sizedBoxHT10,
              Text_Widget(
                text: 'Successfully Assigned',
                fontSize: font16,
                fontweight: wt500,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
