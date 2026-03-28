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

class AddProductScreen extends StatefulWidget {
  final String addedBy;
  final String addedById;
  final String addedbyNum;

  const AddProductScreen({
    super.key,
    required this.addedBy,
    required this.addedById,
    required this.addedbyNum,
  });

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<AdminProvider>(context, listen: false);
      provider.clearSelectedRegionsForProduct();
      provider.closeRegionFilterExpandedForProduct();
    });
  }

  @override
  Widget build(BuildContext context) {
    // final functionProvider = Provider.of<AdminProvider>(context);
    // final regions = functionProvider.regionsList;
    final functionProvider = Provider.of<AdminProvider>(context);
    final _formKey = GlobalKey<FormState>();
    final regions = functionProvider.regionsList;
    return Consumer<AdminProvider>(
      builder: (context1,addValue,child) {
        return Scaffold(
          backgroundColor: whiteFFFF,
          appBar: Appbar_Widget(
            title: 'Add Product',
            onBackPressed: () {
              back(context);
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
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                            )
                          ],
                        ),
                        sizedBoxWT15,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CategoryDropDown(),
                            sizedBoxHT10,
                            buildTextField('Product Name', 'Riviere 500ml Bottle',
                                270, null, null,addValue.productNameController,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return 'Please enter a product name';
                                }
                                return null;
                              },
                            ),
                            sizedBoxHT10,
                            buildTextField('Description', 'Riviere 500ml Bottle',
                                270, 50, 3,addValue.productDescriptionController,
                              // validator: (value) {
                              //   if (value == null || value.trim().isEmpty) {
                              //     return 'Please enter a product description';
                              //   }
                              //   return null;
                              // },
                            ),
                            sizedBoxHT10,
                            RegionFilterDropdown(),
                            sizedBoxHT40,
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
                      Align(
                        alignment: Alignment.centerLeft,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: addValue.selectedRegionsForProduct.map((region) {
                          return Container(
                              width: 160,
                              constraints: const BoxConstraints(minWidth: 120, maxWidth: 200),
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
                                  // water price  field
                                  functionProvider.selectedCategoryForProducts=="Five Gallon Bottle"&&addValue.productNameController.text=="Filled Five Gallon Bottle"?  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14),
                                      color: Color(0xffF4F4F4),
                                    ),
                                    padding: const EdgeInsets.symmetric(horizontal: 12.0, ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Water Price ', style: TextStyle(fontSize: 13,color: Color(0xff545454)),),
                                        TextFormField(
                                          controller: functionProvider.getDiscountController(region.regionId),
                                          keyboardType: TextInputType.number,
                                          decoration: InputDecoration(
                                            contentPadding: EdgeInsets.only(left: 0),
                                            hintText: " ",hintStyle: TextStyle(color: Colors.grey),
                                            border: OutlineInputBorder(borderSide: BorderSide.none),
                                          ),
                                          style: TextStyle(fontSize: 16),
                                          onChanged: (value) {
                                            final priceText = functionProvider.getPriceController(region.regionId).text.trim();
                                            final discountText = value.trim();

                                            // if (priceText.isNotEmpty && discountText.isNotEmpty) {
                                            //   functionProvider.calculateOfferPrice(region.regionId);
                                            // }
                                          },
                                          validator: (value) {
                                            if (value == null || value.trim().isEmpty) {
                                              return 'Please enter a offPrice';
                                            }
                                            return null;
                                          },
                                        ),
                                      ],
                                    ),
                                  ):SizedBox(),

                                  sizedBoxHT15,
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
                                            hintText: "5 ",hintStyle: TextStyle(color: Colors.grey),
                                            border: OutlineInputBorder(borderSide: BorderSide.none),
                                          ),
                                          style: TextStyle(fontSize: 16),
                                          onChanged: (value) {
                                            final priceText = functionProvider.getPriceController(region.regionId).text.trim();
                                            final discountText = value.trim();

                                            // if (priceText.isNotEmpty && discountText.isNotEmpty) {
                                            //   functionProvider.calculateOfferPrice(region.regionId);
                                            // }
                                          },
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
                                        const Text('Offer Price', style: TextStyle(fontSize: 13,color: Color(0xff545454)),),
                                        TextFormField(
                                          controller: functionProvider.getPriceController(region.regionId),
                                          keyboardType: TextInputType.number,
                                          decoration: InputDecoration(
                                            contentPadding: EdgeInsets.only(left: 0),
                                            hintText: "10 AED",hintStyle: TextStyle(color: Colors.grey),
                                            border: OutlineInputBorder(borderSide: BorderSide.none),
                                          ),
                                          style: TextStyle(fontSize: 16),
                                            onChanged: (value) {
                                              final priceText = functionProvider.getPriceController(region.regionId).text.trim();
                                              final discountText = functionProvider.getDiscountController(region.regionId).text.trim();
                                              //
                                              // if (priceText.isNotEmpty && discountText.isNotEmpty) {
                                              //   functionProvider.calculateOfferPrice(region.regionId);
                                              // }
                                            },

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
                                        Text(' Price', style: TextStyle(fontSize: 13,color: Color(0xff545454)),),
                                        TextFormField(
                                          controller: functionProvider.getOfferPriceController(region.regionId),
                                          keyboardType: TextInputType.number,
                                          decoration: InputDecoration(
                                            contentPadding: EdgeInsets.only(left: 0),
                                            hintText: "9 AED",hintStyle: TextStyle(color: Colors.grey),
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
                          );
                        }).toList(),
                          ),
                        ),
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
                                  if (functionProvider.selectedCategoryForProducts == 'Select Category') {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Please select a category!'),
                                        backgroundColor: Colors.red,
                                        behavior: SnackBarBehavior.floating,
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                    return;
                                  }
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
                                    // Call addProduct and wait
                                    await addValue.addProduct(context, widget.addedBy, widget.addedById);

                                    // Handle success in UI after method completes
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
                                          finish(context);
                                        }
                                      });
                                    }
                                  } catch (e) {
                                    print("Error in onPressed: $e");

                                    // Handle error in UI
                                    // if (context.mounted) {
                                    //   ScaffoldMessenger.of(context).showSnackBar(
                                    //     // SnackBar(
                                    //     //   content: Text('Failed to add product: ${e.toString()}'),
                                    //     //   backgroundColor: Colors.red,
                                    //     //   behavior: SnackBarBehavior.floating,
                                    //     //   duration: const Duration(seconds: 3),
                                    //     // ),
                                    //   );
                                    // }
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
        // Don't constrain height with SizedBox for multiline fields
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

class RegionFilterDropdown extends StatelessWidget {
  const RegionFilterDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
        final allRegions = provider.regionsList;
        final selectedIds = provider.selectedRegionIdsForProduct;

        final displayText = selectedIds.isEmpty
            ? 'All Regions'
            : allRegions
                .where((r) => selectedIds.contains(r.regionId))
                .map((r) => r.regionName)
                .join(', ');

        return Container(
          width: 270,
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              InkWell(
                borderRadius: BorderRadius.circular(8),
                onTap: provider.toggleRegionFilterExpandedForProduct,
                child: Container(
                  height: 44,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Filter Regions',
                              style: TextStyle(
                                  fontSize: 11, color: Colors.grey[600]),
                            ),
                            const SizedBox(height: 1),
                            Text(
                              displayText,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        provider.isRegionFilterExpandedForProduct
                            ? Icons.keyboard_arrow_up_outlined
                            : Icons.keyboard_arrow_down_outlined,
                        color: Colors.black,
                      ),
                    ],
                  ),
                ),
              ),
              if (provider.isRegionFilterExpandedForProduct)
                Container(
                  width: double.infinity,
                  constraints: const BoxConstraints(maxHeight: 220),
                  decoration: const BoxDecoration(
                    border: Border(
                      top: BorderSide(color: Color(0xffE0E0E0)),
                    ),
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        CheckboxListTile(
                          dense: true,
                          contentPadding:
                              const EdgeInsets.symmetric(horizontal: 8),
                          visualDensity: const VisualDensity(
                            horizontal: -3,
                            vertical: -3,
                          ),
                          value: provider.selectedRegionIdsForProduct.isEmpty,
                          title: const Text(
                            'All Regions',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          onChanged: (_) {
                            provider.clearSelectedRegionsForProduct();
                          },
                        ),
                        const Divider(height: 1),
                        ...allRegions.map((region) {
                          final isChecked = provider.selectedRegionIdsForProduct
                              .contains(region.regionId);
                          return CheckboxListTile(
                            dense: true,
                            contentPadding:
                                const EdgeInsets.symmetric(horizontal: 8),
                            visualDensity: const VisualDensity(
                              horizontal: -3,
                              vertical: -3,
                            ),
                            value: isChecked,
                            title: Text(
                              region.regionName,
                              style: const TextStyle(fontSize: 13),
                            ),
                            onChanged: (_) {
                              provider.toggleRegionForProduct(region.regionId);
                            },
                          );
                        }),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class CategoryDropDown extends StatelessWidget {
  CategoryDropDown({super.key});

  final List<String> categories = [
    'Select Category',
    'Pet Bottles',
    'Five Gallon Bottle',
    'Accessories',
    "Others",
    "Five Gallon Filled Damage Bottle",
    "Empty Gallon Damage Bottle",
    "Spare Parts",
    'Service'
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, child) {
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
              // Main Category Dropdown
              Text(
                'Category',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
              SizedBox(
                height: 30,
                width: 259,
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: provider.selectedCategoryForProducts == 'Select Category'
                        ? null
                        : provider.selectedCategoryForProducts,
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
                      if (value != null) {
                        provider.updateCategoryForProducts(value);

                        // Get the main category ID
                        String selectedMainCategoryId = '';
                        for (var category in provider.productCategoriesList) {
                          if (category.productCategoryName == value) {
                            selectedMainCategoryId = category.productCategoryId;
                            break;
                          }
                        }

                        // Load subcategories based on selected main category
                        if (selectedMainCategoryId.isNotEmpty) {
                          provider.getSubCategoriesByMainCategory(selectedMainCategoryId);
                        }
                      }
                    },
                    icon: Icon(Icons.keyboard_arrow_down_outlined, color: Colors.black),
                  ),
                ),
              ),

              // Subcategory Dropdown (only show if main category is selected and subcategories exist)
              if (provider.selectedCategoryForProducts != 'Select Category' &&
                  provider.selectedCategoryForProducts != null &&
                  provider.subCategoriesList.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 16),
                    Text(
                      'Sub Category',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    ),
                    SizedBox(
                      height: 30,
                      width: 250,
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: provider.selectedSubCategory,
                          hint: Text(
                            'Select Sub Category',
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                          items: provider.subCategoriesList.map((subCategory) {
                            return DropdownMenuItem<String>(
                              value: subCategory.subCategoryName,
                              child: Text(
                                subCategory.subCategoryName,
                                style: TextStyle(fontSize: 16, color: Colors.black),
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value != null) {
                              provider.setSelectedSubCategory(value);
                            }
                          },
                          icon: Icon(Icons.keyboard_arrow_down_outlined, color: Colors.black),
                        ),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }
}
// class CategoryDropDown extends StatelessWidget {
//   CategoryDropDown({super.key});
//   final List<String> categories = [
//     'Select Category',
//     'Pet Bottles',
//     'Five Gallon Bottle',
//     'Accessories',
//     "Others",
//     "Five Gallon Filled Damage Bottle"
//   ];
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.symmetric(
//         vertical: 6,
//         horizontal: 11,
//       ),
//       decoration: BoxDecoration(
//         color: Colors.grey[200],
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text(
//             'Category',
//             style: TextStyle(fontSize: 12, color: Colors.grey[600]),
//           ),
//           SizedBox(
//             height: 30,
//             width: 250,
//             child: Consumer<AdminProvider>(
//               builder: (context, categoryProvider, child) {
//                 return DropdownButtonHideUnderline(
//                   child:  DropdownButton<String>(
//                     value: categoryProvider.selectedCategoryForProducts == 'Select Category'
//                         ? null //
//                         : categoryProvider.selectedCategoryForProducts,
//                     hint: Text(
//                       'Select Category',
//                       style: TextStyle(fontSize: 16, color: Colors.grey),
//                     ),
//                     items: categories.map((category) {
//                       return DropdownMenuItem<String>(
//                         value: category,
//                         child: Text(
//                           category,
//                           style: TextStyle(fontSize: 16, color: Colors.black),
//                         ),
//                       );
//                     }).toList(),
//                     onChanged: (value) {
//                       categoryProvider.updateCategoryForProducts(value!);
//                     },
//                     icon: Icon(Icons.keyboard_arrow_down_outlined,
//                         color: Colors.black),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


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
              // onChanged: isEditable ? (_) => functionProvider.calculateOfferPrice(controller.text) : null,
            ),
          ],
        ),
      );
    }
  );
}
