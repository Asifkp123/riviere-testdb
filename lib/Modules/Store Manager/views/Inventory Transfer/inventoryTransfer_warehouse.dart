import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/AlertBoxes/AlertBox_ProcessCompleted.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/storeManagerProvider.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../widgets/loadingUnloading_DropdownContainers.dart';
import '../Inventory/widgets/inventorywidgets.dart';

class InventoryTransferWarehouse extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  InventoryTransferWarehouse({super.key,required this.addedById,required this.addedByName,required this.addedByPhone});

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
    return Consumer<MainProvider>(
      builder: (context, val1, child) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: Colors.white,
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
    final storeManagerProvider = Provider.of<StoreManagerProvider>(context);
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
              bottleImagePath: 'assets/icons/filledGallonBottle.png',
              quantityBoxColor: greenFFD9,
              bottleText: 'Filled Five Gallon Bottle',
              packageImagePath: 'assets/icons/package-received.png',
            ),
            sizedBoxHT10,
            const BottleInputWidget(
              backgroundColor: greenFFBA,
              bottleImagePath: 'assets/icons/emptyGallonBottle.png',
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
              bottleImagePath: 'assets/icons/filledGallonBottle.png',
              quantityBoxColor: redDFDB,
              bottleText: 'Filled Five Gallon Bottle',
              packageImagePath: 'assets/icons/package-received.png',
            ),
            sizedBoxHT10,
            const BottleInputWidget(
              backgroundColor: redD0CA,
              bottleImagePath: 'assets/icons/emptyGallonBottle.png',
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
                      return AlertBox_ProcessCompleted(
                        stockTransferScreenForDriver: false,
                        fromStoreManagerInventory: true,
                        fromStoreManagerStockTransfer: false,
                        stockTransfer3ForStoreOperator: false,
                        stockTransferScreenForSalesExecutive: false,
                         stockTransferScreenForStoreManagerWeb: false,
                        stockInventoryTransferScreenForStoreManagerWeb: false,
                        addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,
                        userRoute: '',
                        userRegionId: '',
                        userRegion: '',
                        userDesignation: '',
                        userRouteId: '',
                      );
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

  @override
  Widget build(BuildContext context) {
    return Consumer<MainProvider>(
      builder: (context, val1, child) {
        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(left: 15),
                child: Text(
                  'Warehouse',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              _buildInventoryDropdown(),
              const SizedBox(height: 10),
              _buildWarehouseContent(val1.selectedUnit, context),
            ],
          ),
        );
      },
    );
  }
}
