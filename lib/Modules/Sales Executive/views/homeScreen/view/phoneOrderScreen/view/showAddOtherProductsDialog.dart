import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/createPhoneOrderScreenController.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';

import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../../../Constants/my_functions.dart';
import '../../../../../../../Models/productModel.dart';
import '../../../../../../../Services/PrefsHelper.dart';
import '../../../../../models/customerDetailsModel.dart';

class ShowAddOtherProductDialoge extends StatelessWidget {
  CustomerDetailsModel customerData;
  String newFrom ;
   ShowAddOtherProductDialoge({super.key,required this.customerData,required this.newFrom});
  FocusNode priceFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Stack(
      children: [
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: whiteF7F7,
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                sizedBoxHT8,
                // Pet Bottles Section
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text_Widget(
                      text: 'Products',
                      fontSize: font12,
                      color: grey5454,
                    ),
                  ),
                ),

                Consumer<SalesManProvider>(
                    builder: (context3,salesmanPro,child) {
                      return ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: salesmanPro.petBottlesWithTissueList.length,
                          shrinkWrap: true,
                          itemBuilder: (BuildContext context59, int index) {
                            var item =salesmanPro.petBottlesWithTissueList[index];
                            bool isLocked = (customerData.isPetBottleCustomer == "YES" || customerData.isPetBottleCustomer == "true") &&
                                (customerData.products.values.any((p) => p is ProductsModel && p.productId == item.productId) ||
                                    customerData.petBottleProducts.values.any((p) => p is ProductsModel && p.productId == item.productId));

                            return InkWell(

                              onTap: () async {
                                salesmanPro.clearCoupon();
                                // print('\nPRODUCT CLICKED: ${item.productId}');
                                // print('   Product Name: ${item.productName}');

                                if (!salesmanPro.validateEditedPrice(item.productId)) {
                                  final minAllowed = item.editedPrice * 0.8;
                                  print(' BLOCKING SELECTION - Invalid price');

                                  print('Resetting ${item.productName}: ${item.price} → ${item.editedPrice}');
                                  salesmanPro.resetSingleProductPrice(item.productId);

                                  showToast('⚠️ Price must be at least $minAllowed AED');
                                  return;
                                }

                                String? stockId = '';
                                if (newFrom == 'CONSUMPTION_PORTAL') {
                                  stockId = '';
                                } else if (newFrom != null && newFrom == 'SALES_EXECUTIVE') {
                                  stockId = await PrefsHelper.getSelectedId();
                                  print('$stockId Executive Stock ');
                                } else {
                                  stockId = await salesmanPro.getUnifiedRouteId(context);
                                  print('$stockId SockID ');
                                }

                                if (newFrom != 'CONSUMPTION_PORTAL') {
                                  if (stockId == null) return;

                                  final int stockCount = await salesmanPro.getStockCount(
                                    stockId,
                                    item.productId,
                                  );
                                  print(stockId + ' RKFKRF ' + item.productId + ' KLRMFFR ' + stockCount.toString());

                                  if (stockCount <= 0) {
                                    showToast('⚠️ No stock available');
                                    return;
                                  }
                                }

                                if (item.isSelected) {
                                  salesmanPro.unselectPetBottlesAndTissue(item.productId);
                                } else {
                                  // salesmanPro.selectPetBottlesAndTissue(item.productId);
                                  salesmanPro.selectPetBottlesAndTissue(
                                    item.productId,
                                    customerTaxCategory: customerData.customerTaxCategory,
                                  );
                                  Navigator.pop(context);
                                }

                                salesmanPro.salesDetailsGrandTotalSum(customerData);
                                salesmanPro.clearPaymentSelections();
                              }
                              ,
                              child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 10, horizontal: 10),
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 5),
                                  width: width / 1.1,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    color:  item.isSelected ? blueF3FF : whiteFFFF,
                                    border:  item.isSelected
                                        ? Border.all(color: blue3F9D, width: 1)
                                        : null,
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                          height: height / 19,
                                          width: width / 8,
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
                                          child: Image.network(item.productImage,
                                            errorBuilder: (context, error, stackTrace) {
                                              return Container(
                                                color: Colors.grey[200],
                                                child: const Icon(
                                                  Icons.broken_image_outlined,
                                                  color: Colors.grey,
                                                  size: 32,
                                                ),
                                              );
                                            },
                                          )),
                                      Text_Widget(
                                        text:item.productName,
                                        fontSize: font12,
                                      ),
                                      const Spacer(),
                                      Consumer<SalesManProvider>(
                                          builder: (context, sPro, child) {
                                            final controller = item.priceController;

                                            return SizedBox(
                                              height: 40,
                                              width: 88,
                                              child: TextField(
                                                readOnly: isLocked,
                                                controller: controller,
                                                inputFormatters: [
                                                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                                                ],
                                                style: GoogleFonts.poppins(fontSize: 12),
                                                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                                textAlign: TextAlign.right,
                                                decoration: InputDecoration(
                                                  suffixText: 'AED',
                                                  contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 10),
                                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                                                ),
                                                onChanged: (value) {
                                                  if (value.isEmpty) return;

                                                  double? newPrice = double.tryParse(value);
                                                  if (newPrice != null) {
                                                    salesmanPro.setEditedPriceWithoutValidation(item.productId, newPrice);
                                                  }
                                                },
                                              ),
                                            );
                                          }
                                      )


                            ],
                                  )),
                            );
                          });
                    }
                ),
                sizedBoxHT15,
              ],
            ),
          ),
        ),
        Positioned(
            top: 0,
            right: 0,
            child:  Consumer<SalesManProvider>(
                builder: (context56, salesmanPro,child) {
                return IconButton(
                    onPressed: () {
                      print('Closing..................');
                      // salesmanPro.clearProducts();
                      salesmanPro.resetInvalidPrices();
                      Navigator.pop(context);
                      salesmanPro.salesDetailsGrandTotalSum(customerData);
                    },
                    icon: const Icon(Icons.close));
              }
            ))
      ],
    );
  }
}

