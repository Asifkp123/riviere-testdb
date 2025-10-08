import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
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

import '../../../../../models/customerDetailsModel.dart';

class ShowAddOtherProductDialoge extends StatelessWidget {
  CustomerDetailsModel customerData;
   ShowAddOtherProductDialoge({super.key,required this.customerData});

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
                              onTap: () {
                                if(item.isSelected){
                                  salesmanPro.unselectPetBottlesAndTissue(item.productId);
                                }else{
                                  salesmanPro.selectPetBottlesAndTissue(item.productId);
                                  // salesmanPro.saveEditedPrices();
                                  Navigator.pop(context);
                                }
                                salesmanPro.salesDetailsGrandTotalSum(customerData);
                                salesmanPro.selectedPaymentTypes.clear();
            
                              },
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

                                  SizedBox(
                                    width: 88,
                                    height: 40,
                                    child: TextFormField(
                                      controller: item.priceController,
                                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                      textAlign: TextAlign.right,
                                      style:  GoogleFonts.poppins(
                                          fontSize: 13
                                      ),
                                      decoration: InputDecoration(
                                        suffixText: 'AED',
                                        suffixStyle: GoogleFonts.poppins(
                                          fontSize: 12
                                        ),
                                        contentPadding: const EdgeInsets.symmetric(
                                            vertical: 0, horizontal: 10),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                      ),
                                      onChanged: (value) {
                                        // If the field is empty, set it to 10
                                        if (value.isEmpty) {
                                          item.priceController.text = '10';
                                          item.priceController.selection = TextSelection.fromPosition(
                                              const TextPosition(offset: 2)); // cursor at end
                                          salesmanPro.setEditedPrice(item.productId, 10, updateController: false);
                                          return;
                                        }

                                        // Parse the number
                                        double? newPrice = double.tryParse(value);
                                        if (newPrice == null) return; // invalid input, ignore
                                        if (newPrice < 8) {
                                          item.priceController.text = '8.0';
                                          item.priceController.selection = TextSelection.fromPosition(
                                              const TextPosition(offset: 1));
                                          salesmanPro.setEditedPrice(item.productId, 8, updateController: false);
                                        } else if (newPrice > 10) {
                                          item.priceController.text = '10.0';
                                          item.priceController.selection = TextSelection.fromPosition(
                                              const TextPosition(offset: 2));
                                          salesmanPro.setEditedPrice(item.productId, 10, updateController: false);
                                        } else {
                                          // Valid input within 8-10
                                          salesmanPro.setEditedPrice(item.productId, newPrice, updateController: false);
                                        }
                                      },


                                    ),
                                    ),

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
                      // salesmanPro.clearProducts();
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
    return Stack(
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
                              onTap: () {

                                if(item.isSelected){
                                  salesExPro.unselectAccessories(item.productName,salesExPro.extraAgreementAccessoriesList);
                                }else{
                                  salesExPro.selectAccessories(item.productName,salesExPro.extraAgreementAccessoriesList);
                                  bool hasQRProducts = salesExPro.checkForQRRequiredProducts(salesExPro.extraAgreementAccessoriesList);
                                  if (hasQRProducts) {
                                    salesExPro.startQRScanningProcess(salesExPro.extraAgreementAccessoriesList);
                                    Future.delayed(Duration(milliseconds: 80), () {
                                      salesExPro.showQRDialog(context,salesExPro.extraAgreementAccessoriesList).then((_) {
                                      });
                                    });

                                    Navigator.pop(context);
                                  } else {
                                    Navigator.pop(context);
                                  }

                                }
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
    );
  }
}
