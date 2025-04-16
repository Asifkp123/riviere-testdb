import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'package:riviere/Modules/SalesManager/views/menuScreen/customerAddEnquiryScreenForSalesManager/addCorparateEnquiryDetailScreen.dart';
import 'package:riviere/Modules/SalesManager/views/menuScreen/customerAddEnquiryScreenForSalesManager/addCustomerDetailScreen.dart';
import 'package:riviere/Modules/SalesManager/views/menuScreen/customerAddEnquiryScreenForSalesManager/addShopEnquiryDetailScreen.dart';
import 'package:riviere/Modules/SalesManager/views/menuScreen/customerAddEnquiryScreenForSalesManager/addWhatchmanEnquiryDetailScreen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class CustomerAddEnquiryScreenForSalesManager extends StatelessWidget {
  String addedById;
  String addedByName;
  String addedByPhone;
  String addedregion;
  CustomerAddEnquiryScreenForSalesManager({super.key,required this.addedById,required this.addedByName,required this.addedByPhone,required this.addedregion});



  final List<String> demoImage = [
    'assets/icons/person.png',
    'assets/icons/watchman.png',
    'assets/icons/corporate.png',
    'assets/icons/shop.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.keyboard_arrow_left),
        ),
        centerTitle: true,
        backgroundColor: whiteFFFF,
        title: const Text_Widget(
          text: "Add Customer",
          fontSize: 15,
          fontweight: FontWeight.w500,
        ),
      ),
      body: Consumer<SalesManagerMainProvider>(
        builder: (context, provider, child) {
          return ListView(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 15.0, right: 15, left: 15),
                child: Column(
                  children: [
                    Row(
                      children: [
                        SizedBox(
                          width: 10,
                        ),
                        Text_Widget(
                          text: 'Select Customer Category',
                          fontSize: font12,
                          color: grey9B9B,
                        ),
                      ],
                    ),
                    sizedBoxHT10,
                    SizedBox(
                      child: Column(
                        children: [
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () => provider
                                    .updateSelectedIndex(0), // Notify provider
                                child: ButtonContainer(
                                  IconColor: provider.selectedIndexCustomerTab == 0
                                      ? whiteFFFF
                                      : grey5454,
                                  TextColor: provider.selectedIndexCustomerTab == 0
                                      ? whiteFFFF
                                      : grey5454,
                                  IconImage: demoImage[0],
                                  buttonName: provider.buttonName[0],
                                  backgroundColor: provider.selectedIndexCustomerTab == 0
                                      ? blue8ED0
                                      : whiteFFFF,
                                ),
                              ),
                              sizedBoxWT10,
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => provider.updateSelectedIndex(
                                      1), // Notify provider
                                  child: ButtonContainer(
                                    IconColor: provider.selectedIndexCustomerTab == 1
                                        ? whiteFFFF
                                        : grey5454,
                                    TextColor: provider.selectedIndexCustomerTab == 1
                                        ? whiteFFFF
                                        : grey5454,
                                    IconImage: demoImage[1],
                                    buttonName: provider.buttonName[1],
                                    backgroundColor: provider.selectedIndexCustomerTab == 1
                                        ? blue8ED0
                                        : whiteFFFF,
                                  ),
                                ),
                              )
                            ],
                          ),
                          sizedBoxHT10,
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () => provider
                                    .updateSelectedIndex(2), // Notify provider
                                child: ButtonContainer(
                                  IconColor: provider.selectedIndexCustomerTab == 2
                                      ? whiteFFFF
                                      : grey5454,
                                  TextColor: provider.selectedIndexCustomerTab == 2
                                      ? whiteFFFF
                                      : grey5454,
                                  IconImage: demoImage[2],
                                  buttonName: provider.buttonName[2],
                                  backgroundColor: provider.selectedIndexCustomerTab == 2
                                      ? blue8ED0
                                      : whiteFFFF,
                                ),
                              ),
                              sizedBoxWT10,
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => provider.updateSelectedIndex(
                                      3), // Notify provider
                                  child: ButtonContainer(
                                    IconColor: provider.selectedIndexCustomerTab == 3
                                        ? whiteFFFF
                                        : grey5454,
                                    TextColor: provider.selectedIndexCustomerTab == 3
                                        ? whiteFFFF
                                        : grey5454,
                                    IconImage: demoImage[3],
                                    buttonName: provider.buttonName[3],
                                    backgroundColor: provider.selectedIndexCustomerTab == 3
                                        ? blue8ED0
                                        : whiteFFFF,
                                  ),
                                ),
                              )
                            ],
                          )
                        ],
                      ),

                      //   child: GridView.builder(
                      //     gridDelegate:
                      //         const SliverGridDelegateWithFixedCrossAxisCount(
                      //       crossAxisCount: 2,
                      //       mainAxisSpacing: 15,
                      //       crossAxisSpacing: 15,
                      //       mainAxisExtent: 36,
                      //     ),
                      //     itemCount: buttonName.length,
                      //     itemBuilder: (context, index) {
                      //       return GestureDetector(
                      //         onTap: () => provider
                      //             .updateSelectedIndex(index), // Notify provider
                      //         child: ButtonContainer(
                      //           IconColor: provider.selectedIndex == index
                      //               ? whiteFFFF
                      //               : grey5454,
                      //           TextColor: provider.selectedIndex == index
                      //               ? whiteFFFF
                      //               : grey5454,
                      //           IconImage: demoImage[index],
                      //           buttonName: buttonName[index],
                      //           backgroundColor: provider.selectedIndex == index
                      //               ? blue8ED0
                      //               : whiteFFFF,
                      //         ),
                      //       );
                      //     },
                      //   ),
                    ),
                  ],
                ),
              ),
              getContentForSelectedCategory(provider.selectedIndexCustomerTab),
            ],
          );
        },
      ),
    );
  }

  Widget getContentForSelectedCategory(int index) {
    switch (index) {
      case 0:
        return AddResidenceCustomerDetailscreenSalesManager(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,addedregion:addedregion);
      case 1:
        return AddWhatchManenquirydetailscreenSalesManager(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,addedregion:addedregion);
      case 2:
        return AddCorparateenquirydetailscreenSalesManager(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,addedregion:addedregion);
      case 3:
        return AddShopEnquiryDetailscreenSalesManager(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,addedregion:addedregion);
      default:
        return AddResidenceCustomerDetailscreenSalesManager(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,addedregion:addedregion);
    }
  }
}

class ButtonContainer extends StatelessWidget {
  const ButtonContainer({
    super.key,
    required this.IconImage,
    required this.buttonName,
    required this.backgroundColor,
    required this.IconColor,
    required this.TextColor,
  });

  final String IconImage;
  final String buttonName;
  final Color backgroundColor;
  final Color IconColor;
  final Color TextColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      height: 34,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              IconImage,
              scale: 2,
              color: IconColor,
            ),
            sizedBoxWT5,
            Text_Widget(
              color: TextColor,
              text: buttonName,
              fontSize: 13,
              fontweight: FontWeight.w400,
            )
          ],
        ),
      ),
    );
  }
}