class ShowAddOtherProductDialogeForAddAccessories extends StatelessWidget {
  CustomerDetailsModel customerData;
  String? newfrom;
   ShowAddOtherProductDialogeForAddAccessories({super.key,required this.customerData, this.newfrom});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return WillPopScope(
      onWillPop: () async {
        final salesmanPro = Provider.of<SalesManProvider>(context, listen: false);
        salesmanPro.resetInvalidPrices();
        return true;
      },
      child: Stack(
        children: [
          Consumer<CreatephoneorderscreenProvider>(
              builder: (context58, saleValue, child) {
            return Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: whiteF7F7,
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    sizedBoxHT8,
                    Padding(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text_Widget(
                          text: 'Accessories',
                          fontSize: font12,
                          color: grey5454,
                        ),
                      ),
                    ),
                    Consumer2<SalesExecutiveProvider,SalesManProvider>(
                      builder: (context33,salesExPro,salesmanPro,child) {
                        return ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: salesExPro.extraAgreementAccessoriesList.length,
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context25, int index) {
                              var item =salesExPro.extraAgreementAccessoriesList[index];
                              return InkWell(
                                  onTap: () async {

                                    // ✅ Get route ID safely (works for both Salesman & Driver)
                                    final stockId = await salesmanPro.getUnifiedRouteId(context);
                                    print('Stock IDddddddddd: $stockId for product ${item.productName}');
                                    if (stockId == null) return;
      
                                    // ✅ Fetch stock count for this product
                                    final int stockCount = await salesmanPro.getStockCount(
                                      stockId,
                                      item.productId,
                                    );
      
                                    // 🔹 Block the function if stock is zero or less (Skip for CONSUMPTION_PORTAL)
                                    if (newfrom != 'CONSUMPTION_PORTAL' && stockCount <= 0) {
                                      print("222222");
      
                                      showToast( '⚠️ No stock available for this item');
                                      return;
                                    }
      
                                    print(' FRIRFRFIRF ');
                                    // ✅ Proceed only if stock > 0
                                    if (item.isSelected) {
                                      salesExPro.unselectAccessories(
                                        item.productName,
                                        salesExPro.extraAgreementAccessoriesList,
                                      );
                                    } else {
                                      salesExPro.selectAccessories(
                                        item.productName,
                                        salesExPro.extraAgreementAccessoriesList,
                                        customerTaxCategory: customerData.customerTaxCategory,
                                      );
      
                                      bool hasQRProducts = salesExPro.checkForQRRequiredProducts(
                                        salesExPro.extraAgreementAccessoriesList,
                                      );
      
                                      if (hasQRProducts) {
                                        salesExPro.startQRScanningProcess(
                                          salesExPro.extraAgreementAccessoriesList,
                                        );
      
                                        Future.delayed(const Duration(milliseconds: 80), () {
                                          salesExPro.showQRDialog(
                                            context,
                                            salesExPro.extraAgreementAccessoriesList,
                                          );
                                        });
      
                                        Navigator.pop(context);
                                      } else {
                                        Navigator.pop(context);
                                      }
                                    }
      
                                    // ✅ Recalculate total
                                    salesmanPro.extraGrandTotal();
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 10, horizontal: 10),
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 5),
                                    width: width / 1.1,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      color: item.isSelected ? blueF3FF : whiteFFFF,
                                      border: item.isSelected
                                          ? Border.all(color: blue3F9D, width: 1)
                                          : null,
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                            height: height / 19,
                                            width: width / 8,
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
                                            child: Image.network(item.productImage,
                                              errorBuilder: (context, error, stackTrace) {
                                                return Container(
                                                  color: Colors.grey[200],
                                                  child: const Icon(
                                                    Icons.broken_image_outlined,
                                                    color: Colors.grey,
                                                    size: 32,
                                                  ),
                                                );
                                              },
                                            )),
                                        Expanded(
                                          child: Text_Widget(
                                            text: item.productName,
                                            fontSize: font12,
                                          ),
                                        ),
                                        // Spacer(),
                                        Text_Widget(
                                          text: '${item.price} AED',
                                          fontSize: font12,
                                        )
                                      ],
                                    )),
                              );
                            });
                      }
                    ),
                    sizedBoxHT15,
                    // Consumer<SalesExecutiveProvider>(
                    //     builder: (context33, salesExPro, child) {
                    //   return Padding(
                    //     padding: const EdgeInsets.symmetric(
                    //         horizontal: 16.0, vertical: 10),
                    //     child: PrimaryButton_Widget(
                    //       width: double.maxFinite,
                    //       text: "Continue",
                    //       onPressed: (salesExPro.accessoriesList.any((e)=>e.isSelected))
                    //           ? () {
                    //               // saleValue.clearSelections();
                    //               Navigator.pop(context);
                    //             }
                    //           : () {}, // Disable button if nothing is selected
                    //     ),
                    //   );
                    // }),
                  ],
                ),
              ),
            );
          }),
          Positioned(
              top: 0,
              right: 0,
              child: Consumer<SalesExecutiveProvider>(
                  builder: (context33,salesExPro,child) {
                  return IconButton(
                      onPressed: () {
                        // salesExPro.clearExtraAgreements();
                        Navigator.pop(context);
                      },
                      icon: Icon(Icons.close));
                }
              ))
        ],
      ),
    );
  }
}
