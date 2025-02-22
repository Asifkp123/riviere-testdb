import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/views/productsScreen/productEditScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/productsScreen/productsScreen.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../controllers/dashboardScreenControllerForAdmin.dart';
import '../../widgets/alertBox/confirmDeleteBox.dart';
import '../homeScreen/home_screen.dart';
import 'Widget/AbuDhabiTextFieldGroup.dart';
import 'Widget/AjmanTextFieldGroup.dart';
import 'Widget/AlAlinTextfieldGroup.dart';
import 'Widget/DubaiTextFieldFroup.dart';
import 'Widget/SharjaTextFieldGroup.dart';

class ProductDetailsScreen extends StatelessWidget {
  final String productId;
  final String productImage;
  final String productName;
  final String productCategoryName;
  final Map<String,dynamic> productPrice;
  const ProductDetailsScreen({super.key,
    required this.productId,
    required this.productImage,
    required this.productName,
    required this.productCategoryName,
    required this.productPrice,
  });

  @override
  Widget build(BuildContext context) {

    final adminProvider = Provider.of<AdminProvider>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      adminProvider.updateCategoryForProducts(productCategoryName);
    });

     // pass the price the controller...........

    WidgetsBinding.instance.addPostFrameCallback((_) {

      adminProvider.productPriceDubaiController.text = (productPrice['currentRegionPrice']['price'] ?? '').toString();
      adminProvider.productOfferPriceDubaiController.text = (productPrice['currentRegionPrice']['offerPrice'] ?? '').toString();
      adminProvider.productOffPriceDubaiController.text = (productPrice['currentRegionPrice']['offPrice'] ?? '').toString();

      // Get all regions prices
      final allPrices = productPrice['allRegionsPrice'] as List;

      // Abu Dhabi prices
      if (allPrices.length > 1) {
        adminProvider.productPriceAbuDhabiController.text = (allPrices[1]['price'] ?? '').toString();
        adminProvider.productOfferPriceAbuDhabiController.text = (allPrices[1]['offerPrice'] ?? '').toString();
        adminProvider.productOffPriceAbuDhabiController.text = (allPrices[1]['offPrice'] ?? '').toString();
      }

      // Al Ain prices
      if (allPrices.length > 2) {
        adminProvider.productPriceAlAinController.text = (allPrices[2]['price'] ?? '').toString();
        adminProvider.productOfferPriceAlAinController.text = (allPrices[2]['offerPrice'] ?? '').toString();
        adminProvider.productOffPriceAlAinController.text = (allPrices[2]['offPrice'] ?? '').toString();
      }

      // Sharjah prices
      if (allPrices.length > 3) {
        adminProvider.productPriceSharjaController.text = (allPrices[3]['price'] ?? '').toString();
        adminProvider.productOfferPriceSharjahController.text = (allPrices[3]['offerPrice'] ?? '').toString();
        adminProvider.productOffPriceSharjahController.text = (allPrices[3]['offPrice'] ?? '').toString();
      }

      // Ajman prices
      if (allPrices.length > 4) {
        adminProvider.productPriceAjmanController.text = (allPrices[4]['price'] ?? '').toString();
        adminProvider.productOfferPriceAjmanController.text = (allPrices[4]['offerPrice'] ?? '').toString();
        adminProvider.productOffPriceAjmanController.text = (allPrices[4]['offPrice'] ?? '').toString();
      }
    });
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    return Consumer<AdminProvider>(
      builder: (context1,value,child) {

        return Scaffold(
          backgroundColor: whiteFFFF,
          appBar: Appbar_Widget(
            title: 'Product Details',
            onBackPressed: () {
             back(context);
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
                              color: whiteF4F4,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: productImage.isNotEmpty
                                ? Image.network(
                              "https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$productImage",
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(
                                  Icons.image_not_supported,
                                  size: 50,
                                  color: Colors.grey,
                                );
                              },
                            )
                                : Icon(
                              Icons.image_not_supported,
                              size: 50,
                              color: Colors.grey,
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
                                    270, null, null,value.productNameController,redOnly: true),
                                sizedBoxHT10,
                                buildTextField('Description', 'Riviere 500ml Bottle',
                                    270, 73, 3,value.productDescriptionController,redOnly: true),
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
                          Row(
                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: '  • Format: JPG, PNG',
                                fontSize: 12,
                                fontweight: wt400,
                                color: grey5454,
                              ),
                              // Edit Container
                              SizedBox(width: 200,),
                              InkWell(
                                onTap: () {
                                  callNext(ProductEditPage(
                                    productPrice: productPrice,
                                    productImage: productImage,
                                    productName: productName,
                                    productId: productId,
                                    productCategoryName: productCategoryName,

                                  ), context);
                                },
                                child:Container(
                                  padding:
                                  EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 10),
                                  decoration: BoxDecoration(
                                    color: Colors
                                        .white, // Fill color white
                                    borderRadius:
                                    BorderRadius.circular(
                                        30),
                                    border: Border.all(
                                        color: Color(
                                            0xFF2C3F9D)),
                                  ),
                                  child: Row(
                                    children: [
                                      Image.asset(
                                        "assets/editIcons.png",
                                        scale: 5,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              sizedBoxWT10,
                              InkWell(
                                onTap: () {
                                  showDeleteConfirmationDialoggg(
                                    context,
                                    sub: "Are you sure you want to delete the product?",
                                    cancelText: "Cancel",
                                    okText: "Delete",
                                    onOkPressed: () {
                                      value.deletedProducts(productId,context);
                                      callNextReplacement(HomeScreenForAdmin(), context);
                                    },
                                  );

                                },
                                child: Container(
                                  padding:
                                  EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 10),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius:
                                    BorderRadius.circular(
                                        20),
                                    border: Border.all(
                                        color: red04700),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons
                                            .delete_outline_outlined,
                                        color: Colors.red,
                                        size: 20,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                  sizedBoxHT15,
                  Row(
                    children: [
                      Expanded(child: buildTextFieldGroup_DubaiDetailPage('Dubai')),
                      Expanded(child: buildTextFieldGroup_AbuDhabiDetailPage('Abu Dhabi')),
                      Expanded(child: buildTextFieldGroup_AlAinDetailPage('Al Ain')),
                      Expanded(child: buildTextFieldGroup_SharjaDetailPage('Sharjah')),
                      Expanded(child: buildTextFieldGroup_AjmanDetailPage('Ajman')),
                    ],
                  ),
                  sizedBoxHT20,
                  // Row(
                  //   children: [
                  //     Expanded(
                  //         child: SecondaryButton_Widget(
                  //             text: 'Cancel', onPressed: () {})),
                  //     sizedBoxWT15,
                  //     Expanded(
                  //         child: PrimaryButton_Widget(text: 'Save', onPressed: () {}))
                  //   ],
                  // )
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
//   return Consumer<AdminController>(
//     builder: (context1,value2,child) {
//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text_Widget(
//             text: location,
//             fontSize: 16,
//             fontweight: wt400,
//           ),
//           SizedBox(height: 10),
//           buildTextField('Off %', '5', null, null, null,),
//           SizedBox(height: 10),
//           buildTextField('Price', '10 AED', null, null, null),
//           SizedBox(height: 10),
//           buildTextField('Offer Price', '9 AED', null, null, null),
//         ],
//       );
//     }
//   );
// }

Widget buildTextField(
    String label,
    String hint,
    double? width,
    double? height,
    int? maxline,
    TextEditingController controller,
    {bool redOnly=false}) {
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
            readOnly: redOnly,
            controller: controller,
            maxLines: maxline ?? 1,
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

  // Make sure these category names exactly match with what you're passing
  final List<String> categories = [
    'Select Category',
    'Five Gallon Bottle',
    'Pet Bottles',
    'Accessories',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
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
                // Get the current selected value
                String currentValue = categoryProvider.selectedCategoryForProducts;

                // Debug prints to help identify issues
                debugPrint('Available categories: $categories');
                debugPrint('Current selected category: $currentValue');

                // Validate if the current value exists in categories
                if (!categories.contains(currentValue)) {
                  debugPrint('Category not found in list, defaulting to Select Category');
                  currentValue = 'Select Category';
                }

                return DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: currentValue,
                    isExpanded: true,
                    items: categories.map((category) {
                      return DropdownMenuItem<String>(
                        value: category,
                        child: Text(
                          category,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      if (value != null) {
                        debugPrint('Dropdown value changed to: $value');
                        // Make sure this method name matches with your AdminController
                        categoryProvider.updateCategoryForProducts(value);
                      }
                    },
                    icon: const Icon(
                      Icons.keyboard_arrow_down_outlined,
                      color: Colors.black,
                    ),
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
