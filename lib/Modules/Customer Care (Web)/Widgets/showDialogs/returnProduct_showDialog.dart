import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';

class ReturnProductShowDialog extends StatelessWidget {
  const ReturnProductShowDialog({super.key});

  Future<void> _selectDate(BuildContext context) async {
    final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: provider.returnProductDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      provider.setShiftingDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // Define a consistent TextFormField style
    InputDecoration textFieldDecoration = const InputDecoration(
      border: InputBorder.none,
      contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      isDense: true,
    );

    TextStyle textFieldStyle = TextStyle(
      fontSize: font10,
      fontWeight: wt400,
      color: black1111,
    );

    return  WillPopScope(
      onWillPop: () async{
        return false;
      },
      child: Consumer<CustomerCareWebMainProvider>(
        builder: (context2, provider, child) {
          return AlertDialog(
            backgroundColor: greyF4F4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,

              children: [
                // Fixed header row (no scrolling)
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(width: 200),
                      Text_Widget(
                        text: "Return Product",
                        fontSize: font12,
                        fontweight: wt600,
                        color: black1111,
                      ),
                      sizedBoxWT100,
                      Padding(
                        padding: const EdgeInsets.only(right: 20.0),
                        child: InkWell(
                          onTap: () {
                            finish(context);
                          },
                          child: Icon(
                            Icons.cancel,
                            color: Colors.black,
                            size: 25,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: SizedBox(
                      width: width / 1.4,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [


                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              sizedBoxHT10,
                              Container(
                                width: width / 1.1,
                                decoration: BoxDecoration(
                                  border: Border.all(width: 1,color: Colors.black12),
                                  borderRadius: BorderRadius.circular(14),
                                  color: greyF4F4,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 10, top: 7),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: "Customer Message",
                                        fontSize: font10,
                                        fontweight: wt400,
                                        color: Colors.black,
                                      ),
                                      TextFormField(
                                        // initialValue: provider.messageController.text,
                                        controller:provider.messageController ,
                                        readOnly: true,

                                        decoration: textFieldDecoration.copyWith(
                                          contentPadding: const EdgeInsets.only(top: 5),
                                        ),
                                        style: TextStyle(
                                          fontSize: font11,
                                          fontWeight: wt400,
                                          color: black1111,
                                        ),
                                        maxLines: 3,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              sizedBoxHT15,
                              Text_Widget(
                                text: "Return Date",
                                fontSize: font10,
                                fontweight: wt400,
                                color: grey9B9B,
                              ),
                              Expanded(
                                child: GestureDetector(
                                  onTap: () => _selectDate(context),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                    height: height / 22,
                                    decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text: provider.returnProductDate != null
                                              ? "${provider.returnProductDate!.day}-${provider.returnProductDate!.month}-${provider.returnProductDate!.year}"
                                              : "Select Date",
                                          fontSize: font10,
                                          fontweight: wt400,
                                          color: black1111,
                                        ),
                                        const Icon(
                                          Icons.calendar_month,
                                          color: blue3F9D,
                                          size: 15,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),

                              ///holding product section

                              // Add this section after the Return Date field and before the submit buttons

                              sizedBoxHT15,

// Products Section
                              Text_Widget(
                                text: "Products in Hand",
                                fontSize: font12,
                                fontweight: wt600,
                                color: black1111,
                              ),
                              sizedBoxHT10,

// Loading indicator or products list
                              provider.inHandProductIsLoading
                                  ? Container(
                                height: 100,
                                child: Center(
                                  child: CircularProgressIndicator(
                                    color: blue3F9D,
                                  ),
                                ),
                              )
                                  : provider.inHandProductData.isEmpty
                                  ? Container(
                                padding: EdgeInsets.all(20),
                                child: Text_Widget(
                                  text: "No products in hand",
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                              )
                                  : Column(
                                children: [
                                  // Five Gallon Bottle Section
                                  if (provider.inHandProductData['fiveGallonBottle'] != null &&
                                      (provider.inHandProductData['fiveGallonBottle']['deposit']['net'] > 0 ||
                                          provider.inHandProductData['fiveGallonBottle']['facility']['net'] > 0))
                                    Container(
                                      margin: EdgeInsets.only(bottom: 10),
                                      padding: EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(color: Colors.black12),
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              // Product Image
                                              Container(
                                                width: 40,
                                                height: 40,
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(8),
                                                  color: greyF4F4,
                                                ),
                                                child: provider.inHandProductData['fiveGallonBottle']['deposit']['image'] != null &&
                                                    provider.inHandProductData['fiveGallonBottle']['deposit']['image'].toString().isNotEmpty
                                                    ? ClipRRect(
                                                  borderRadius: BorderRadius.circular(8),
                                                  child: Image.network(
                                                    provider.inHandProductData['fiveGallonBottle']['deposit']['image'],
                                                    fit: BoxFit.cover,
                                                    errorBuilder: (context, error, stackTrace) {
                                                      return Icon(Icons.water_drop, color: blue3F9D);
                                                    },
                                                  ),
                                                )
                                                    : Icon(Icons.water_drop, color: blue3F9D),
                                              ),
                                              SizedBox(width: 12),
                                              Expanded(
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text_Widget(
                                                      text: "Five Gallon Bottle",
                                                      fontSize: font11,
                                                      fontweight: wt600,
                                                      color: black1111,
                                                    ),
                                                    sizedBoxHT5,
                                                    Row(
                                                      children: [
                                                        if (provider.inHandProductData['fiveGallonBottle']['deposit']['net'] > 0)
                                                          Text_Widget(
                                                            text: "Deposit: ${provider.inHandProductData['fiveGallonBottle']['deposit']['net'].toStringAsFixed(0)}",
                                                            fontSize: font9,
                                                            fontweight: wt400,
                                                            color: grey9B9B,
                                                          ),
                                                        if (provider.inHandProductData['fiveGallonBottle']['deposit']['net'] > 0 &&
                                                            provider.inHandProductData['fiveGallonBottle']['facility']['net'] > 0)
                                                          Text_Widget(
                                                            text: " | ",
                                                            fontSize: font9,
                                                            fontweight: wt400,
                                                            color: grey9B9B,
                                                          ),
                                                        if (provider.inHandProductData['fiveGallonBottle']['facility']['net'] > 0)
                                                          Text_Widget(
                                                            text: "Facility: ${provider.inHandProductData['fiveGallonBottle']['facility']['net'].toStringAsFixed(0)}",
                                                            fontSize: font9,
                                                            fontweight: wt400,
                                                            color: grey9B9B,
                                                          ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                              // Return quantity input
                                              Container(
                                                width: 80,
                                                height: 35,
                                                decoration: BoxDecoration(
                                                  color: greyF4F4,
                                                  borderRadius: BorderRadius.circular(8),
                                                  border: Border.all(color: Colors.black12),
                                                ),
                                                child: TextFormField(
                                                  controller: provider.fiveGallonReturnController,
                                                  keyboardType: TextInputType.number,
                                                  textAlign: TextAlign.center,
                                                  decoration: InputDecoration(
                                                    border: InputBorder.none,
                                                    hintText: "0",
                                                    hintStyle: TextStyle(
                                                      fontSize: font10,
                                                      color: grey9B9B,
                                                    ),
                                                    contentPadding: EdgeInsets.symmetric(horizontal: 8),
                                                  ),
                                                  style: TextStyle(
                                                    fontSize: font10,
                                                    fontWeight: wt400,
                                                    color: black1111,
                                                  ),
                                                  onChanged: (value) {
                                                    // Add validation if needed
                                                    double maxQuantity = (provider.inHandProductData['fiveGallonBottle']['deposit']['net'] ?? 0.0) +
                                                        (provider.inHandProductData['fiveGallonBottle']['facility']['net'] ?? 0.0);
                                                    if (double.tryParse(value) != null && double.parse(value) > maxQuantity) {
                                                      provider.fiveGallonReturnController.text = maxQuantity.toStringAsFixed(0);
                                                    }
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),

                                  // Other Products Section
                                  if (provider.inHandProductData['products'] != null &&
                                      provider.inHandProductData['products'].isNotEmpty)
                                    ...provider.inHandProductData['products'].entries.map<Widget>((entry) {
                                      final productId = entry.key;
                                      final productData = entry.value;
                                      final totalCount = (productData['totalCount'] ?? 0.0);

                                      if (totalCount <= 0) return SizedBox.shrink();

                                      return Container(
                                        margin: EdgeInsets.only(bottom: 10),
                                        padding: EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius: BorderRadius.circular(12),
                                          border: Border.all(color: Colors.black12),
                                        ),
                                        child: Row(
                                          children: [
                                            // Product Image
                                            Container(
                                              width: 40,
                                              height: 40,
                                              decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(8),
                                                color: greyF4F4,
                                              ),
                                              child: productData['image'] != null && productData['image'].toString().isNotEmpty
                                                  ? ClipRRect(
                                                borderRadius: BorderRadius.circular(8),
                                                child: Image.network(
                                                  productData['image'],
                                                  fit: BoxFit.cover,
                                                  errorBuilder: (context, error, stackTrace) {
                                                    return Icon(Icons.inventory_2, color: blue3F9D, size: 20);
                                                  },
                                                ),
                                              )
                                                  : Icon(Icons.inventory_2, color: blue3F9D, size: 20),
                                            ),
                                            SizedBox(width: 12),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text_Widget(
                                                    text: productData['name'] ?? 'Unknown Product',
                                                    fontSize: font11,
                                                    fontweight: wt600,
                                                    color: black1111,
                                                  ),
                                                  sizedBoxHT5,
                                                  Row(
                                                    children: [
                                                      if ((productData['facility']['net'] ?? 0.0) > 0)
                                                        Text_Widget(
                                                          text: "Facility: ${(productData['facility']['net'] ?? 0.0).toStringAsFixed(0)}",
                                                          fontSize: font9,
                                                          fontweight: wt400,
                                                          color: grey9B9B,
                                                        ),
                                                      if ((productData['facility']['net'] ?? 0.0) > 0 && (productData['sale']['net'] ?? 0.0) > 0)
                                                        Text_Widget(
                                                          text: " | ",
                                                          fontSize: font9,
                                                          fontweight: wt400,
                                                          color: grey9B9B,
                                                        ),
                                                      if ((productData['sale']['net'] ?? 0.0) > 0)
                                                        Text_Widget(
                                                          text: "Sale: ${(productData['sale']['net'] ?? 0.0).toStringAsFixed(0)}",
                                                          fontSize: font9,
                                                          fontweight: wt400,
                                                          color: grey9B9B,
                                                        ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                            // Return quantity input
                                            Container(
                                              width: 80,
                                              height: 35,
                                              decoration: BoxDecoration(
                                                color: greyF4F4,
                                                borderRadius: BorderRadius.circular(8),
                                                border: Border.all(color: Colors.black12),
                                              ),
                                              child: TextFormField(
                                                controller: provider.getProductReturnController(productId),
                                                keyboardType: TextInputType.number,
                                                textAlign: TextAlign.center,
                                                decoration: InputDecoration(
                                                  border: InputBorder.none,
                                                  hintText: "0",
                                                  hintStyle: TextStyle(
                                                    fontSize: font10,
                                                    color: grey9B9B,
                                                  ),
                                                  contentPadding: EdgeInsets.symmetric(horizontal: 8),
                                                ),
                                                style: TextStyle(
                                                  fontSize: font10,
                                                  fontWeight: wt400,
                                                  color: black1111,
                                                ),
                                                onChanged: (value) {
                                                  // Add validation if needed
                                                  if (double.tryParse(value) != null && double.parse(value) > totalCount) {
                                                    provider.getProductReturnController(productId).text = totalCount.toStringAsFixed(0);
                                                  }
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                ],
                              ),

                              sizedBoxHT20,
                              /// submit section
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      finish(context);
                                    },
                                    child: Container(
                                      height:48,
                                      width: width / 3.9,
                                      decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(25),
                                        boxShadow: [
                                          BoxShadow(
                                              color: Colors.black12,
                                              blurStyle: BlurStyle.outer,
                                              blurRadius: 5

                                          )
                                        ],
                                        border: Border.all(
                                          color: black0000.withAlpha(20),
                                        ),
                                      ),
                                      child: Center(
                                        child: Text_Widget(
                                          text: "Cancel",
                                          fontSize: font11,
                                          fontweight: wt600,
                                          color: blue3F9D,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 15,),
                                  Consumer<CustomerCareWebMainProvider>(
                                    builder: (context1, value10, child) {
                                      return InkWell(
                                        onTap: () async {

                                        },
                                        child: Container(
                                          height:48,
                                          width: width / 3.9,
                                          decoration: BoxDecoration(
                                            color: blue3F9D,
                                            boxShadow: [
                                              BoxShadow(
                                                  color: Colors.black12,
                                                  blurStyle: BlurStyle.outer,
                                                  blurRadius: 5

                                              )
                                            ],
                                            borderRadius: BorderRadius.circular(25),
                                          ),
                                          child: Center(
                                            child: Text_Widget(
                                              text: "Submit",
                                              fontSize: font11,
                                              fontweight: wt600,
                                              color: whiteFFFF,
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),



                            ],
                          ),

                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
