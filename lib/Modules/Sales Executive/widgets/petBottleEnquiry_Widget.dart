import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../Constants/my_functions.dart';
import '../../../Services/PrefsHelper.dart';
import '../views/homeScreen/view/AddEnquiryScreen/petBottleSelectionDialog.dart';

class PetBottleEnquiry_Widget extends StatelessWidget {
  const PetBottleEnquiry_Widget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesExecutiveProvider>(
      builder: (context1, provider, child) {
        if (!provider.isPetBottleCustomer) return const SizedBox.shrink();

        var selectedProducts = provider.petBottleList
            .where((product) => product.isSelected)
            .toList();

        return Column(
          children: [
            if (selectedProducts.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: selectedProducts.length,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      var item = selectedProducts[index];
                      bool newProduct = item.approvalStatus != "APPROVED" &&
                          item.approvalStatus != "REJECTED";
                      return Padding(
                        key: ValueKey('pet_item_${item.productId}'),
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 13),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text_Widget(
                                      text: item.productName,
                                      fontSize: font15,
                                      fontweight: wt500,
                                      color: blue3F9D,
                                    ),
                                  ),
                                  IconButton(
                                      onPressed: () {
                                        if (newProduct) {
                                          provider.unselectPetBottles(
                                              item.productName);
                                          provider.calculateOrderTotal(context);
                                          provider.clearPaymentSelections();
                                        }
                                      },
                                      icon: Icon(
                                        Icons.close,
                                        color: newProduct ? cl000000 : grey9F9F,
                                      ))
                                ],
                              ),
                              sizedBoxHT5,
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                            text: "Required Bottles",
                                            fontSize: font13,
                                            fontweight: wt400,
                                            color: grey5454),
                                        const SizedBox(height: 5),
                                        Container(
                                          key: ValueKey(
                                              'petbottle_${item.productId}'),
                                          height: 46,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                                color: Colors.grey.shade300),
                                            borderRadius:
                                                BorderRadius.circular(15),
                                          ),
                                          child: TextFormField(
                                            readOnly: !newProduct,
                                            key: ValueKey(
                                                'field_petbottle_${item.productId}'),
                                            // initialValue:item.salesCount.toString(),
                                            controller: item.salesCountController,
                                            textAlign: TextAlign.center,
                                            keyboardType: TextInputType.number,
                                            inputFormatters: [
                                              FilteringTextInputFormatter
                                                  .digitsOnly
                                            ],
                                            style: GoogleFonts.poppins(
                                              color: newProduct ? cl000000 : grey9F9F
                                            ),
                                            decoration: const InputDecoration(
                                              isDense: true,
                                              contentPadding: EdgeInsets.zero,
                                              border: InputBorder.none,
                                            ),
                                            onChanged: (value) async {
                                              print("sasasa");
                                              int? c = int.tryParse(value);
                                              if (c != null) {
                                                final selectedId = await PrefsHelper.getSelectedId();
                                                int stock = await provider.checkPetBottleStock(item.productId, selectedId);

                                                int currentFoc = int.tryParse(item.focController.text) ?? 0;
                                                int totalUsed = c + currentFoc;

                                                if (totalUsed > stock) {
                                                  showWarningSnackBar(context, '⚠️ Only ${stock - currentFoc} bottles available');
                                                  item.salesCountController.text = item.salesCount.toString();
                                                  item.salesCountController.selection = TextSelection.collapsed(
                                                      offset: item.salesCountController.text.length);
                                                  return;
                                                }


                                                item.salesCount = c;
                                                provider.validateAndSetPetBottleSalesCount(context, item, c);
                                              }
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 15),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                            text: "Bottle Price (AED)",
                                            fontSize: font13,
                                            fontweight: wt400,
                                            color: grey5454),
                                        const SizedBox(height: 5),
                                        Container(
                                          height: 46,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                                color: Colors.grey.shade300),
                                            borderRadius:
                                                BorderRadius.circular(15),
                                          ),
                                          child: TextFormField(
                                            readOnly: !newProduct,
                                            key: ValueKey(
                                                'field_petbottle_price_${item.productId}'),
                                            controller: item.priceController,
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.poppins(
                                                color: newProduct ? cl000000 : grey9F9F
                                            ),
                                            inputFormatters: [
                                              FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
                                            ],
                                            keyboardType: const TextInputType
                                                .numberWithOptions(
                                                decimal: true),
                                            decoration: const InputDecoration(
                                              isDense: true,
                                              contentPadding: EdgeInsets.zero,
                                              border: InputBorder.none,
                                            ),
                                            onChanged: (value) {
                                                provider.validateAndSetPetBottlePrice(context, item, value);

                                              // double? p =
                                              //     double.tryParse(value);
                                              // if (p != null) {
                                              //   item.price = p;
                                              //   provider.calculateOrderTotalDebounced(
                                              //       context);
                                              // }
                                              //
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                             if(item.focApprovalStatus !='APPROVED' && item.focApprovalStatus !='REJECTED') Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                      text: "Foc",
                                      fontSize: font13,
                                      fontweight: wt400,
                                      color: grey5454),
                                  const SizedBox(height: 5),
                                  Container(
                                    height: 46,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                          color: Colors.grey.shade300),
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    child: TextFormField(
                                      key: ValueKey(
                                          'field_petbottle_foc_${item.productId}'),
                                      controller: item.focController,
                                      textAlign: TextAlign.center,
                                      keyboardType: TextInputType.number,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly
                                      ],
                                      decoration: const InputDecoration(
                                        isDense: true,
                                        contentPadding: EdgeInsets.zero,
                                        border: InputBorder.none,
                                      ),
                                      onChanged: (value) async {
                                        int? f = int.tryParse(value);
                                        if (f != null) {
                                          final selectedId = await PrefsHelper.getSelectedId();
                                          int stock = await provider.checkPetBottleStock(item.productId, selectedId);

                                          int totalUsed = item.salesCount + f;
                                          if (totalUsed > stock) {
                                            showWarningSnackBar(context, '⚠️ Only ${stock - item.salesCount} FOC available');
                                            item.focController.text = '';
                                            return;
                                          }

                                          provider.validateAndSetPetBottleFoc(item, value);
                                        }
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              sizedBoxHT5,
                            ],
                          ),
                        ),
                      );
                    }),
              ),
            SizedBox(
              width: double.infinity,
              child: Consumer<SalesExecutiveProvider>(
                  builder: (context, saleExPro, _) {
                return PrimaryButton_Widget(
                  text: 'Add Product',
                  onPressed: () {
                    showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (BuildContext context) {
                          return const Dialog(
                              insetPadding: EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 40),
                              backgroundColor: Colors.transparent,
                              child: PetBottleSelectionDialog());
                        });
                  },
                  width: double.infinity,
                  backgroundColor: blueF3FF,
                  textColor: blue3F9D,
                );
              }),
            ),
          ],
        );
      },
    );
  }
}
class PetBottleEnquiry_Widget_New extends StatelessWidget {
  const PetBottleEnquiry_Widget_New({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesExecutiveProvider>(
      builder: (context1, provider, child) {
        // if (!provider.isPetBottleCustomer) return const SizedBox.shrink();

        var selectedProducts = provider.petBottleList
            .where((product) => product.isSelected)
            .toList();

        return Column(
          children: [
            if (selectedProducts.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 5),
                child: ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: selectedProducts.length,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      var item = selectedProducts[index];
                      bool newProduct = item.approvalStatus != "APPROVED" &&
                          item.approvalStatus != "REJECTED";
                      return Padding(
                        key: ValueKey('pet_item_${item.productId}'),
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 13),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text_Widget(
                                      text: item.productName,
                                      fontSize: font15,
                                      fontweight: wt500,
                                      color: blue3F9D,
                                    ),
                                  ),
                                  IconButton(
                                      onPressed: () {
                                        if (newProduct) {
                                          provider.unselectPetBottles(
                                              item.productName);
                                          provider.calculateOrderTotal(context);
                                          provider.clearPaymentSelections();
                                        }
                                      },
                                      icon: Icon(
                                        Icons.close,
                                        color: newProduct ? cl000000 : grey9F9F,
                                      ))
                                ],
                              ),
                              sizedBoxHT5,
                              Row(
                                children: [
                                  // Expanded(
                                  //   child: Column(
                                  //     crossAxisAlignment:
                                  //         CrossAxisAlignment.start,
                                  //     children: [
                                  //       Text_Widget(
                                  //           text: "Required Bottles",
                                  //           fontSize: font13,
                                  //           fontweight: wt400,
                                  //           color: grey5454),
                                  //       const SizedBox(height: 5),
                                  //       Container(
                                  //         key: ValueKey(
                                  //             'petbottle_${item.productId}'),
                                  //         height: 46,
                                  //         alignment: Alignment.center,
                                  //         decoration: BoxDecoration(
                                  //           border: Border.all(
                                  //               color: Colors.grey.shade300),
                                  //           borderRadius:
                                  //               BorderRadius.circular(15),
                                  //         ),
                                  //         child: TextFormField(
                                  //           readOnly: !newProduct,
                                  //           key: ValueKey(
                                  //               'field_petbottle_${item.productId}'),
                                  //           // initialValue:item.salesCount.toString(),
                                  //           controller: item.salesCountController,
                                  //           textAlign: TextAlign.center,
                                  //           keyboardType: TextInputType.number,
                                  //           inputFormatters: [
                                  //             FilteringTextInputFormatter
                                  //                 .digitsOnly
                                  //           ],
                                  //           style: GoogleFonts.poppins(
                                  //             color: newProduct ? cl000000 : grey9F9F
                                  //           ),
                                  //           decoration: const InputDecoration(
                                  //             isDense: true,
                                  //             contentPadding: EdgeInsets.zero,
                                  //             border: InputBorder.none,
                                  //           ),
                                  //           onChanged: (value) async {
                                  //             print("sasasa");
                                  //             int? c = int.tryParse(value);
                                  //             if (c != null) {
                                  //               final selectedId = await PrefsHelper.getSelectedId();
                                  //               int stock = await provider.checkPetBottleStock(item.productId, selectedId);
                                  //
                                  //               int currentFoc = int.tryParse(item.focController.text) ?? 0;
                                  //               int totalUsed = c + currentFoc;
                                  //
                                  //               if (totalUsed > stock) {
                                  //                 showWarningSnackBar(context, '⚠️ Only ${stock - currentFoc} bottles available');
                                  //                 item.salesCountController.text = item.salesCount.toString();
                                  //                 item.salesCountController.selection = TextSelection.collapsed(
                                  //                     offset: item.salesCountController.text.length);
                                  //                 return;
                                  //               }
                                  //
                                  //
                                  //               item.salesCount = c;
                                  //               provider.validateAndSetPetBottleSalesCount(context, item, c);
                                  //             }
                                  //           },
                                  //         ),
                                  //       ),
                                  //     ],
                                  //   ),
                                  // ),
                                  const SizedBox(width: 15),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                            text: "Bottle Price (AED)",
                                            fontSize: font13,
                                            fontweight: wt400,
                                            color: grey5454),
                                        const SizedBox(height: 5),
                                        Container(
                                          height: 46,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                                color: Colors.grey.shade300),
                                            borderRadius:
                                                BorderRadius.circular(15),
                                          ),
                                          child: TextFormField(
                                            readOnly: !newProduct,
                                            key: ValueKey(
                                                'field_petbottle_price_${item.productId}'),
                                            controller: item.priceController,
                                            textAlign: TextAlign.center,
                                            style: GoogleFonts.poppins(
                                                color: newProduct ? cl000000 : grey9F9F
                                            ),
                                            inputFormatters: [
                                              FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
                                            ],
                                            keyboardType: const TextInputType
                                                .numberWithOptions(
                                                decimal: true),
                                            decoration: const InputDecoration(
                                              isDense: true,
                                              contentPadding: EdgeInsets.zero,
                                              border: InputBorder.none,
                                            ),
                                            onChanged: (value) {
                                                provider.validateAndSetPetBottlePrice(context, item, value);

                                              // double? p =
                                              //     double.tryParse(value);
                                              // if (p != null) {
                                              //   item.price = p;
                                              //   provider.calculateOrderTotalDebounced(
                                              //       context);
                                              // }
                                              //
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                             //  const SizedBox(height: 10),
                             // if(item.focApprovalStatus !='APPROVED' && item.focApprovalStatus !='REJECTED') Column(
                             //    crossAxisAlignment: CrossAxisAlignment.start,
                             //    children: [
                             //      Text_Widget(
                             //          text: "Foc",
                             //          fontSize: font13,
                             //          fontweight: wt400,
                             //          color: grey5454),
                             //      const SizedBox(height: 5),
                             //      Container(
                             //        height: 46,
                             //        alignment: Alignment.center,
                             //        decoration: BoxDecoration(
                             //          border: Border.all(
                             //              color: Colors.grey.shade300),
                             //          borderRadius: BorderRadius.circular(15),
                             //        ),
                             //        child: TextFormField(
                             //          key: ValueKey(
                             //              'field_petbottle_foc_${item.productId}'),
                             //          controller: item.focController,
                             //          textAlign: TextAlign.center,
                             //          keyboardType: TextInputType.number,
                             //          inputFormatters: [
                             //            FilteringTextInputFormatter.digitsOnly
                             //          ],
                             //          decoration: const InputDecoration(
                             //            isDense: true,
                             //            contentPadding: EdgeInsets.zero,
                             //            border: InputBorder.none,
                             //          ),
                             //          onChanged: (value) async {
                             //            int? f = int.tryParse(value);
                             //            if (f != null) {
                             //              final selectedId = await PrefsHelper.getSelectedId();
                             //              int stock = await provider.checkPetBottleStock(item.productId, selectedId);
                             //
                             //              int totalUsed = item.salesCount + f;
                             //              if (totalUsed > stock) {
                             //                showWarningSnackBar(context, '⚠️ Only ${stock - item.salesCount} FOC available');
                             //                item.focController.text = '';
                             //                return;
                             //              }
                             //
                             //              provider.validateAndSetPetBottleFoc(item, value);
                             //            }
                             //          },
                             //        ),
                             //      ),
                             //    ],
                             //  ),
                             //  sizedBoxHT5,
                            ],
                          ),
                        ),
                      );
                    }),
              ),
            SizedBox(
              width: double.infinity,
              child: Consumer<SalesExecutiveProvider>(
                  builder: (context, saleExPro, _) {
                return PrimaryButton_Widget(
                  text: 'Add Product',
                  onPressed: () {
                    showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (BuildContext context) {
                          return const Dialog(
                              insetPadding: EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 40),
                              backgroundColor: Colors.transparent,
                              child: PetBottleSelectionDialog());
                        });
                  },
                  width: double.infinity,
                  backgroundColor: blueF3FF,
                  textColor: blue3F9D,
                );
              }),
            ),
          ],
        );
      },
    );
  }
}
