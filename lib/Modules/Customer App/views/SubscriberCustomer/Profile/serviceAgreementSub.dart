import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/serviceAgreements_TabBar_Screen.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../Salesman/controllers/serviceAgreementController.dart';
import '../../../../Salesman/pdfGenerate/invoicePdfForSalesMan.dart';
import '../../../../Salesman/views/customerScreen/views/PhoneOrderFroCustomer/ServiceAgreementForCustomerDetails/Widgets/CancelListSalesMen.dart';
import '../../../../Salesman/views/customerScreen/views/PhoneOrderFroCustomer/ServiceAgreementForCustomerDetails/Widgets/ExtraListSalesMen.dart';
import '../../../../Salesman/views/customerScreen/views/PhoneOrderFroCustomer/ServiceAgreementForCustomerDetails/Widgets/LostListSalesMen.dart';
import '../../../../Salesman/views/customerScreen/views/PhoneOrderFroCustomer/ServiceAgreementForCustomerDetails/Widgets/NewListSalesMen.dart';
import '../../../../Salesman/views/customerScreen/views/PhoneOrderFroCustomer/ServiceAgreementForCustomerDetails/Widgets/RetrunListSalesMen.dart';
import '../../../Customer Controller/CustomerApp Controller.dart';

// class serviceAgreementSub extends StatelessWidget {
//   const serviceAgreementSub({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final homeProvider = Provider.of<CustomerProvider>(context);
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     final categoryProvider = Provider.of<MainProvider>(context);
//
//     return Scaffold(
//         backgroundColor: whiteF7F7,
//
//         body: SafeArea(
//           child: Column(
//             children: [
//               AppBar(
//                 scrolledUnderElevation: 0,
//                 leading: IconButton(
//                   onPressed: () {
//                     back(context);
//                   },
//                   icon: Icon(
//                     Icons.arrow_back_ios,
//                     size: 18,
//                   ),
//                 ),
//                 centerTitle: true,
//                 title: Text(
//                   'Service Agreements',
//                   style: GoogleFonts.poppins(
//                     color: Colors.black,
//                     fontWeight: wt500,
//                     fontSize: width / 22.83,
//                   ),
//                 ),
//                 backgroundColor:Colors.grey.withOpacity(0.10),
//               ),
//               Expanded(
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Column(
//                     children: [
//                       SalesManagerServiceAgreementScreenTabBar(
//                         onCategorySelected: (category) {
//                           categoryProvider.setSalesManagerCategory(category);
//                         },
//                         ServiceNew: 1,
//                         SerivceExtra: 6,
//                         ServiceReturn: 5,
//                         ServiceLost: 2,
//                         ServiceCancel: 3,
//                       ),
//                       SizedBox(
//                         height: 16,
//                       ),
//                       Expanded(
//                         child: getContentForSelectedCategoryForSalesManager(
//                             categoryProvider.selectedSalesManagerCategory, context),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ));
//   }
//
//   Widget getContentForSelectedCategoryForSalesManager(
//       String category, BuildContext context) {
//     switch (category) {
//       case "New":
//         return CustomerAppNewServiceAgreement(context);
//       case "Extra":
//         return CustomerAppNewServiceAgreement2(context);
//       case "Return":
//         return CustomerAppNewServiceAgreement3(context);
//       case "Lost":
//         return CustomerAppNewServiceAgreement4(context);
//       case "Cancel":
//         return CustomerAppNewServiceAgreement5(context);
//       default:
//         return CustomerAppNewServiceAgreement6(context);
//     }
//   }
// }

class serviceAgreementSub extends StatelessWidget {
  String customerId;
  // CustomerDetailsModel customerData;
  serviceAgreementSub({super.key,required this.customerId});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Consumer<ServiceAgreementProviderForSalesMan>(
      builder: (context58, categoryProvider, child) {
        return Scaffold(
          backgroundColor: whiteF7F7,
          appBar: Appbar_Widget(
            title: 'Service Agreements',
            onBackPressed: () => Navigator.pop(context),
            height: height / 12.7,
          ),
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                // ✅ Limit content width on large screens
                return Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 700),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
                      child: Column(
                        children: [
                          Consumer<ServiceAgreementProviderForSalesMan>(
                            builder: (context58, serviceProvider, child) {
                              return ServiceScreenTabbarCustomer(
                                onCategorySelected: (category) {
                                  categoryProvider.setSelectedCategory(category);
                                  serviceProvider.fetchServiceAgreementsForCustomer(
                                    customerId,
                                    category.toUpperCase(),
                                  );
                                },
                                ServiceNew: serviceProvider.serviceAgreementsForCustomerList.length,
                                SerivceExtra: serviceProvider.serviceAgreementsForCustomerList.length,
                                ServiceReturn: serviceProvider.serviceAgreementsForCustomerList.length,
                                ServiceLost: serviceProvider.serviceAgreementsForCustomerList.length,
                                ServiceCancel: serviceProvider.serviceAgreementsForCustomerList.length,
                              );
                            },
                          ),
                          const SizedBox(height: 15),

                          Expanded(
                            child: Consumer<ServiceAgreementProviderForSalesMan>(
                              builder: (context57, provider, child) {
                                if (provider.serviceAgreementsForCustomerList.isEmpty) {
                                  return Center(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: const [
                                        Text_Widget(
                                          text: "No Agreements Found!",
                                          fontSize: 13,
                                          fontweight: FontWeight.w500,
                                        ),
                                        SizedBox(height: 5),
                                      ],
                                    ),
                                  );
                                }

                                return ListView.builder(
                                  itemCount: provider.serviceAgreementsForCustomerList.length,
                                  padding: EdgeInsets.zero,
                                  itemBuilder: (context58, index) {
                                    var item = provider.serviceAgreementsForCustomerList[index];
                                    return InkWell(
                                      onTap: () => provider.toggleForCustomer(index),
                                      child: AnimatedContainer(
                                        duration: const Duration(milliseconds: 300),
                                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                        margin: const EdgeInsets.only(bottom: 15),
                                        decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius: BorderRadius.circular(7),
                                          boxShadow: [
                                            BoxShadow(
                                              color: grey.withOpacity(0.2),
                                              spreadRadius: 1,
                                              blurRadius: 2,
                                              offset: const Offset(0, 1),
                                            ),
                                          ],
                                        ),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            if (item.fiveGallonBottle.deposit != 0)
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text_Widget(
                                                    text:
                                                    "Five Gallon - Deposit (${item.fiveGallonBottle.deposit})",
                                                    fontSize: font12h,
                                                    fontweight: wt400,
                                                    color: Colors.black,
                                                  ),
                                                  Text_Widget(
                                                    text:
                                                    "${item.fiveGallonBottle.deposit * item.fiveGallonBottle.depositPrice} AED",
                                                    fontSize: font12h,
                                                    fontweight: wt400,
                                                    color: Colors.black,
                                                  ),
                                                ],
                                              ),

                                            if (item.fiveGallonBottle.facility != 0)
                                              Padding(
                                                padding: const EdgeInsets.only(top: 5),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Text_Widget(
                                                      text:
                                                      "Five Gallon - Facility (${item.fiveGallonBottle.facility})",
                                                      fontSize: font12h,
                                                      fontweight: wt400,
                                                      color: Colors.black,
                                                    ),
                                                    Text_Widget(
                                                      text: item.agreementType == "LOST"
                                                          ? "${item.fiveGallonBottle.depositPrice} AED"
                                                          : "0 AED",
                                                      fontSize: font12h,
                                                      fontweight: wt400,
                                                      color: Colors.black,
                                                    ),
                                                  ],
                                                ),
                                              ),

                                            // ✅ PET Bottles
                                            if (item.products.values
                                                .where((e) => e.productCategory == "Pet Bottles")
                                                .isNotEmpty)
                                              Padding(
                                                padding: const EdgeInsets.only(top: 5),
                                                child: ListView.builder(
                                                  itemCount: item.products.values
                                                      .where((e) => e.productCategory == "Pet Bottles")
                                                      .length,
                                                  physics: const NeverScrollableScrollPhysics(),
                                                  shrinkWrap: true,
                                                  itemBuilder: (context5, index) {
                                                    var productItem = item.products.values
                                                        .where((e) =>
                                                    e.productCategory == "Pet Bottles")
                                                        .toList()[index];
                                                    return Padding(
                                                      padding:
                                                      const EdgeInsets.symmetric(vertical: 2),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                        MainAxisAlignment.spaceBetween,
                                                        children: [
                                                          Text_Widget(
                                                            text:
                                                            '${productItem.productName} (${productItem.quantity})',
                                                            fontSize: font12h,
                                                            fontweight: wt400,
                                                            color: Colors.black,
                                                          ),
                                                          Text_Widget(
                                                            text:
                                                            '${productItem.price * productItem.quantity} AED',
                                                            fontSize: font12h,
                                                            fontweight: wt400,
                                                            color: Colors.black,
                                                          ),
                                                        ],
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),

                                            // ✅ Accessories
                                            if (item.products.values
                                                .where((e) => e.productCategory == "Accessories")
                                                .isNotEmpty)
                                              ListView.builder(
                                                itemCount: item.products.values
                                                    .where((e) => e.productCategory == "Accessories")
                                                    .length,
                                                physics: const NeverScrollableScrollPhysics(),
                                                shrinkWrap: true,
                                                itemBuilder: (context5, index) {
                                                  var accessoriesItem = item.products.values
                                                      .where((e) =>
                                                  e.productCategory == "Accessories")
                                                      .toList()[index];
                                                  return Padding(
                                                    padding: const EdgeInsets.only(top: 5),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        Text_Widget(
                                                          text:
                                                          '${accessoriesItem.productName} - ${accessoriesItem.plans} (${accessoriesItem.quantity})',
                                                          fontSize: font12h,
                                                          fontweight: wt400,
                                                          color: Colors.black,
                                                        ),
                                                        Text_Widget(
                                                          text:
                                                          '${accessoriesItem.plans == "Sale" ? accessoriesItem.price * accessoriesItem.quantity : 0} AED',
                                                          fontSize: font12h,
                                                          fontweight: wt400,
                                                          color: Colors.black,
                                                        ),
                                                      ],
                                                    ),
                                                  );
                                                },
                                              ),

                                            // ✅ Expanded section
                                            if (item.isExpanded) ...[
                                              const SizedBox(height: 10),
                                              const Divider(thickness: 0.5, color: Colors.grey),
                                              Row(
                                                children: [
                                                  Image.asset("assets/images/user 2.png", scale: 3),
                                                  const SizedBox(width: 5),
                                                  Text_Widget(
                                                    text: item.customerName,
                                                    fontSize: font12,
                                                    color: Colors.black,
                                                  ),
                                                ],
                                              ),
                                              sizedBoxHT5,
                                              Row(
                                                children: [
                                                  const Icon(Icons.call_outlined, size: 18),
                                                  const SizedBox(width: 5),
                                                  Text_Widget(
                                                    text: item.customerPhone,
                                                    fontSize: font12,
                                                    color: Colors.black,
                                                  ),
                                                ],
                                              ),
                                              sizedBoxHT5,
                                              Row(
                                                children: [
                                                  Image.asset(
                                                      "assets/images/corporate_fare.png",
                                                      scale: 3),
                                                  const SizedBox(width: 5),
                                                  Text_Widget(
                                                    text:
                                                    "${item.buildingName} - ${item.buildingNumber}",
                                                    fontSize: font12,
                                                    color: Colors.black,
                                                  ),
                                                ],
                                              ),
                                              sizedBoxHT5,
                                              Row(
                                                children: [
                                                  Row(
                                                    children: [
                                                      Image.asset(
                                                          "assets/images/Frame 15893.png",
                                                          scale: 4),
                                                      const SizedBox(width: 5),
                                                      Text_Widget(
                                                        text: item.route,
                                                        fontSize: font12,
                                                        color: Colors.black,
                                                      ),
                                                    ],
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Row(
                                                    children: [
                                                      Image.asset("assets/images/iconservice.png",
                                                          scale: 4),
                                                      const SizedBox(width: 5),
                                                      Text_Widget(
                                                        text: item.floor,
                                                        fontSize: font12,
                                                        color: Colors.black,
                                                      ),
                                                    ],
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Row(
                                                    children: [
                                                      Image.asset("assets/images/bed.png", scale: 4),
                                                      const SizedBox(width: 5),
                                                      Text_Widget(
                                                        text: item.roomNumber.isNotEmpty
                                                            ? item.roomNumber
                                                            : "",
                                                        fontSize: font12,
                                                        color: Colors.black,
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                              sizedBoxHT16,
                                              Consumer<ServiceAgreementProviderForSalesMan>(
                                                builder:
                                                    (context54, serviceProvider, child) {
                                                  return serviceProvider.isGeneratePdf
                                                      ? const SizedBox(
                                                    height: 18,
                                                    width: 18,
                                                    child: CircularProgressIndicator(
                                                        color: blue2C3F),
                                                  )
                                                      : InkWell(
                                                    onTap: () async {
                                                      serviceProvider.isLoadingPdf(true);
                                                      await ServiceAgreementsPdfExportInDb
                                                          .shareServiceAgreementPdf(
                                                        agreementType: item.agreementType
                                                            .isNotEmpty
                                                            ? item.agreementType[0] +
                                                            item.agreementType
                                                                .substring(1)
                                                                .toLowerCase()
                                                            : "",
                                                        customerData: item,
                                                        serviceProvider: serviceProvider,
                                                        totalAmount: item.totalPrice,
                                                        userPhone: '',
                                                        context: context,
                                                      );
                                                    },
                                                    child: Container(
                                                      height: height / 19,
                                                      decoration: BoxDecoration(
                                                        color: Colors.white,
                                                        borderRadius:
                                                        BorderRadius.circular(10),
                                                        border: Border.all(
                                                            color: Colors.black,
                                                            width: 0.5),
                                                      ),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                        MainAxisAlignment.center,
                                                        children: [
                                                          Image.asset(
                                                              "assets/images/export.png",
                                                              scale: 3),
                                                          const SizedBox(width: 7),
                                                          Text_Widget(
                                                            text: "Share Agreement",
                                                            fontSize: 13,
                                                            fontweight: wt500,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  );
                                                },
                                              ),
                                            ],
                                          ],
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget getContentForSelectedCategoryDriver(String category) {
    switch (category) {
      case "New":
        return newListSalesMen();
      case "Extra":
        return extraListSalesMen();
      case "Return":
        return returnListSalesMen();
      case "Lost":
        return lostListSalesMen();
      case "Cancel":
        return cancelListSalesMen();
      default:
        return newListSalesMen();
    }
  }

}






class ServiceScreenTabbarCustomer extends StatefulWidget {
  final Function(String) onCategorySelected;
  final int ServiceNew;
  final int SerivceExtra;
  final int ServiceReturn;
  final int ServiceLost;
  final int ServiceCancel;

  const ServiceScreenTabbarCustomer(
      {super.key,
        required this.onCategorySelected,
        required this.ServiceNew,
        required this.SerivceExtra,
        required this.ServiceReturn,
        required this.ServiceLost,
        required this.ServiceCancel});

  @override
  State<ServiceScreenTabbarCustomer> createState() => _ServiceScreenTabbarCustomerState();
}

class _ServiceScreenTabbarCustomerState extends State<ServiceScreenTabbarCustomer> {
  String selectedCategory = "New";

  void selectCategory(String category) {
    setState(() {
      selectedCategory = category;
    });
    widget.onCategorySelected(category);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isWeb=width>600;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      height: isWeb?55:45,
      decoration: BoxDecoration(
        border: Border.all(color: whiteE6E6),
        borderRadius: BorderRadius.circular(10.91),
        color: whiteFFFF,
      ),
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            InkWell(
              onTap: () => selectCategory("New"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: isWeb?37:27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "New"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                      children: [
                        Text_Widget(
                          text: "New",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: selectedCategory == "New"
                              ? Colors.white
                              : Colors.black,
                        ),
                        Visibility(
                          visible:
                          selectedCategory == "New" && widget.ServiceNew > 0,
                          child: Row(
                            children: [
                              sizedBoxWT10,
                              Container(
                                height:isWeb?30: 20,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                    color: const Color.fromARGB(29, 255, 255, 255),
                                    borderRadius: BorderRadius.circular(10)),
                                child: Center(
                                  child: Text_Widget(
                                    text: widget.ServiceNew.toString(),
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: selectedCategory == "New"
                                        ? Colors
                                        .white // Change to your desired selected text color
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )),
              ),
            ),
            sizedBoxWT10,
            InkWell(
              onTap: () => selectCategory("Extra"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: isWeb?37:27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "Extra"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                      children: [
                        Text_Widget(
                          text: "Extra",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: selectedCategory == "Extra"
                              ? Colors
                              .white // Change to your desired selected text color
                              : Colors.black,
                        ),
                        Visibility(
                          visible: selectedCategory == "Extra" &&
                              widget.SerivceExtra > 0,
                          child: Row(
                            children: [
                              sizedBoxWT10,
                              Container(
                                height:isWeb?30: 20,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                    color: const Color.fromARGB(29, 255, 255, 255),
                                    borderRadius: BorderRadius.circular(10)),
                                child: Center(
                                  child: Text_Widget(
                                    text: widget.SerivceExtra.toString(),
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: selectedCategory == "Extra"
                                        ? Colors
                                        .white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )),
              ),
            ),
            sizedBoxWT10,
            InkWell(
              onTap: () => selectCategory("Return"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: isWeb?37:27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "Return"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                      children: [
                        Text_Widget(
                          text: "Return",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: selectedCategory == "Return"
                              ? Colors
                              .white // Change to your desired selected text color
                              : Colors.black,
                        ),
                        Visibility(
                          visible: selectedCategory == "Return" &&
                              widget.ServiceReturn > 0,
                          child: Row(
                            children: [
                              sizedBoxWT10,
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                    color: const Color.fromARGB(29, 255, 255, 255),
                                    borderRadius: BorderRadius.circular(10)),
                                child: Center(
                                  child: Text_Widget(
                                    text: widget.ServiceReturn.toString(),
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: selectedCategory == "Return"
                                        ? Colors
                                        .white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )),
              ),
            ),
            sizedBoxWT10,
            InkWell(
              onTap: () => selectCategory("Lost"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height: isWeb?37:27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "Lost"
                      ? blue3F9D // Change to your desired selected background color
                      : greyF3F3,
                ),
                child: Center(
                    child: Row(
                      children: [
                        Text_Widget(
                          text: "Lost",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: selectedCategory == "Lost"
                              ? Colors
                              .white // Change to your desired selected text color
                              : Colors.black,
                        ),
                        Visibility(
                          visible:
                          selectedCategory == "Lost" && widget.ServiceLost > 0,
                          child: Row(
                            children: [
                              sizedBoxWT10,
                              Container(
                                height: isWeb?30:20,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                    color: const Color.fromARGB(29, 255, 255, 255),
                                    borderRadius: BorderRadius.circular(10)),
                                child: Center(
                                  child: Text_Widget(
                                    text: widget.ServiceLost.toString(),
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: selectedCategory == "Lost"
                                        ? Colors
                                        .white // Change to your desired selected text color
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )),
              ),
            ),
            sizedBoxWT10,
            InkWell(
              onTap: () => selectCategory("Cancel"),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                height:isWeb?37: 27,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                  color: selectedCategory == "Cancel" ? blue3F9D : greyF3F3,
                ),
                child: Center(
                    child: Row(
                      children: [
                        Text_Widget(
                          text: "Cancel",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: selectedCategory == "Cancel"
                              ? Colors.white
                              : Colors.black,
                        ),
                        Visibility(
                          visible: selectedCategory == "Cancel" &&
                              widget.ServiceCancel > 0,
                          child: Row(
                            children: [
                              sizedBoxWT10,
                              Container(
                                height:isWeb?30: 20,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                ),
                                decoration: BoxDecoration(
                                    color: const Color.fromARGB(29, 255, 255, 255),
                                    borderRadius: BorderRadius.circular(10)),
                                child: Center(
                                  child: Text_Widget(
                                    text: widget.ServiceCancel.toString(),
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: selectedCategory == "Cancel"
                                        ? Colors
                                        .white // Change to your desired selected text color
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    )),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
