import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/services.dart';
import 'package:riviere/Constants/my_functions.dart';
import '../../widgets/alertBox/confirmDeleteBox.dart';
class AddCouponScreen extends StatelessWidget {
  const AddCouponScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final functionProvider = Provider.of<AdminProvider>(context);
    final _formKey = GlobalKey<FormState>();
    final regions = functionProvider.regionsList;
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    return Consumer<AdminProvider>(
        builder: (context1,addValue,child) {
        return Scaffold(
          backgroundColor: whiteFFFF,
          appBar: Appbar_Widget(
            title: 'Add Coupon',
            onBackPressed: () {
              provider.backToPreviousScreen();
            },
            fontSize: 16,
            fontWeight: wt600,
          ),
          body: Form(
            key: _formKey,
            child: Container(
              padding: EdgeInsets.all(16),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Left side - Image + details
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Upload Image
                            Container(
                              height: 250,
                              width: 250,
                              decoration: BoxDecoration(
                                color: whiteF4F4,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: addValue.selectedProductImage == null
                                  ? Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SizedBox(height: 20),
                                  Text("Upload Image",
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.black,
                                        fontWeight: FontWeight.w700,
                                      )),
                                  SizedBox(height: 5),
                                  Text("Image should be JPEG or PNG",
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                        fontWeight: FontWeight.w500,
                                      )),
                                  Spacer(),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 23),
                                    child: DottedBorder(
                                      color: Color(0xff5B5EFC),
                                      strokeWidth: 2,
                                      dashPattern: [15, 10],
                                      borderType: BorderType.RRect,
                                      child: Container(
                                        width: double.infinity,
                                        padding: EdgeInsets.symmetric(vertical: 34),
                                        alignment: Alignment.center,
                                        child: PrimaryButton_Widget(
                                          text: "Browse file",
                                          backgroundColor: blue8ED0,
                                          borderColor: Color(0xff5B5EFC),
                                          onPressed: () async {
                                            await addValue.pickProductImage(context);
                                          },
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                ],
                              )
                                  : GestureDetector(
                                onTap: () {
                                  showRemoveProductImageDialog(
                                    context,
                                    sub: "Remove Image?",
                                    cancelText: "No",
                                    okText: "Yes",
                                    onOkPressed: () {
                                      addValue.removeProductImage();
                                      back(context);
                                    },
                                  );
                                },
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.memory(
                                    addValue.selectedProductImage!,
                                    height: 250,
                                    width: 250,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),

                            sizedBoxHT10,
                            Text_Widget(
                              text: '  • Dimensions: 1200px × 800px ',
                              fontSize: 12,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                            Text_Widget(
                              text: '  • Maximum File Size: 1 MB',
                              fontSize: 12,
                              fontweight: wt400,
                              color: grey5454,
                            ),
                          ],
                        ),

                        sizedBoxWT15,

                        // Right side - Coupon Name + Description + extra info
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              buildTextField(
                                'Coupon',
                                'Name',
                                270,
                                null,
                                null,
                                addValue.productNameController,
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'Please enter Coupon name';
                                  }
                                  return null;
                                },
                              ),
                              sizedBoxHT10,
                              buildTextField(
                                'Coupon Series ',
                                'A',
                                270,
                                null,
                                null,
                                addValue.couponSeriesController,
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'Please enter Coupon name';
                                  }
                                  return null;
                                },
                              ),
                              sizedBoxHT10,
                              buildTextField(
                                'Description',
                                '58 Gallon Bottle',
                                270,
                                50,
                                3,
                                addValue.productDescriptionController,
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return 'Please enter Coupon description';
                                  }
                                  return null;
                                },
                              ),
                             sizedBoxHT5,
                              Text_Widget(
                                text: '  • Minimum Size: 800px × 800px ',
                                fontSize: 12,
                                fontweight: wt400,
                                color: grey5454,
                              ),
                              Text_Widget(
                                text: '  • Format: JPG, PNG',
                                fontSize: 12,
                                fontweight: wt400,
                                color: grey5454,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    sizedBoxHT15,
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: regions.map((region) {
                        return Flexible(
                          child: Container(
                            // width: 200,
                            margin: EdgeInsets.only(right: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Region name header
                                Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Text(
                                    region.regionName,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),


                                // Off % field
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    color: Color(0xffF4F4F4),
                                  ),
                                  padding: const EdgeInsets.symmetric(horizontal: 12.0, ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Off', style: TextStyle(fontSize: 13,color: Color(0xff545454)),),
                                      TextFormField(
                                        controller: functionProvider.getDiscountController(region.regionId),
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.only(left: 0),
                                          hintText: "5 ",hintStyle: TextStyle(color: Colors.grey),
                                          border: OutlineInputBorder(borderSide: BorderSide.none),
                                        ),
                                        style: TextStyle(fontSize: 16),
                                        validator: (value) {
                                          if (value == null || value.trim().isEmpty) {
                                            return 'Please enter a offPrice';
                                          }
                                          return null;
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                                sizedBoxHT15,
                                // Price field
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    color: Color(0xffF4F4F4),
                                  ),

                                  padding: const EdgeInsets.symmetric(horizontal: 12.0, ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Mrp', style: TextStyle(fontSize: 13,color: Color(0xff545454)),),
                                      TextFormField(
                                        controller: functionProvider.getPriceController(region.regionId),
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.only(left: 0),
                                          hintText: "10 AED",hintStyle: TextStyle(color: Colors.grey),
                                          border: OutlineInputBorder(borderSide: BorderSide.none),
                                        ),
                                        style: TextStyle(fontSize: 16),
                                        validator: (value) {
                                          if (value == null || value.trim().isEmpty) {
                                            return 'Please enter a price';
                                          }
                                          return null;
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                                sizedBoxHT15,
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    color: Color(0xffF4F4F4),
                                  ),

                                  padding: const EdgeInsets.symmetric(horizontal: 12.0, ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Selling Price', style: TextStyle(fontSize: 13,color: Color(0xff545454)),),
                                      TextFormField(
                                        controller: functionProvider.getOfferPriceController(region.regionId),
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.only(left: 0),
                                          hintText: "9 AED",
                                          border: OutlineInputBorder(borderSide: BorderSide.none),
                                        ),
                                        style: TextStyle(fontSize: 16,color: Colors.black),
                                        enabled: true,
                                        validator: (value) {
                                          if (value == null || value.trim().isEmpty) {
                                            return 'Please enter a offerPrice';
                                          }
                                          return null;
                                        },
                                      ),
                                    ],
                                  ),
                                ),

                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),



                    sizedBoxHT20,
                    Row(
                      children: [
                        Expanded(
                            child:  SecondaryButton_Widget(
                                text: 'Cancel', onPressed: () {
                              back(context);
                            })),
                        sizedBoxWT15,

                        Expanded(
                          child: PrimaryButton_Widget(
                              text: 'Add',
                              child: functionProvider.isAddProductLoading
                                  ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                                  : null,
                              onPressed: functionProvider.isAddProductLoading
                                  ? null
                                  : () async {
                                if (_formKey.currentState!.validate()) {
                                  if (functionProvider.selectedProductImage == null) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Please upload image first'),
                                        backgroundColor: Colors.red,
                                        behavior: SnackBarBehavior.floating,
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                    return;
                                  }

                                  try {

                                    await addValue.addCoupon(context);

                                    if (context.mounted) {
                                      _formKey.currentState!.reset();
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text('Product added successfully!'),
                                          backgroundColor: Colors.green,
                                          behavior: SnackBarBehavior.floating,
                                          duration: Duration(seconds: 2),
                                        ),
                                      );

                                      // Navigate after showing success message
                                      Future.delayed(const Duration(seconds: 1), () {
                                        if (context.mounted) {
                                          back(context);
                                        }
                                      });
                                    }
                                  } catch (e) {
                                    print("Error in onPressed: $e");

                                    // Handle error in UI
                                    if (context.mounted) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('Failed to add product: ${e.toString()}'),
                                          backgroundColor: Colors.red,
                                          behavior: SnackBarBehavior.floating,
                                          duration: const Duration(seconds: 3),
                                        ),
                                      );
                                    }
                                  }
                                }
                              }

                          ),
                        ),

                      ],

                    )
                  ],
                ),
              ),
            ),
          ),
        );
      }
    );
  }
}
Widget buildTextField(
    String label,
    String hint,
    double? width,
    double? height,
    int? maxline,
    TextEditingController controller,
    {bool readOnly = false, String? Function(String?)? validator}) {
  return Container(
    width: width ?? double.infinity,
    margin: EdgeInsets.symmetric(horizontal: 4),
    padding: EdgeInsets.all(8),
    // Ensure container adapts to content
    constraints: BoxConstraints(minHeight: height ?? 50),
    decoration: BoxDecoration(
      color: Colors.grey[200],
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        maxline != null && maxline > 1
            ? TextFormField(
          controller: controller,
          maxLines: maxline,
          readOnly: readOnly,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(vertical: 8),
            hintText: hint,hintStyle: TextStyle(color: Colors.grey),
            border: OutlineInputBorder(borderSide: BorderSide.none),
          ),
          onChanged: (text) {
            print('Input: $text');
          },
          validator: validator,
        )
            : SizedBox(
          height: height ?? 30,
          child: TextFormField(
            controller: controller,
            maxLines: maxline ?? 1,
            readOnly: readOnly,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.only(left: 0),
              hintText: hint,
              border: OutlineInputBorder(borderSide: BorderSide.none),
            ),
            onChanged: (text) {
              print('Input: $text');
            },
            validator: validator,
          ),
        )
      ],
    ),
  );
}