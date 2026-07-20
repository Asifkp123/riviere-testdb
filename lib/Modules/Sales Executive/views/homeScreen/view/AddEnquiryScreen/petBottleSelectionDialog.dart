import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../../Constants/my_functions.dart';
import '../../../../../../Services/PrefsHelper.dart';

class PetBottleSelectionDialog extends StatelessWidget {
  const PetBottleSelectionDialog({super.key});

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
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text_Widget(
                          text: 'Pet Bottles',
                          fontSize: font12,
                          color: grey5454,
                        ),
                      ),
                    ),

                    Consumer<SalesExecutiveProvider>(
                      builder: (context3, provider, child) {
                        return ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: provider.petBottleList.length,
                          shrinkWrap: true,
                          itemBuilder: (BuildContext context59, int index) {
                            var item = provider.petBottleList[index];
                            bool newProduct = item.approvalStatus != "APPROVED";
                            return InkWell(
                              onTap: () async {

                                final selectedId = await PrefsHelper.getSelectedId();
                                if (selectedId.isEmpty) {
                                  showWarningSnackBar(
                                      context, '⚠️ Route ID not found');
                                  return;
                                }
                                int stock = await provider.checkPetBottleStock(item.productId, selectedId);
                                if (stock <= 0) {
                                  showToast('⚠️ No stock available for this item');
                                  return;
                                }
                                if(newProduct) {
                                  if (item.isSelected) {
                                    provider.unselectPetBottles(
                                        item.productName);
                                  } else {
                                    provider.selectPetBottles(item.productName);
                                    Navigator.pop(context);
                                  }
                                  provider.calculateOrderTotal(context);
                                  provider.clearPaymentSelections();
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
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
                                      ),
                                    ),
                                    Text_Widget(
                                      text: item.productName,
                                      fontSize: font12,
                                    ),
                                    const Spacer(),
                                    Consumer<SalesExecutiveProvider>(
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
                                              disabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8),borderSide: const BorderSide(color: grey4F4F)),
                                              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8),borderSide: const BorderSide(color: grey4F4F)),
                                              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8),borderSide: const BorderSide(color: grey4F4F)),
                                              errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8),borderSide: const BorderSide(color: grey4F4F)),
                                              focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8),borderSide: const BorderSide(color: grey4F4F)),
                                            ),
                                            readOnly: true,
                                          ),
                                        );
                                      }
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                    sizedBoxHT15,
                  ],
                ),
              ),
            ),
            Positioned(
              top: 0,
              right: 0,
              child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.close),
              ),
            )
          ],
        );
  }
}
