import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';

class ReturnProductPage extends StatelessWidget {
  final String customerId;

  const ReturnProductPage({Key? key, required this.customerId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<CustomerProvider>(context);
    final size = MediaQuery.of(context).size;
    final width = size.width;

    return Scaffold(
      backgroundColor: whiteFFFF,
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: whiteFFFF,
        leading: IconButton(
          onPressed: () => back(context),
          icon: const Icon(Icons.arrow_back_ios, size: 20, color: black1111),
        ),
        titleSpacing: 0,
        title: Text(
          'Return Product',
          style: GoogleFonts.poppins(
            color: black1111,
            fontWeight: FontWeight.w600,
            fontSize: 19,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Date Selection Card
                Text(
                  'Return Date',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: grey5454,
                  ),
                ),
                sizedBoxHT10,
                InkWell(
                  onTap: () async {
                    final pickedDate = await showDatePicker(
                      context: context,
                      initialDate: provider.returnProductDate ?? DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 30)),
                      builder: (context, child) {
                        return Theme(
                          data: Theme.of(context).copyWith(
                            colorScheme: const ColorScheme.light(
                              primary: blue0DED,
                            ),
                          ),
                          child: child!,
                        );
                      },
                    );
                    if (pickedDate != null) {
                      provider.setReturnProductDate(pickedDate);
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x0F000000),
                          blurRadius: 10.0,
                          spreadRadius: 0.2,
                          offset: Offset(0, 0),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          provider.returnProductDate == null
                              ? 'Select Return Date'
                              : DateFormat('dd-MM-yyyy').format(provider.returnProductDate!),
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: provider.returnProductDate == null ? greyB2B2 : black1111,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const Icon(Icons.calendar_today_outlined, size: 20, color: blue0DED),
                      ],
                    ),
                  ),
                ),
                sizedBoxHT25,

                // In-Hand Products
                Text(
                  'In-Hand Products',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: grey5454,
                  ),
                ),
                sizedBoxHT10,
                if (provider.inHandProductData.isEmpty)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: whiteF7F7,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Center(
                      child: Text(
                        'No in-hand products found',
                        style: GoogleFonts.poppins(color: greyB2B2, fontSize: 13),
                      ),
                    ),
                  )
                else ...[
                  // Five Gallon Bottle
                  if (provider.inHandProductData.containsKey('fiveGallonBottle'))
                    _buildReturnItem(
                      context,
                      name: "Five Gallon Bottle",
                      netQty: (provider.inHandProductData['fiveGallonBottle']['totalFiveGallon'] ?? 0.0).toDouble(),
                      controller: provider.fiveGallonReturnController,
                      imagePath: 'assets/icons/package_2.png',
                    ),
                  
                  // Other Products
                  if (provider.inHandProductData.containsKey('products'))
                    ...provider.inHandProductData['products'].entries.map((entry) {
                      final productId = entry.key;
                      final product = entry.value;
                      final netQty = (product['totalCount'] ?? 0.0).toDouble();
                      if (netQty <= 0) return const SizedBox();
                      return _buildReturnItem(
                        context,
                        name: product['name'],
                        netQty: netQty,
                        controller: provider.getProductReturnController(productId),
                        imagePath: 'assets/icons/package_2.png',
                      );
                    }).toList(),
                ],
                
                sizedBoxHT25,
                Text(
                  'Message',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: grey5454,
                  ),
                ),
                sizedBoxHT10,
                TextField(
                  controller: provider.returnMessageController,
                  maxLines: 4,
                  style: GoogleFonts.poppins(fontSize: 14),
                  decoration: InputDecoration(
                    hintText: 'Enter reason for return...',
                    hintStyle: GoogleFonts.poppins(fontSize: 13, color: greyB2B2),
                    filled: true,
                    fillColor: whiteFFFF,
                    contentPadding: const EdgeInsets.all(15),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: const BorderSide(color: Color(0x1A000000)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: const BorderSide(color: blue0DED),
                    ),
                  ),
                ),
                sizedBoxHT30,

                // Submit Button
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: provider.isReturnLoading
                        ? null
                        : () => provider.submitReturnRequest(customerId, context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: blue3F9D,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: provider.isReturnLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                          )
                        : Text(
                            'Submit Return Request',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),
                sizedBoxHT20,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildReturnItem(BuildContext context,
      {required String name, required double netQty, required TextEditingController controller, required String imagePath}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F9FF), // Light blue tint
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFE3F2FD)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Image.asset(
              imagePath,
              width: 30,
              height: 30,
            ),
          ),
          sizedBoxWT12,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: black1111,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  'Current In-hand: ${netQty.toInt()}',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: grey5454,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 80,
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600),
              decoration: InputDecoration(
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                hintText: '0',
                fillColor: Colors.white,
                filled: true,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Colors.transparent),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: blue0DED),
                ),
              ),
              onChanged: (value) {
                if (value.isEmpty) return;
                final entered = double.tryParse(value) ?? 0;
                if (entered > netQty) {
                  controller.text = netQty.toInt().toString();
                  controller.selection = TextSelection.fromPosition(
                      TextPosition(offset: controller.text.length));
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
