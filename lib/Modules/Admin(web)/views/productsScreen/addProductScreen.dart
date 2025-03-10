import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';

import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../controllers/dashboardScreenControllerForAdmin.dart';
import '../../models/adminModels.dart';
import '../../widgets/alertBox/confirmDeleteBox.dart';
import 'Widget/AbuDhabiTextFieldGroup.dart';
import 'Widget/AjmanTextFieldGroup.dart';
import 'Widget/AlAlinTextfieldGroup.dart';
import 'Widget/DubaiTextFieldFroup.dart';
import 'Widget/SharjaTextFieldGroup.dart';

class AddProductScreen extends StatelessWidget {
  const AddProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // final functionProvider = Provider.of<AdminProvider>(context);
    // final regions = functionProvider.regionsList;
    final functionProvider = Provider.of<AdminProvider>(context);
    final regions = functionProvider.regionsList;
    return Consumer<AdminProvider>(
      builder: (context1,addValue,child) {
        return Scaffold(
          backgroundColor: whiteFFFF,
          appBar: Appbar_Widget(
            title: 'Add Product',
            onBackPressed: () {
              // provider.backToPreviousScreen();
              addValue.backToPreviousPage();
              // back(context);
            },
            fontSize: 16,
            fontWeight: wt600,
          ),
          body: Container(
            padding: EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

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

                                Text(
                                  "Upload Image",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),

                                SizedBox(height: 5),

                                Text(
                                  "Image should be JPEG or PNG",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),

                                Spacer(),

                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 23),
                                  child: DottedBorder(
                                    color: Color(0xff5B5EFC), // Dashed border color
                                    strokeWidth: 2, // Border thickness
                                    dashPattern: [15, 10], // Dash pattern (dashes & gaps)
                                    borderType: BorderType.RRect, // Rounded rectangle border
                                    radius: Radius.circular(12),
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
                          )
                        ],
                      ),
                      sizedBoxWT15,
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 250,
                            child: Column(
                              children: [
                                CategoryDropDown(),
                                sizedBoxHT10,
                                buildTextField('Product Name', 'Riviere 500ml Bottle',
                                    270, null, null,addValue.productNameController),
                                sizedBoxHT10,
                                buildTextField('Description', 'Riviere 500ml Bottle',
                                    270, 73, 3,addValue.productDescriptionController),
                              ],
                            ),
                          ),
                          sizedBoxHT10,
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
                          )
                        ],
                      )
                    ],
                  ),
                  sizedBoxHT15,
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: regions.map((region) {
                          return Container(
                            width: 200,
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
                                      Text('Off %', style: TextStyle(fontSize: 13,color: Color(0xff545454)),),
                                      TextFormField(
                                        controller: functionProvider.getDiscountController(region.regionId),
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.only(left: 0),
                                          hintText: "5 ",
                                          border: OutlineInputBorder(borderSide: BorderSide.none),
                                        ),
                                        style: TextStyle(fontSize: 16),
                                        onChanged: (value) {
                                          functionProvider.calculateOfferPrice(region.regionId);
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
                                      Text('Price', style: TextStyle(fontSize: 13,color: Color(0xff545454)),),
                                      TextFormField(
                                        controller: functionProvider.getPriceController(region.regionId),
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.only(left: 0),
                                          hintText: "10 AED",
                                          border: OutlineInputBorder(borderSide: BorderSide.none),
                                        ),
                                        style: TextStyle(fontSize: 16),
                                        onChanged: (value) {
                                          functionProvider.calculateOfferPrice(region.regionId);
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
                                      Text('Offer Price', style: TextStyle(fontSize: 13,color: Color(0xff545454)),),
                                      TextField(
                                        controller: functionProvider.getOfferPriceController(region.regionId),
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.only(left: 0),
                                          hintText: "9 AED",
                                          border: OutlineInputBorder(borderSide: BorderSide.none),
                                        ),
                                        style: TextStyle(fontSize: 16,color: Colors.black),
                                        enabled: false, // Read-only since it's calculated
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  // Row(
                  //   children: [
                  //     Expanded(child: buildTextFieldGroup_Dubai('Dubai')),
                  //     Expanded(child: buildTextFieldGroup_AbuDhabi('Abu Dhabi')),
                  //     Expanded(child: buildTextFieldGroup_AlAin('Al Ain')),
                  //     Expanded(child: buildTextFieldGroup_Sharja('Sharjah')),
                  //     Expanded(child: buildTextFieldGroup_Ajman('Ajman')),
                  //   ],
                  // ),
                  // Container(
                  //   height: 270,
                  //   child: ListView.builder(
                  //     scrollDirection: Axis.horizontal,
                  //     itemCount: functionProvider.regionsList.length,
                  //     itemBuilder: (context, index) {
                  //       RegionModel region = functionProvider.regionsList[index];
                  //       Widget textFieldGroup;
                  //       switch(region.regionName.toLowerCase()) {
                  //         case 'dubai':
                  //           textFieldGroup = buildTextFieldGroup_Dubai(region.regionName);
                  //           break;
                  //         case 'abu dhabi':
                  //           textFieldGroup = buildTextFieldGroup_AbuDhabi(region.regionName);
                  //           break;
                  //         case 'al ain':
                  //           textFieldGroup = buildTextFieldGroup_AlAin(region.regionName);
                  //           break;
                  //         case 'sharjah':
                  //           textFieldGroup = buildTextFieldGroup_Sharja(region.regionName);
                  //           break;
                  //         case 'ajman':
                  //           textFieldGroup = buildTextFieldGroup_Ajman(region.regionName);
                  //           break;
                  //         default:
                  //         // Fallback case if region name doesn't match any cases
                  //           textFieldGroup = buildTextFieldGroup_Dubai(region.regionName);
                  //           break;
                  //       }
                  //
                  //       return Container(
                  //         width: 230,
                  //         margin: EdgeInsets.only(right: 10),
                  //         child: textFieldGroup,
                  //       );
                  //     },
                  //   ),
                  // ),


                  // sizedBoxHT20,
                  Row(
                    children: [
                      Expanded(
                          child:  SecondaryButton_Widget(
                              text: 'Cancel', onPressed: () {
                                back(context);
                          })),
                      sizedBoxWT15,
                      Expanded(
                        child: addValue.isAddProductLoading
                            ? Center(child: CircularProgressIndicator(color: blue3F9D,))
                            : PrimaryButton_Widget(
                          text: 'Add',
                          onPressed: () {
                            addValue.backToPreviousPage();
                            addValue. addProduct();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Product added successfully!'),
                                backgroundColor: Colors.green,
                                behavior: SnackBarBehavior.floating,
                                duration: Duration(seconds: 2),
                              ),
                            );

                          }
                        ),
                      ),

                    ],
                  )
                ],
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
    {bool readOnly = false}) {

  return Container(
    width: width ?? double.infinity,
    margin: EdgeInsets.symmetric(horizontal: 4),
    padding: EdgeInsets.all(8),
    decoration: BoxDecoration(
      color: Colors.grey[200],
      borderRadius: BorderRadius.circular(8),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 1,
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
        ),
        SizedBox(
          height: height ?? 30,
          child: TextField(
            controller: controller,
            maxLines: maxline ?? 1,
            readOnly: readOnly,
            decoration: InputDecoration(
              contentPadding: EdgeInsets.only(left: 0),
              hintText: hint,
              border: OutlineInputBorder(borderSide: BorderSide.none),
            ),
            onChanged: (text) {
              // Handle the text input
              print('Input: $text');
            },
          ),
        )
      ],
    ),
  );
}

