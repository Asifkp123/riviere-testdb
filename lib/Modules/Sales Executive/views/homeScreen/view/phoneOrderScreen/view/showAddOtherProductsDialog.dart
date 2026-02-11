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

                            return InkWell(

                              onTap: () async {

                                // print('\nPRODUCT CLICKED: ${item.productId}');
                                // print('   Product Name: ${item.productName}');

                                if (!salesmanPro.validateEditedPrice(item.productId)) {
                                  final minAllowed = item.editedPrice - 2;
                                  final maxAllowed = item.editedPrice;
                                  print(' BLOCKING SELECTION - Invalid price');

                                  print('Resetting ${item.productName}: ${item.price} → ${item.editedPrice}');
                                  salesmanPro.resetSingleProductPrice(item.productId);

                                  showToast('⚠️ Price must be between $minAllowed and $maxAllowed AED');
                                  return;
                                }

                                String? stockId ='';
                                if(newFrom!=null&&newFrom=='SALES_EXECUTIVE'){
                                  stockId =   await PrefsHelper.getSelectedId();
                                  print('$stockId LKFMLERKJFRE ');
                                }else{
                                  stockId = await salesmanPro.getUnifiedRouteId(context)!;
                                }


                                if (stockId == null) return;

                                final int stockCount = await salesmanPro.getStockCount(
                                  stockId,
                                  item.productId,
                                );
                                print(stockId+' RKFKRF '+item.productId+' KLRMFFR '+stockCount.toString());

                                if (stockCount <= 0) {
                                  showToast('⚠️ No stock available');
                                  return;
                                }

                                if (item.isSelected) {
                                  salesmanPro.unselectPetBottlesAndTissue(item.productId);
                                } else {
                                  salesmanPro.selectPetBottlesAndTissue(item.productId);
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
                                          child: Image.network(item.productImage)),
                                      Text_Widget(
                                        text:item.productName,
                                        fontSize: font12,
                                      ),
                                      const Spacer(),
                                      // Text_Widget(
                                      //   text: '${item.price} AED',
                                      //   fontSize: font12,
                                      // )


                              // Consumer<SalesManProvider>(
                              //   builder: (context,sPro,child) {
                              //     final controller = item.priceController;
                              //     return SizedBox(
                              //       height: 40,
                              //       width: 88,
                              //       child: TextField(
                              //       controller: controller,
                              //         inputFormatters: [
                              //           FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
                              //           TextInputFormatter.withFunction((oldValue, newValue) {
                              //             if (newValue.text.isEmpty) return newValue;
                              //
                              //             final text = newValue.text;
                              //
                              //             // Allow "1" (could be typing "10")
                              //             if (text == "1") return newValue;
                              //
                              //             final value = double.tryParse(text);
                              //             if (value == null) return oldValue;
                              //
                              //             // Check range 8-10
                              //             if (value < 8 || value > 10) {
                              //               return oldValue;
                              //             }
                              //
                              //             return newValue;
                              //           }),
                              //
                              //         ],
                              //       style: GoogleFonts.poppins(
                              //         fontSize: 12,
                              //       ),
                              //       keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              //       textAlign: TextAlign.right,
                              //       decoration: InputDecoration(
                              //         suffixText: 'AED',
                              //         contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 10),
                              //         border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              //       ),
                              //       onChanged: (value) {
                              //         // Allow any number while typing
                              //         double? newPrice = double.tryParse(value);
                              //         if (newPrice != null) {
                              //           salesmanPro.setEditedPrice(item.productId, newPrice, updateController: false);
                              //         }
                              //       },
                              //          ),
                              //     );
                              //   }
                              // )
                                      Consumer<SalesManProvider>(
                                          builder: (context, sPro, child) {
                                            final controller = item.priceController;

                                            return SizedBox(
                                              height: 40,
                                              width: 88,
                                              child: TextField(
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
                // Consumer<SalesManProvider>(
                //     builder: (context56, salesmanPro,child) {
                //   return Padding(
                //     padding: const EdgeInsets.symmetric(
                //         horizontal: 16.0, vertical: 10),
                //     child: PrimaryButton_Widget(
                //       width: double.maxFinite,
                //       text: "Continue",
                //       onPressed: (salesmanPro.petBottlesWithTissueList.any((e)=>e.isSelected))
                //           ? () {
                //         salesmanPro.salesDetailsGrandTotalSum(customerData);
                //               Navigator.pop(context);
                //             }
                //           : () {},
                //
                //       // Disable button if nothing is selected
                //     ),
                //   );
                // }),
            
                // Accessories Section
                // Padding(
                //   padding: const EdgeInsets.symmetric(
                //       horizontal: 16, vertical: 10),
                //   child: Align(
                //     alignment: Alignment.centerLeft,
                //     child: Text_Widget(
                //       text: 'Accessories',
                //       fontSize: font12,
                //       color: grey5454,
                //     ),
                //   ),
                // ),
                // ListView.builder(
                //     physics: NeverScrollableScrollPhysics(),
                //     itemCount: productename.length,
                //     shrinkWrap: true,
                //     itemBuilder: (BuildContext context, int index) {
                //       bool isSelected =
                //           saleValue.selectedAccessories.contains(index);
                //       return InkWell(
                //         onTap: () {
                //           if (isSelected) {
                //             saleValue.removeSelectedAccessory(index);
                //           } else {
                //             if (productename[index] == "Hot & Cool Dispenser") {
                //               homeProvider.selectHotCoolDispenser();
                //               print("Clicked Hot & Cool Dispenser");
                //             } else if (productename[index] == "Bottle Rak") {
                //               homeProvider.selectBottleRak();
                //               print("ClickedBottle Rak");
                //             } else if (productename[index] ==
                //                 "Mini Water Dispenser") {
                //               homeProvider.selectMiniWaterDispenser();
                //             } else if (productename[index] == "Manual Pump") {
                //               homeProvider.selectManualPamp();
                //             } else if (productename[index] ==
                //                 "Tissue 1*5 150 double ply") {
                //               homeProvider.selectTissueDoublePly();
                //             }
                //             saleValue.addSelectedAccessory(index);
                //           }
                //         },
                //         child: Container(
                //             padding: const EdgeInsets.symmetric(
                //                 vertical: 10, horizontal: 10),
                //             margin: EdgeInsets.symmetric(
                //                 horizontal: 16, vertical: 5),
                //             width: width / 1.1,
                //             decoration: BoxDecoration(
                //               borderRadius: BorderRadius.circular(15),
                //               color: isSelected ? blueF3FF : whiteFFFF,
                //               border: isSelected
                //                   ? Border.all(color: blue3F9D, width: 1)
                //                   : null,
                //             ),
                //             child: Row(
                //               children: [
                //                 Container(
                //                     height: height / 19,
                //                     width: width / 8,
                //                     margin: EdgeInsets.only(right: 10),
                //                     padding: EdgeInsets.all(6),
                //                     decoration: BoxDecoration(
                //                       borderRadius: BorderRadius.circular(10),
                //                       boxShadow: const [
                //                         BoxShadow(
                //                           color: grey0D0D,
                //                           blurRadius: 1,
                //                           spreadRadius: 1,
                //                         ),
                //                       ],
                //                       color: whiteFFFF,
                //                     ),
                //                     child: Image.asset(productimage[index])),
                //                 Text_Widget(
                //                   text: productename[index],
                //                   fontSize: font12,
                //                 ),
                //                 Spacer(),
                //                 Text_Widget(
                //                   text: '${productAmount[index]} AED',
                //                   fontSize: font12,
                //                 )
                //               ],
                //             )),
                //       );
                //     }),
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
  const ShowAddOtherProductDialogeForAddAccessories({super.key});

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
                                    print('${item.productId} RFfrfr');

                                    // ✅ Get route ID safely (works for both Salesman & Driver)
                                    final stockId = await salesmanPro.getUnifiedRouteId(context);
                                    if (stockId == null) return;
      
                                    // ✅ Fetch stock count for this product
                                    final int stockCount = await salesmanPro.getStockCount(
                                      stockId,
                                      item.productId,
                                    );
      
                                    // 🔹 Block the function if stock is zero or less
                                    if (stockCount <= 0) {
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
                                            child: Image.network(item.productImage)),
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
