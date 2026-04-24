import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Sales%20Executive/widgets/pdfScreenForSE.dart';
import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Providers/MainProvider.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/buttonWidgets/basicButton_Widget.dart';
import '../../Widgets/calendarWidgets/leftCalendarTextfield_Widget.dart';
import '../../Widgets/calendarWidgets/rightCalendarTextfield_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
import '../Driver/Widgets/calenderNew.dart';
import '../Salesman/controllers/customerDetailScreenController.dart';
import '../Salesman/views/customerScreen/views/PhoneOrderFroCustomer/ServiceAgreementForCustomerDetails/ServiceAgreementForCustomerDetails.dart';
import '../Salesman/views/customerScreen/views/PhoneOrderFroCustomer/ServiceAgreementForCustomerDetails/Widgets/CancelListSalesMen.dart';
import '../Salesman/views/customerScreen/views/PhoneOrderFroCustomer/ServiceAgreementForCustomerDetails/Widgets/ExtraListSalesMen.dart';
import '../Salesman/views/customerScreen/views/PhoneOrderFroCustomer/ServiceAgreementForCustomerDetails/Widgets/LostListSalesMen.dart';
import '../Salesman/views/customerScreen/views/PhoneOrderFroCustomer/ServiceAgreementForCustomerDetails/Widgets/NewListSalesMen.dart';
import '../Salesman/views/customerScreen/views/PhoneOrderFroCustomer/ServiceAgreementForCustomerDetails/Widgets/RetrunListSalesMen.dart';
import 'controller/serviceAgreementControllerForSE.dart';


class ServiceAgreementsScreen extends StatelessWidget {
  String customerId;