class CategoryDropDown extends StatelessWidget {
  CategoryDropDown({super.key});
  final List<String> categories = [
    'Select Category',
    'Pet Bottles',
    'Five Gallon Bottle',
    'Accessories',
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 6,
        horizontal: 11,
      ),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Category',
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
          SizedBox(
            height: 30,
            width: 250,
            child: Consumer<AdminProvider>(
              builder: (context, categoryProvider, child) {
                return DropdownButtonHideUnderline(
                  child:  DropdownButton<String>(
                    value: categoryProvider.selectedCategoryForProducts == 'Select Category'
                        ? null //
                        : categoryProvider.selectedCategoryForProducts,
                    hint: Text(
                      'Select Category',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                    items: categories.map((category) {
                      return DropdownMenuItem<String>(
                        value: category,
                        child: Text(
                          category,
                          style: TextStyle(fontSize: 16, color: Colors.black),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      categoryProvider.updateCategoryForProducts(value!);
                    },
                    icon: Icon(Icons.keyboard_arrow_down_outlined,
                        color: Colors.black),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}


Widget buildCityPriceWidget({
  required String cityName,
  required TextEditingController priceController,
  required TextEditingController offController,
  required TextEditingController offerPriceController,
  required BuildContext context,
}) {
  final functionProvider = Provider.of<AdminProvider>(context);

  // Function to calculate based on city
  void calculateOfferPrice() {
    String cityLower = cityName.toLowerCase();

    if (cityLower.contains('dubai')) {
      functionProvider.calculateDubaiOfferPrice();  // Use the provider
    } else if (cityLower.contains('abu dhabi')) {
      functionProvider.calculateAbuDhabiOfferPrice();  // Use the provider
    } else if (cityLower.contains('al ain')) {
      functionProvider.calculateAlAinOfferPrice();  // Use the provider
    } else if (cityLower.contains('sharjah')) {
      functionProvider.calculateSharjahOfferPrice();  // Use the provider
    } else if (cityLower.contains('ajman')) {
      functionProvider.calculateAjmanOfferPrice();  // Use the provider
    }
  }

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        cityName,
        style: GoogleFonts.poppins(
            color: Color(0xFF1D1B20),
            fontWeight: FontWeight.w400,
            fontSize: 17
        ),
      ),
      SizedBox(height: 10),
      Container(
        padding: EdgeInsets.symmetric(horizontal: 12,),
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Price',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
              ),
            ),
            // SizedBox(height: 5),
            TextField(
              controller: priceController,
              decoration: InputDecoration(
                hintText: '10 AED',
                hintStyle: GoogleFonts.poppins(
                  color: Color(0xFF1D1B20),
                  fontWeight: FontWeight.w400,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                // Call calculation function when price changes
                calculateOfferPrice();
              },
            ),
          ],
        ),
      ),
      SizedBox(height: 10),
      Container(
        padding: EdgeInsets.symmetric(horizontal: 12,),
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Off %',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
              ),
            ),
            // SizedBox(height: 5),
            TextField(
              controller: offController,
              decoration: InputDecoration(
                hintText: '5',
                hintStyle: GoogleFonts.poppins(
                  color: Color(0xFF1D1B20),
                  fontWeight: FontWeight.w400,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              keyboardType: TextInputType.number,
              onChanged: (value) {
                // Call calculation function when off % changes
                calculateOfferPrice();
              },
            ),
          ],
        ),
      ),
      SizedBox(height: 10),
      Container(
        padding: EdgeInsets.symmetric(horizontal: 12,),
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Offer Price',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
              ),
            ),
            // SizedBox(height: 5),
            TextField(
              controller: offerPriceController,
              decoration: InputDecoration(
                hintText: '9 AED',
                hintStyle: GoogleFonts.poppins(
                  color: Color(0xFF1D1B20),
                  fontWeight: FontWeight.w400,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              keyboardType: TextInputType.number,
              readOnly: true, // Make offer price field read-only
            ),
          ],
        ),
      ),
    ],
  );
}


Widget _buildTextField(String label, TextEditingController controller, String hintText, {bool isEditable = true}) {
  return Consumer<AdminProvider>(
    builder: (context,functionProvider,child) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 14, color: Colors.black54)),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: hintText,
                hintStyle: const TextStyle(fontSize: 16, color: Colors.black),
              ),
              enabled: isEditable,
              style: const TextStyle(fontSize: 16, color: Colors.black),
              onChanged: isEditable ? (_) => functionProvider.calculateOfferPrice(controller.text) : null,
            ),
          ],
        ),
      );
    }
  );
}
