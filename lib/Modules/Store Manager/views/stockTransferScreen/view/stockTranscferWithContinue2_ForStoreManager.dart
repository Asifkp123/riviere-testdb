
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Providers/storeManagerProvider.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Inventory/widgets/inventorywidgets.dart';
import '../../Inventory/widgets/petbottlesDropdownContainer_sm.dart';

// ignore: camel_case_types
class StockTransferWithContinue2_ForStoreManager extends StatelessWidget {
  const StockTransferWithContinue2_ForStoreManager({super.key});

  @override
  Widget build(BuildContext context) {
    final storeManagerProvider = Provider.of<StoreManagerProvider>(context);
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Stock Transfer',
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
              Row(
                children: [
                  Text_Widget(
                    text: 'Route',
                    fontSize: font12,
                    fontweight: wt400,
                    color: grey5454,
                  ),
                ],
              ),
              sizedBoxHT5,
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 10),
                height: height / 20,
                width: width,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  color: whiteFFFF,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  child: Text_Widget(
                    text: 'Route-105',
                    fontSize: font14,
                    fontweight: wt400,
                    color: black1111,
                  ),
                ),
              ),
              sizedBoxHT15,
              _sectionHeader('Loading'),
              const BottleInputWidget(backgroundColor: greenFFBA, bottleImagePath: 'assets/icons/filledGallonBottle.png', quantityBoxColor: greenFFD9, bottleText: 'Filled Five Gallon Bottle', packageImagePath: 'assets/icons/package-received.png',),
              sizedBoxHT10,
              const BottleInputWidget(backgroundColor: greenFFBA, bottleImagePath: 'assets/icons/emptyGallonBottle.png', quantityBoxColor: greenFFD9, bottleText: 'Filled Five Gallon Bottle', packageImagePath: 'assets/icons/package-received.png',),
              sizedBoxHT10,
              _dropdownRow(
                context,
                'Pet Bottles',
                storeManagerProvider.isDropdownVisible,
                storeManagerProvider.toggleDropdown,
              ),
              if (storeManagerProvider.isDropdownVisible)
                const petbottlesDropdownContainer_sm(
                  data1: '2',
                  imageicon_1: 'assets/icons/package-sent.png', bgcolor: greenFFBA,
                ),
              sizedBoxHT15,
              _sectionHeader('Unloading'),
              const BottleInputWidget(backgroundColor: redD0CA, bottleImagePath: 'assets/icons/filledGallonBottle.png', quantityBoxColor: redDFDB, bottleText: 'Filled Five Gallon Bottle', packageImagePath: 'assets/icons/package-received.png',),
              sizedBoxHT10,
              const BottleInputWidget(backgroundColor: redD0CA, bottleImagePath: 'assets/icons/emptyGallonBottle.png', quantityBoxColor: redDFDB, bottleText: 'Filled Five Gallon Bottle', packageImagePath: 'assets/icons/package-received.png',),
              sizedBoxHT10,
              _dropdownRow(
                context,
                'Pet Bottles',
                storeManagerProvider.isDropdownVisible2,
                storeManagerProvider.toggleDropdown2,
              ),
              if (storeManagerProvider.isDropdownVisible2)
                const petbottlesDropdownContainer_sm(
                  data1: '2',
                  imageicon_1: 'assets/icons/package-sent.png', bgcolor: greenFFBA,
                ),
              sizedBoxHT25,
              PrimaryButton_Widget(
                text: 'Continue',
                onPressed: () {},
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

  Widget _sectionHeader(String title) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 15, bottom: 15),
          child: Text_Widget(
            text: title,
            fontSize: font22,
            fontweight: wt500,
            color: black1111,
          ),
        ),
      ],
    );
  }

  Widget _dropdownRow(BuildContext context, String title, bool isVisible, VoidCallback toggle) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text_Widget(
            text: title,
            fontSize: font16,
            fontweight: wt400,
            color: black1111,
          ),
          InkWell(
            onTap: toggle,
            child:  isVisible ? Container(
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
              child: const Icon(Icons.keyboard_arrow_down_rounded),
            ),)
        ],
      ),
    );
  }
}