  ServiceAgreementsScreen({super.key, required this.customerId});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery
        .of(context)
        .size
        .height;
    return Consumer<CustomerDetailsProvider>(
        builder: (context58, categoryProvider, child) {
          return Scaffold(
            backgroundColor: whiteF7F7,
            appBar: Appbar_Widget(
              title: 'Service Agreements',
              onBackPressed: () => Navigator.pop(context),
              height: MediaQuery
                  .of(context)
                  .size
                  .height / 12.7,
            ),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
                child: Column(
                  children: [
                    Consumer<ServiceAgreementProviderForSE>(
                        builder: (context58, serviceProvider, child) {
                          return ServiceScreenTabbarCustomerSE(
                            onCategorySelected: (category) {
                              categoryProvider.setSelectedCategory(category);
                              serviceProvider.fetchServiceAgreementsForCustomer(
                                  customerId, category.toUpperCase());
                              // serviceProvider.fetchServiceAgreementsForCustomer(customerData.customerId,category.toUpperCase());
                            },
                            ServiceNew: serviceProvider
                                .serviceAgreementsForCustomerList.length,
                            SerivceExtra: serviceProvider
                                .serviceAgreementsForCustomerList.length,
                            ServiceReturn: serviceProvider
                                .serviceAgreementsForCustomerList.length,
                            ServiceLost: serviceProvider
                                .serviceAgreementsForCustomerList.length,
                            ServiceCancel: serviceProvider
                                .serviceAgreementsForCustomerList.length,
                          );
                        }
                    ),
                    const SizedBox(
                      height: 15,
                    ),
              
                    // categoryProvider.selectedCategory
                    Consumer<ServiceAgreementProviderForSE>(
                        builder: (context57, provider, child) {
                          return provider.serviceAgreementsForCustomerList
                              .isNotEmpty ?
                          Expanded(
                            child: ListView.builder(
                                itemCount: provider.serviceAgreementsForCustomerList
                                    .length,
                                shrinkWrap: true,
                                // physics: const
                                itemBuilder: (context58, index) {
                                  var item = provider
                                      .serviceAgreementsForCustomerList[index];
                                  return InkWell(
                                    onTap: () {
                                      provider.toggleForCustomer(index);
                                    },
                                    child: AnimatedContainer(
                                      duration: const Duration(milliseconds: 300),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                        vertical: 10,
                                      ),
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
                                        crossAxisAlignment: CrossAxisAlignment
                                            .start,
                                        children: [
                                          item.fiveGallonBottle.deposit != 0 ? Row(
                                            mainAxisAlignment: MainAxisAlignment
                                                .spaceBetween,
                                            children: [
                                              Text_Widget(
                                                  text: "Five Gallon - Deposit (${item
                                                      .fiveGallonBottle.deposit})",
                                                  fontSize: font12h,
                                                  fontweight: wt400,
                                                  color: Colors.black),
                                              Text_Widget(
                                                  text: "${item.fiveGallonBottle
                                                      .deposit *
                                                      item.fiveGallonBottle
                                                          .depositPrice} AED",
                                                  fontSize: font12h,
                                                  fontweight: wt400,
                                                  color: Colors.black),
                                            ],
                                          ) : const SizedBox.shrink(),
                                          item.fiveGallonBottle.facility != 0
                                              ? Padding(
                                            padding: const EdgeInsets.only(top: 5),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment
                                                  .spaceBetween,
                                              children: [
                                                Text_Widget(
                                                    text: "Five Gallon - Facility (${item
                                                        .fiveGallonBottle
                                                        .facility})",
                                                    fontSize: font12h,
                                                    fontweight: wt400,
                                                    color: Colors.black),
                                                Text_Widget(
                                                    text: item.agreementType ==
                                                        "LOST"
                                                        ? item.fiveGallonBottle
                                                        .depositPrice.toString()
                                                        : "0 AED",
                                                    fontSize: font12h,
                                                    fontweight: wt400,
                                                    color: Colors.black),
                                              ],
                                            ),
                                          )
                                              : const SizedBox.shrink(),
                                          item.products.values
                                              .where((e) =>
                                          e.productCategory == "Pet Bottles")
                                              .toList()
                                              .isNotEmpty ?
                                          Padding(
                                            padding: const EdgeInsets.only(top: 5),
                                            child: ListView.builder(
                                                itemCount: item.products.values
                                                    .where((e) =>
                                                e.productCategory == "Pet Bottles")
                                                    .toList()
                                                    .length,
                                                physics: const NeverScrollableScrollPhysics(),
                                                shrinkWrap: true,
                                                itemBuilder: (BuildContext context5,
                                                    int index) {
                                                  var productItem = item.products
                                                      .values.where((e) =>
                                                  e.productCategory ==
                                                      "Pet Bottles")
                                                      .toList()[index];
                                                  return Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(vertical: 2),
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment
                                                          .spaceBetween,
                                                      children: [
                                                        Text_Widget(
                                                            text: '${productItem
                                                                .productName}(${productItem
                                                                .quantity})',
                                                            fontSize: font12h,
                                                            fontweight: wt400,
                                                            color: Colors.black
                                                        ),
                                                        Text_Widget(
                                                            text: '${productItem
                                                                .customerPrice * productItem
                                                                .quantity} AED',
                                                            fontSize: font12h,
                                                            fontweight: wt400,
                                                            color: Colors.black
                                                        )
                                                      ],
                                                    ),
                                                  );
                                                }),
                                          ) : const SizedBox.shrink(),
                                          item.products.values
                                              .where((e) =>
                                          e.productCategory == "Accessories")
                                              .toList()
                                              .isNotEmpty ?
                                          ListView.builder(
                                              itemCount: item.products.values
                                                  .where((e) =>
                                              e.productCategory == "Accessories")
                                                  .toList()
                                                  .length,
                                              physics: const NeverScrollableScrollPhysics(),
                                              shrinkWrap: true,
                                              itemBuilder: (BuildContext context5,
                                                  int index) {
                                                var accessoriesItem = item.products
                                                    .values.where((e) =>
                                                e.productCategory == "Accessories")
                                                    .toList()[index];
                                                return Padding(
                                                  padding: const EdgeInsets.only(
                                                      top: 5),
                                                  child: Row(
                                                    mainAxisAlignment: MainAxisAlignment
                                                        .spaceBetween,
                                                    children: [
                                                      Text_Widget(
                                                          text: '${accessoriesItem
                                                              .productName} - ${accessoriesItem
                                                              .plans}(${accessoriesItem
                                                              .quantity})',
                                                          fontSize: font12h,
                                                          fontweight: wt400,
                                                          color: Colors.black
                                                      ),
                                                      Text_Widget(
                                                          text: '${accessoriesItem
                                                              .plans == "Sale"
                                                              ? accessoriesItem
                                                              .customerPrice *
                                                              accessoriesItem
                                                                  .quantity
                                                              : 0} AED',
                                                          fontSize: font12h,
                                                          fontweight: wt400,
                                                          color: Colors.black
                                                      )
                                                    ],
                                                  ),
                                                );
                                              }) : const SizedBox.shrink(),
                                          // Expanded content
                                          if (item.isExpanded)
                                            Column(
                                              children: [
                                                sizedBoxHT10,
                                                const Divider(
                                                  color: Colors.grey,
                                                  endIndent: 3,
                                                  indent: 3,
                                                  thickness: 0.5,
                                                ),
                                                Row(
                                                  children: [
                                                    Image.asset(
                                                      "assets/images/user 2.png",
                                                      scale: 3,
                                                    ),
                                                    const SizedBox(
                                                      width: 5,
                                                    ),
                                                    Text_Widget(
                                                      text: item.customerName,
                                                      fontSize: font12,
                                                      color: Colors.black,
                                                    )
                                                  ],
                                                ),
                                                sizedBoxHT5,
                                                Row(
                                                  children: [
                                                    const Icon(
                                                      Icons.call_outlined,
                                                      size: 18,
                                                    ),
                                                    const SizedBox(
                                                      width: 5,
                                                    ),
                                                    Text_Widget(
                                                      text: item.customerPhone,
                                                      fontSize: font12,
                                                      color: Colors.black,
                                                    )
                                                  ],
                                                ),
                                                sizedBoxHT5,
                                                Row(
                                                  children: [
                                                    Image.asset(
                                                      "assets/images/corporate_fare.png",
                                                      scale: 3,
                                                    ),
                                                    const SizedBox(
                                                      width: 5,
                                                    ),
                                                    Text_Widget(
                                                      text: "${item
                                                          .buildingName} - ${item
                                                          .buildingNumber}",
                                                      fontSize: font12,
                                                      color: Colors.black,
                                                      fontweight: wt400,
                                                    )
                                                  ],
                                                ),
                                                sizedBoxHT5,
                                                Row(
                                                  children: [
                                                    Row(
                                                      children: [
                                                        Image.asset(
                                                          "assets/images/Frame 15893.png",
                                                          scale: 4,
                                                        ),
                                                        const SizedBox(
                                                          width: 5,
                                                        ),
                                                        Text_Widget(
                                                          text: item.route,
                                                          fontSize: font12,
                                                          color: Colors.black,
                                                          fontweight: wt400,
                                                        )
                                                      ],
                                                    ),
                                                    const SizedBox(
                                                      width: 10,
                                                    ),
                                                    Row(
                                                      children: [
                                                        Image.asset(
                                                          "assets/images/iconservice.png",
                                                          scale: 4,
                                                        ),
                                                        const SizedBox(
                                                          width: 5,
                                                        ),
                                                        Text_Widget(
                                                          text: item.floor,
                                                          fontSize: font12,
                                                          color: Colors.black,
                                                          fontweight: wt400,
                                                        )
                                                      ],
                                                    ),
                                                    const SizedBox(
                                                      width: 10,
                                                    ),
                                                    Row(
                                                      children: [
                                                        Image.asset(
                                                          "assets/images/bed.png",
                                                          scale: 4,
                                                        ),
                                                        const SizedBox(
                                                          width: 5,
                                                        ),
                                                        Text_Widget(
                                                          text: item.roomNumber
                                                              .isNotEmpty ? item
                                                              .roomNumber : "",
                                                          fontSize: font12,
                                                          color: Colors.black,
                                                          fontweight: wt400,
                                                        )
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                                sizedBoxHT16,
                                                Consumer<
                                                    ServiceAgreementProviderForSE>(
                                                    builder: (context54,
                                                        serviceProvider, child) {
                                                      return serviceProvider
                                                          .isGeneratePdf
                                                          ? const SizedBox(
                                                          height: 18,
                                                          width: 18,
                                                          child: CircularProgressIndicator(
                                                            color: blue2C3F,))
                                                          :
                                                      InkWell(
                                                        onTap: () async {
                                                          serviceProvider
                                                              .isLoadingPdf(true);
                                                          await ServiceAgreementsPdfExportInDbforSE
                                                              .shareServiceAgreementPdf(
                                                              agreementType: item
                                                                  .agreementType
                                                                  .isNotEmpty
                                                                  ? item
                                                                  .agreementType[0] +
                                                                  item.agreementType
                                                                      .substring(1)
                                                                      .toLowerCase()
                                                                  : "",
                                                              customerData: item,
                                                              serviceProvider: serviceProvider,
                                                              totalAmount: item
                                                                  .totalPrice,
                                                              userPhone: '',
                                                              context: context, agreementID: item.agreementID
                                                          );
                                                        },
                                                        child: Container(
                                                          height: height / 19,
                                                          decoration: BoxDecoration(
                                                            color: Colors.white,
                                                            borderRadius: BorderRadius
                                                                .circular(10),
                                                            border: Border.all(
                                                                color: Colors.black,
                                                                width: 0.5),
                                                          ),
                                                          child: Row(
                                                            mainAxisAlignment: MainAxisAlignment
                                                                .center,
                                                            children: [
                                                              Image.asset(
                                                                "assets/images/export.png",
                                                                scale: 3,
                                                              ),
                                                              const SizedBox(
                                                                width: 7,
                                                              ),
                                                              Text_Widget(
                                                                text: "Service Agreement",
                                                                fontSize: 13,
                                                                fontweight: wt500,
                                                              )
                                                            ],
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                )
                                              ],
                                            ),
                                          sizedBoxHT10,
                                          // InkWell(
                                          //   onTap: () {
                                          //     value.toggle();
                                          //   },
                                          //   child: Container(
                                          //       margin: EdgeInsets.only(top: 8),
                                          //       padding: const EdgeInsets.all(4),
                                          //       width: width / 1.2,
                                          //       alignment: Alignment.center,
                                          //       decoration: BoxDecoration(
                                          //         borderRadius: BorderRadius.circular(16),
                                          //         color: whitebar,
                                          //       ),
                                          //       child: Text_Widget(
                                          //         text: value.isExpanded
                                          //             ? 'Show Less'
                                          //             : 'Show More',
                                          //         fontSize: font9,
                                          //         color: Colors.black,
                                          //         fontweight: wt500,
                                          //       )),
                                          // ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                          )
                              : Container(
                            height: height / 2,
                            alignment: Alignment.center,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text_Widget(text: "No Agreements Found!",
                                  fontSize: 13,
                                  fontweight: FontWeight.w500,),
                                sizedBoxHT5,
                                // const Text_Widget(text: "You haven't completed any orders yet.", fontSize: 11,fontweight: FontWeight.w400,color: grey5454,),
                                sizedBoxHT15,
                              ],
                            ),
                          );
                        }),
                  ],
                ),
              ),
            ),


          );
        }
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
  class ServiceScreenTabbarCustomerSE extends StatefulWidget {
  final Function(String) onCategorySelected;
  final int ServiceNew;
  final int SerivceExtra;
  final int ServiceReturn;
  final int ServiceLost;
  final int ServiceCancel;

  const ServiceScreenTabbarCustomerSE(
  {super.key,
  required this.onCategorySelected,
  required this.ServiceNew,
  required this.SerivceExtra,
  required this.ServiceReturn,
  required this.ServiceLost,
  required this.ServiceCancel});

  @override
  State<ServiceScreenTabbarCustomerSE> createState() => _ServiceScreenTabbarCustomerSEState();
  }

  class _ServiceScreenTabbarCustomerSEState extends State<ServiceScreenTabbarCustomerSE> {
  String selectedCategory = "New";

  void selectCategory(String category) {
  setState(() {
  selectedCategory = category;
  });
  widget.onCategorySelected(category);
  }

  @override
  Widget build(BuildContext context) {
  return Container(
  padding: EdgeInsets.symmetric(horizontal: 10),
  height: 45,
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
  height: 27,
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
  height: 20,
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
  height: 27,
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
  height: 20,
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
  height: 27,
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
  height: 27,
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
  height: 20,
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
  height: 27,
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
  height: 20,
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
