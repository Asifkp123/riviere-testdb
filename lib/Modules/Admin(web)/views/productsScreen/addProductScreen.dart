import 'package:flutter/material.dart';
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
import '../homeScreen/home_screen.dart';
import 'Widget/AbuDhabiTextFieldGroup.dart';
import 'Widget/AjmanTextFieldGroup.dart';
import 'Widget/AlAlinTextfieldGroup.dart';
import 'Widget/DubaiTextFieldFroup.dart';
import 'Widget/SharjaTextFieldGroup.dart';

class AddProductScreen extends StatelessWidget {
  const AddProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    return Consumer<AdminProvider>(
      builder: (context1,addValue,child) {
        return Scaffold(
          backgroundColor: whiteFFFF,
          appBar: Appbar_Widget(
            title: 'Add Product',
            onBackPressed: () {
              provider.backToPreviousScreen();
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
                            padding: EdgeInsets.symmetric(vertical: 10),
                            height: 250,
                            width: 250,
                            decoration: BoxDecoration(
                                // image: DecorationImage(
                                //     image:
                                //         AssetImage('assets/adminImages/petbottle.png')),
                                color: whiteF4F4,
                                borderRadius: BorderRadius.circular(12)),
                            child: Image.asset(
                              'assets/adminImages/petbottle.png',
                              scale: 2,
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
                            text: '  • Maximum File Size: 2 MB',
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
                  Row(
                    children: [
                      Expanded(child: buildTextFieldGroup_Dubai('Dubai')),
                      Expanded(child: buildTextFieldGroup_AbuDhabi('Abu Dhabi')),
                      Expanded(child: buildTextFieldGroup_AlAin('Al Ain')),
                      Expanded(child: buildTextFieldGroup_Sharja('Sharjah')),
                      Expanded(child: buildTextFieldGroup_Ajman('Ajman')),
                    ],
                  ),
                  sizedBoxHT20,
                  Row(
                    children: [
                      Expanded(
                          child: SecondaryButton_Widget(
                              text: 'Cancel', onPressed: () {})),
                      sizedBoxWT15,
                      Expanded(
                        child: addValue.isAddProductLoading
                            ? Center(child: CircularProgressIndicator(color: blue3F9D,))
                            : PrimaryButton_Widget(
                          text: 'Add',
                          onPressed: () {
                            if (addValue.selectedCategoryForProducts == 'Select Category' ||
                                addValue.productNameController.text.isEmpty ||
                                addValue.productDescriptionController.text.isEmpty ||
                                addValue.productOffPriceDubaiController.text.isEmpty ||
                                addValue.productPriceDubaiController.text.isEmpty ||
                                addValue.productOfferPriceDubaiController.text.isEmpty ||
                                addValue.productOffPriceAbuDhabiController.text.isEmpty ||
                                addValue.productPriceAbuDhabiController.text.isEmpty ||
                                addValue.productOfferPriceAbuDhabiController.text.isEmpty ||
                                addValue.productOffPriceAlAinController.text.isEmpty ||
                                addValue.productPriceAlAinController.text.isEmpty ||
                                addValue.productOfferPriceAlAinController.text.isEmpty ||
                                addValue.productOffPriceSharjahController.text.isEmpty ||
                                addValue.productPriceSharjaController.text.isEmpty ||
                                addValue.productOfferPriceSharjahController.text.isEmpty ||
                                addValue.productOffPriceAjmanController.text.isEmpty ||
                                addValue.productPriceAjmanController.text.isEmpty ||
                                addValue.productOfferPriceAjmanController.text.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Please fill in all fields before adding a product!'),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Product successfully added!'),
                                  backgroundColor: Colors.green,
                                ),
                              );
                              provider.backToPreviousScreen();
                              addValue.addProduct(context);

                            }
                          },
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

// Widget buildTextFieldGroup(String location) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text_Widget(
//         text: location,
//         fontSize: 16,
//         fontweight: wt400,
//       ),
//       SizedBox(height: 10),
//       buildTextField('Off %', '5', null, null, null,),
//       SizedBox(height: 10),
//       buildTextField('Price', '10 AED', null, null, null),
//       SizedBox(height: 10),
//       buildTextField('Offer Price', '9 AED', null, null, null),
//     ],
//   );
// }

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
