import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Salesman/controllers/customerDetailScreenController.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';

class ReturnProductShowDialog extends StatelessWidget {
final String customerId,routeID;
   ReturnProductShowDialog({super.key, required this.customerId,required this.routeID});

  Future<void> _selectDate(BuildContext context) async {
    final provider = Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: provider.returnProductDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      provider.setReturnProductDate(picked);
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
      child: Consumer2<CustomerCareWebMainProvider,CustomerDetailsProvider>(
        builder: (context2, provider, custPro, child) {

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
                        fontSize: font14,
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
                      // color: Colors.yellow,

                      width: width / 2.5,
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
                                          fontSize: font14,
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
                                fontSize: font11,
                                fontweight: wt400,
                                color: grey9B9B,
                              ),
                              sizedBoxHT5,
                              GestureDetector(
                                onTap: () => _selectDate(context),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                  height: height / 20,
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
                                        fontSize: font16,
                                        fontweight: wt600,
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
                              SizedBox(height:20 ,),
                              Consumer<CustomerCareWebMainProvider>(
                                builder: (context, value12, child) {
                                  return value12.selectedReturnProductImage != null
                                      ? GestureDetector(
                                    onTap: () {
                                      value12.pickTicketImage(context, "return_product","",0);
                                    },
                                    child: Center(
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(vertical: 10),
                                        height: height / 4,
                                          width: 400,
                                        decoration: BoxDecoration(
                                          color: whiteF4F4,
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Image.memory(
                                          value12.selectedReturnProductImage!,
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                  )
                                      : InkWell(
                                    onTap: () {
                                      value12.pickTicketImage(context, "return_product","",0);
                                    },
                                    child: Center(
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                                        height: height / 15,
                                        width: width,
                                        decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Align(
                                          alignment: Alignment.centerLeft,
                                          child: Text_Widget(
                                            text: "Upload Photo",
                                            fontSize: font11,
                                            fontweight: wt400,
                                            color: black1111,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                              ///holding product section

                              // Add this section after the Return Date field and before the submit buttons

                              sizedBoxHT15,

                          // Products Section
                          //     Text_Widget(
                          //       text: "Products in Hand ${custPro.inHandProductData['fiveGallonBottle']['total']}",
                          //       fontSize: font12,
                          //       fontweight: wt600,
                          //       color: black1111,
                          //     ),
                              sizedBoxHT10,

                          // Loading indicator or products list
                              custPro.inHandProductIsLoading
                                  ? Container(
                                height: 100,
                                child: Center(
                                  child: CircularProgressIndicator(
                                    color: blue3F9D,
                                  ),
                                ),
                              )
                                  : custPro.inHandProductData.isEmpty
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
                                  if (custPro.inHandProductData['fiveGallonBottle'] != null &&
                                      (custPro.inHandProductData['fiveGallonBottle']['deposit']['net'] > 0 ||
                                          custPro.inHandProductData['fiveGallonBottle']['facility']['net'] > 0))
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
                                              // Container(
                                              //   width: 40,
                                              //   height: 40,
                                              //   decoration: BoxDecoration(
                                              //     borderRadius: BorderRadius.circular(8),
                                              //     color: greyF4F4,
                                              //   ),
                                              //   child: custPro.inHandProductData['fiveGallonBottle']['deposit']['image'] != null &&
                                              //       custPro.inHandProductData['fiveGallonBottle']['deposit']['image'].toString().isNotEmpty
                                              //       ? ClipRRect(
                                              //     borderRadius: BorderRadius.circular(8),
                                              //     child: Image.network(
                                              //       custPro.inHandProductData['fiveGallonBottle']['deposit']['image'],
                                              //       fit: BoxFit.cover,
                                              //       errorBuilder: (context, error, stackTrace) {
                                              //         return Icon(Icons.water_drop, color: blue3F9D);
                                              //       },
                                              //     ),
                                              //   )
                                              //       : Icon(Icons.water_drop, color: blue3F9D),
                                              // ),
                                              // SizedBox(width: 12),
                                              Expanded(
                                                child: Text_Widget(
                                                  text: "Five Gallon Bottle",
                                                  fontSize: font16,
                                                  fontweight: wt600,
                                                  color: black1111,
                                                ),
                                              ),
                                              Text_Widget(
                                                text: "Holding : ${(custPro.inHandProductData['fiveGallonBottle']['deposit']['net'] ?? 0.0) +
                                                    (custPro.inHandProductData['fiveGallonBottle']['facility']['net'] ?? 0.0)}",
                                                fontSize: font16,
                                                fontweight: wt600,
                                                color: grey9B9B,
                                              ),
                                              SizedBox(width: 10,),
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
                                                  textAlign: TextAlign.left,
                                                  decoration: InputDecoration(
                                                    border: InputBorder.none,
                                                    hintText: "0",
                                                    hintStyle: TextStyle(
                                                      fontSize: font16,
                                                      color: grey9B9B,
                                                    ),
                                                    contentPadding: EdgeInsets.only(left: 8, right: 8,bottom: 15),
                                                  ),
                                                  style: TextStyle(
                                                    fontSize: font16,
                                                    fontWeight: wt600,
                                                    color: black1111,
                                                  ),
                                                  onChanged: (value) {
                                                    // Add validation if needed
                                                    double maxQuantity = (custPro.inHandProductData['fiveGallonBottle']['deposit']['net'] ?? 0.0) +
                                                        (custPro.inHandProductData['fiveGallonBottle']['facility']['net'] ?? 0.0);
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
                                  if (custPro.inHandProductData['products'] != null &&
                                      custPro.inHandProductData['products'].isNotEmpty)
                                    ...custPro.inHandProductData['products'].entries.map<Widget>((entry) {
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
                                            // Container(
                                            //   width: 40,
                                            //   height: 40,
                                            //   decoration: BoxDecoration(
                                            //     borderRadius: BorderRadius.circular(8),
                                            //     color: greyF4F4,
                                            //   ),
                                            //   child: productData['image'] != null && productData['image'].toString().isNotEmpty
                                            //       ? ClipRRect(
                                            //     borderRadius: BorderRadius.circular(8),
                                            //     child: Image.network(
                                            //       productData['image'],
                                            //       fit: BoxFit.cover,
                                            //       errorBuilder: (context, error, stackTrace) {
                                            //         return Icon(Icons.inventory_2, color: blue3F9D, size: 20);
                                            //       },
                                            //     ),
                                            //   )
                                            //       : Icon(Icons.inventory_2, color: blue3F9D, size: 20),
                                            // ),
                                            // SizedBox(width: 12),
                                            Expanded(
                                              child: Text_Widget(
                                                text: productData['name'] ?? 'Unknown Product',
                                                fontSize: font16,
                                                fontweight: wt600,
                                                color: black1111,
                                              ),
                                            ),
                                            // Return quantity input
                                            Text_Widget(
                                              text: "Holding: $totalCount",
                                              fontSize: font16,
                                              fontweight: wt600,
                                              color: grey9B9B,
                                            ),
                                            SizedBox(width: 10,),
                                            Container(
                                              width: 80,
                                              height: 35,
                                              decoration: BoxDecoration(
                                                color: greyF4F4,
                                                borderRadius: BorderRadius.circular(8),
                                                border: Border.all(color: Colors.black12),
                                              ),
                                              alignment: Alignment.center,
                                              child: TextFormField(
                                                controller: provider.getProductReturnController(productId),
                                                keyboardType: TextInputType.number,
                                                textAlign: TextAlign.left,
                                                decoration: InputDecoration(
                                                  border: InputBorder.none,
                                                  hintText: "0",
                                                  hintStyle: TextStyle(
                                                    fontSize: font16,
                                                    color: grey9B9B,
                                                  ),
                                                  contentPadding: EdgeInsets.only(left: 8, right: 8,bottom: 15),
                                                ),
                                                style: TextStyle(
                                                  fontSize: font16,
                                                  fontWeight: wt600,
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
                              const AssigncheckboxforcustomerPhoneOrder(),


                              /// submit section
                              Align(
                                alignment: Alignment.bottomCenter,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        finish(context);
                                      },
                                      child: Container(
                                        height:48,
                                        width: width /5.5,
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
                                            // Validate return date
                                            if (provider.returnProductDate == null) {
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                SnackBar(
                                                  content: Text('Please select a return date'),
                                                  backgroundColor: Colors.red,
                                                ),
                                              );
                                              return;
                                            }

                                            // Check if any products are selected for return
                                            bool hasReturnItems = false;

                                            // Check five gallon bottle
                                            double fiveGallonQuantity = double.tryParse(provider.fiveGallonReturnController.text) ?? 0.0;
                                            if (fiveGallonQuantity > 0) {
                                              hasReturnItems = true;
                                            }

                                            // Check other products
                                            for (var controller in provider.productReturnControllers.values) {
                                              if ((double.tryParse(controller.text) ?? 0.0) > 0) {
                                                hasReturnItems = true;
                                                break;
                                              }
                                            }

                                            if (!hasReturnItems) {
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                SnackBar(
                                                  content: Text('Please select at least one product to return'),
                                                  backgroundColor: Colors.red,
                                                ),
                                              );
                                              return;
                                            }

                                            try {
                                              // Get return data
                                              Map<String, dynamic> returnData = provider.getReturnData(custPro.inHandProductData);

                                              // Show loading
                                              showDialog(
                                                context: context,
                                                barrierDismissible: false,
                                                builder: (context) => Center(
                                                  child: CircularProgressIndicator(color: blue3F9D),
                                                ),
                                              );


                                              await provider.submitReturnRequest( customerId,returnData: returnData, context: context,routeID);

                                              // Simulate API call
                                              await Future.delayed(Duration(seconds: 2));

                                              // Hide loading
                                              Navigator.pop(context);

                                              // Clear controllers
                                              provider.clearReturnControllers();

                                              // Close dialog
                                              finish(context);

                                              // Show success message
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                SnackBar(
                                                  content: Text('Return request submitted successfully'),
                                                  backgroundColor: Colors.green,
                                                ),
                                              );

                                            } catch (e) {
                                              // Hide loading if still showing
                                              Navigator.pop(context);

                                              // Show error message
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                SnackBar(
                                                  content: Text('Failed to submit return request: $e'),
                                                  backgroundColor: Colors.red,
                                                ),
                                              );
                                            }
                                          },
                                          child: Container(
                                            height:48,
                                            width: width /5.5,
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
class AssigncheckboxforcustomerPhoneOrder extends StatelessWidget {
  const AssigncheckboxforcustomerPhoneOrder({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, provider, child) {
        if (provider.isLoadingJobRoles) {
          return const Center(child: CircularProgressIndicator());
        }
        if (provider.hasError) {
          return Center(child: Text('Error: ${provider.errorMessage}'));
        }
        if (provider.fetchPhoneOrderJobRolesList.isEmpty) {
          return const Center(child: Text('No job roles available'));
        }

        return Column(
          children: [
            for (int i = 0; i < provider.fetchPhoneOrderJobRolesList.length; i += 4)
              Row(
                children: [
                  for (int j = 0; j < 4 && (i + j) < provider.fetchPhoneOrderJobRolesList.length; j++) ...[
                    _buildCheckbox(context, provider, i + j),
                    if (j < 4 && (i + j + 1) < provider.fetchPhoneOrderJobRolesList.length) sizedBoxWT25,
                  ],
                ],
              ),
          ],
        );
      },
    );
  }

  Widget _buildCheckbox(BuildContext context, CustomerCareWebMainProvider provider, int index) {
    return Row(
      children: [
        Transform.scale(
          scale: 0.99,
          child: Checkbox(
            value: provider.fetchPhoneOrderJobRolesList[index].isJobRollSelected,
            activeColor: blue8ED0,
            onChanged: (bool? newValue) async {
              if (newValue == true) {

                provider.selectSingleRolePhoneOrder(index);

                // print("vmbjdd "+provider.fetchPhoneOrderJobRolesList[index].jobRollID.toString());// Call method to select only this role
              }
            },
          ),
        ),
        Text_Widget(
          text: provider.fetchPhoneOrderJobRolesList[index].jobRollName,
          fontSize: font11,
          fontweight: wt500,
          color: black1111,
        ),
      ],
    );
  }
}
