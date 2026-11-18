import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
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
import '../../models/coupon_series_model.dart';
import '../../widgets/alertBox/confirmDeleteBox.dart';

class AddCouponScreen extends StatefulWidget {
  const AddCouponScreen({super.key});

  @override
  State<AddCouponScreen> createState() => _AddCouponScreenState();
}

class _AddCouponScreenState extends State<AddCouponScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<AdminProvider>(context, listen: false);
      provider.getRegion();
      provider.fetchCouponSeries();
      if (!provider.isCouponEditMode) {
        provider.clearSelectedRegionsForProduct();
        provider.closeRegionFilterExpandedForProduct();
      }
    });
  }

  void _showAddNewSeriesDialog(BuildContext context, AdminProvider provider) {
    final nameController = TextEditingController();
    final leafCountController = TextEditingController(text: '11');
    bool withProduct = false;
    final dialogFormKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              title: const Text(
                'Add New Coupon Series',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
              ),
              content: Form(
                key: dialogFormKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Series Code / Name (e.g. AA, AB)',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: nameController,
                      textCapitalization: TextCapitalization.characters,
                      decoration: InputDecoration(
                        hintText: 'e.g. AA',
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      validator: (val) {
                        if (val == null || val.trim().isEmpty) {
                          return 'Please enter series name';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Leaf Count per Book',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: leafCountController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: 'e.g. 11',
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      validator: (val) {
                        if (val == null || val.trim().isEmpty) {
                          return 'Please enter leaf count';
                        }
                        if (int.tryParse(val.trim()) == null) {
                          return 'Please enter a valid number';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Checkbox(
                          value: withProduct,
                          onChanged: (val) {
                            setDialogState(() {
                              withProduct = val ?? false;
                            });
                          },
                        ),
                        const Text('With Product (Bundle)', style: TextStyle(fontSize: 14)),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogCtx),
                  child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: blue3F9D,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () async {
                    if (dialogFormKey.currentState?.validate() ?? false) {
                      final success = await provider.addNewCouponSeries(
                        name: nameController.text.trim().toUpperCase(),
                        leafCount: int.parse(leafCountController.text.trim()),
                        withProduct: withProduct,
                        context: context,
                      );
                      if (success && dialogCtx.mounted) {
                        Navigator.pop(dialogCtx);
                      }
                    }
                  },
                  child: const Text('Save Series', style: TextStyle(color: Colors.white)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final functionProvider = Provider.of<AdminProvider>(context);
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    return Consumer<AdminProvider>(
        builder: (context1,addValue,child) {
        return Scaffold(
          backgroundColor: whiteFFFF,
          appBar: Appbar_Widget(
            title: functionProvider.isCouponEditMode ? 'Edit Coupon' : 'Add Coupon',
            onBackPressed: () {
              functionProvider.clearCoupon();
              functionProvider.clearSelectedCouponProducts();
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
                               child: addValue.selectedProductImage != null
                                  ? GestureDetector(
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
                              )
                                  : (addValue.isCouponEditMode && addValue.editingCouponImageUrl.isNotEmpty)
                                  ? GestureDetector(
                                onTap: () async {
                                  await addValue.pickProductImage(context);
                                },
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: CachedNetworkImage(
                                    imageUrl: addValue.editingCouponImageUrl.replaceAll('https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/', ''),
                                    height: 250,
                                    width: 250,
                                    fit: BoxFit.contain,
                                    placeholder: (context, url) => Center(child: CircularProgressIndicator()),
                                    errorWidget: (context, url, error) => Icon(Icons.error),
                                  ),
                                ),
                              )
                                  : Column(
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
                              Container(
                                width: 270,
                                margin: const EdgeInsets.symmetric(horizontal: 4),
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Coupon Series',
                                          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                                        ),
                                        InkWell(
                                          onTap: () => _showAddNewSeriesDialog(context, addValue),
                                          child: const Text(
                                            '+ Add New',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: blue3F9D,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    DropdownButtonHideUnderline(
                                      child: DropdownButtonFormField<String>(
                                        value: addValue.couponSeriesController.text.isNotEmpty &&
                                                addValue.couponSeriesList.any((s) =>
                                                    s.name.toUpperCase() ==
                                                    addValue.couponSeriesController.text.toUpperCase())
                                            ? addValue.couponSeriesController.text.toUpperCase()
                                            : null,
                                        isDense: true,
                                        isExpanded: true,
                                        hint: Text(
                                          addValue.isLoadingCouponSeries
                                              ? 'Loading series...'
                                              : (addValue.couponSeriesList.isEmpty
                                                  ? 'No series found (+ Add New)'
                                                  : 'Select Series (e.g. AA)'),
                                          style: const TextStyle(fontSize: 14, color: Colors.grey),
                                        ),
                                        items: addValue.couponSeriesList.map((series) {
                                          return DropdownMenuItem<String>(
                                            value: series.name.toUpperCase(),
                                            child: Text(
                                              "${series.name} (${series.leafCount} Leafs)",
                                              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                                            ),
                                          );
                                        }).toList(),
                                        onChanged: addValue.isCouponEditMode
                                            ? null
                                            : (selectedName) {
                                                if (selectedName != null) {
                                                  final match = addValue.couponSeriesList.firstWhere(
                                                    (s) => s.name.toUpperCase() == selectedName.toUpperCase(),
                                                  );
                                                  addValue.selectCouponSeries(match);
                                                }
                                              },
                                        validator: (val) {
                                          if (addValue.couponSeriesController.text.trim().isEmpty) {
                                            return 'Please select a series';
                                          }
                                          return null;
                                        },
                                        decoration: const InputDecoration(
                                          border: InputBorder.none,
                                          isDense: true,
                                          contentPadding: EdgeInsets.symmetric(vertical: 6),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              sizedBoxHT10,
                              buildTextField(
                                'Item Code',
                                'Item Code',
                                270,
                                null,
                                null,
                                addValue.itemCodeController,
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
                              sizedBoxHT10,
                              const CouponRegionFilterDropdown(),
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
                        sizedBoxWT15,


                        SizedBox(
                          width: 260,
                          child:
                          // addValue.productNameController.text.trim().isEmpty
                          //     ? const SizedBox.shrink()
                          //     :
                          const CouponProductSection(),

                        ),
                        Spacer(),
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


                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    color: Color(0xffF4F4F4),
                                  ),
                                  padding: const EdgeInsets.symmetric(horizontal: 12.0, ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Leaf Count', style: TextStyle(fontSize: 13,color: Color(0xff545454)),),
                                      TextFormField(
                                        readOnly: true,
                                        controller: functionProvider.getWaterPriceController(region.regionId),
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.only(left: 0),
                                          hintText: functionProvider.selectedCouponSeries != null
                                              ? functionProvider.selectedCouponSeries!.leafCount.toString()
                                              : "-",
                                          hintStyle: TextStyle(color: Colors.grey),
                                          border: OutlineInputBorder(borderSide: BorderSide.none),
                                        ),
                                        style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        validator: (value) {
                                          if (functionProvider.selectedCouponSeries == null &&
                                              (value == null || value.trim().isEmpty || value.trim() == '0')) {
                                            return 'Select a series';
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
                                      Text('Coupon Price', style: TextStyle(fontSize: 13,color: Color(0xff545454)),),
                                      TextFormField(
                                        controller: functionProvider.getPriceController(region.regionId),
                                        keyboardType: TextInputType.number,
                                        decoration: InputDecoration(
                                          contentPadding: EdgeInsets.only(left: 0),
                                          hintText: "315",hintStyle: TextStyle(color: Colors.grey),
                                          border: OutlineInputBorder(borderSide: BorderSide.none),
                                        ),
                                        style: TextStyle(fontSize: 16),
                                        validator: (value) {
                                          if (value == null || value.trim().isEmpty) {
                                            return 'Please enter coupon price';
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
                              functionProvider.clearCoupon();
                              provider.backToPreviousScreen();
                            })),
                        sizedBoxWT15,

                        Expanded(
                          child: PrimaryButton_Widget(
                              text: functionProvider.isCouponEditMode ? 'Update' : 'Add',
                              showLoader: addValue.isLoadingAddCoupon,
                              onPressed: addValue.isLoadingAddCoupon
                                  ? null
                                  : () async {
                                if (_formKey.currentState!.validate()) {
                                  final isEditMode = functionProvider.isCouponEditMode;

                                  if (!functionProvider.isCouponEditMode &&
                                      functionProvider.selectedProductImage == null) {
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
                                      _formKey.currentState?.reset();
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text(isEditMode
                                              ? 'Coupon updated successfully!'
                                              : 'Coupon added successfully!'),
                                          backgroundColor: Colors.green,
                                          behavior: SnackBarBehavior.floating,
                                          duration: const Duration(seconds: 2),
                                        ),
                                      );

                                      // Navigate after showing success message
                                      Future.delayed(const Duration(seconds: 1), () {
                                        if (mounted) {
                                          provider.backToPreviousScreen();
                                        }
                                      });
                                    }
                                  } catch (e) {
                                    print("Error in onPressed: $e");

                                    // Handle error in UI
                                    if (context.mounted) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('Failed to add coupon: ${e.toString()}'),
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

class CouponRegionFilterDropdown extends StatelessWidget {
  const CouponRegionFilterDropdown({super.key});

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
                                fontSize: 11,
                                color: Colors.grey[600],
                              ),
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



class CouponProductSection extends StatelessWidget {
  const CouponProductSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, _) {
        final selected = provider.selectedCouponProducts;

        if (selected.isNotEmpty) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...selected.map((product) => _SelectedProductTile(
                product: product,
                onEdit: () => _showEditProductDialog(context, provider, product),
                onRemove: () => provider.removeSelectedCouponProduct(
                    product['PRODUCT_ID']),
              )),

              TextButton.icon(
                onPressed: () => _showProductDialog(context, provider),
                icon: const Icon(Icons.add, size: 16),
                label: const Text('Add More Products',
                    style: TextStyle(fontSize: 13)),
              ),
            ],
          );
        }

        return SizedBox(
          width: 270,
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12),
              side: const BorderSide(color: Color(0xff5B5EFC)),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () => _showProductDialog(context, provider),
            icon: const Icon(Icons.add, color: Color(0xff5B5EFC)),
            label: const Text(
              'Add Product',
              style: TextStyle(color: Color(0xff5B5EFC), fontSize: 14),
            ),
          ),
        );
      },
    );
  }

  void _showProductDialog(BuildContext context, AdminProvider provider) {
    provider.fetchCouponProducts();
    showDialog(
      context: context,
      builder: (_) => const _CouponProductDialog(),
    );
  }

  void _showEditProductDialog(
      BuildContext context, AdminProvider provider, Map<String, dynamic> product) {
    showDialog(
      context: context,
      builder: (_) => _EditCouponProductDialog(product: product),
    );
  }
}

// ─── Selected Product Tile ───
class _SelectedProductTile extends StatelessWidget {
  final Map<String, dynamic> product;
  final VoidCallback onEdit;
  final VoidCallback onRemove;

  const _SelectedProductTile({
    required this.product,
    required this.onEdit,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 270,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xffF4F4F4),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product['NAME'] ?? '',
                  style: const TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w600),
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  'AED ${product['PRICE']}',
                  style:
                      const TextStyle(fontSize: 12, color: Color(0xff545454)),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: onEdit,
            child: const Tooltip(
              message: 'Edit Price',
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 4),
                child: Icon(Icons.edit, size: 16, color: Color(0xff5B5EFC)),
              ),
            ),
          ),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: onRemove,
            child: const Tooltip(
              message: 'Remove Product',
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 4),
                child: Icon(Icons.close, size: 18, color: Colors.red),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Edit Coupon Product Dialog ───
class _EditCouponProductDialog extends StatefulWidget {
  final Map<String, dynamic> product;

  const _EditCouponProductDialog({required this.product});

  @override
  State<_EditCouponProductDialog> createState() =>
      _EditCouponProductDialogState();
}

class _EditCouponProductDialogState extends State<_EditCouponProductDialog> {
  late TextEditingController _priceController;

  @override
  void initState() {
    super.initState();
    _priceController = TextEditingController(
      text: (widget.product['PRICE'] ?? '').toString(),
    );
  }

  @override
  void dispose() {
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        width: 350,
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Edit Product Price',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.close, size: 20),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              widget.product['NAME'] ?? '',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xff1A1A1A),
              ),
            ),
            if ((widget.product['CATEGORY'] ?? '').toString().isNotEmpty) ...[
              const SizedBox(height: 2),
              Text(
                widget.product['CATEGORY'].toString(),
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xff888888),
                ),
              ),
            ],
            const SizedBox(height: 16),
            const Text(
              'Price (AED)',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: const Color(0xffF4F4F4),
                borderRadius: BorderRadius.circular(8),
              ),
              child: TextField(
                controller: _priceController,
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  hintText: 'Enter Price (AED)',
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child:
                      const Text('Cancel', style: TextStyle(color: Colors.grey)),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff5B5EFC),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                  ),
                  onPressed: () {
                    final price =
                        double.tryParse(_priceController.text.trim()) ?? 0.0;
                    if (price < 0) return;
                    context.read<AdminProvider>().updateSelectedCouponProduct(
                          widget.product['PRODUCT_ID'],
                          price: price,
                        );
                    Navigator.pop(context);
                  },
                  child: const Text(
                    'Save',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CouponProductDialog extends StatefulWidget {
  const _CouponProductDialog();

  @override
  State<_CouponProductDialog> createState() => _CouponProductDialogState();
}

class _CouponProductDialogState extends State<_CouponProductDialog> {
  Map<String, dynamic>? _selectedProduct;
  final TextEditingController _priceController = TextEditingController();

  @override
  void dispose() {
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, _) {
        final products = provider.couponProductsList;
        final isLoading = provider.isLoadingCouponProducts;

        // Category group
        final Map<String, List<Map<String, dynamic>>> grouped = {};
        for (final p in products) {
          final cat = (p['PRODUCT_CATEGORY_NAME'] ?? 'Other').toString();
          grouped.putIfAbsent(cat, () => []);
          grouped[cat]!.add(p);
        }

        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: SizedBox(
            width: 400,
            height: 500,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Header ──
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const Text(
                        'Select Product',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(Icons.close),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),

                // ── Product List ──
                Expanded(
                  child: isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : products.isEmpty
                      ? const Center(child: Text('No products found'))
                      : ListView(
                    padding: const EdgeInsets.all(8),
                    children: grouped.entries.map((entry) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Category Header
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                vertical: 6, horizontal: 4),
                            child: Text(
                              entry.key,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: Color(0xff545454),
                              ),
                            ),
                          ),

                          // Products
                          ...entry.value.map((product) {
                            final isSelected = _selectedProduct?['PRODUCT_ID'] ==
                                product['PRODUCT_ID'];

                            final alreadySelected = provider.selectedCouponProducts
                                .any((p) => p['PRODUCT_ID'] == product['PRODUCT_ID']);

                            return GestureDetector(
                              onTap: alreadySelected
                                  ? null
                                  : () {
                                setState(() {
                                  _selectedProduct = product;
                                  _priceController.clear();
                                });
                              },
                              child: Container(
                                margin: const EdgeInsets.only(bottom: 6),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 10),
                                decoration: BoxDecoration(
                                  color: alreadySelected
                                      ? const Color(0xffE8E8E8)
                                      : isSelected
                                      ? const Color(0xffE8EFFE)
                                      : const Color(0xffF4F4F4),
                                  borderRadius: BorderRadius.circular(8),
                                  border: isSelected
                                      ? Border.all(
                                      color: const Color(0xff5B5EFC),
                                      width: 1.5)
                                      : null,
                                ),
                                child: Row(
                                  children: [
                                    // Product Image
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(6),
                                      child: Image.network(
                                        (product['PRODUCT_IMAGE'] ?? '').toString().replaceAll('https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/', ''),
                                        width: 40,
                                        height: 40,
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) => Container(
                                          width: 40,
                                          height: 40,
                                          color: Colors.grey[200],
                                          child: const Icon(Icons.image, size: 20),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),

                                    // Product Name
                                    Expanded(
                                      child: Text(
                                        product['PRODUCT_NAME'] ?? '',
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500,
                                          color: alreadySelected
                                              ? Colors.grey
                                              : Colors.black,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),

                                    if (alreadySelected)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: Colors.grey[300],
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: const Text(
                                          'Added',
                                          style: TextStyle(
                                              fontSize: 10, color: Colors.grey),
                                        ),
                                      )
                                    else if (isSelected)
                                      const Icon(
                                        Icons.check_circle,
                                        color: Color(0xff5B5EFC),
                                        size: 18,
                                      ),
                                  ],
                                ),
                              ),
                            );
                          }),
                        ],
                      );
                    }).toList(),
                  ),
                ),

                if (_selectedProduct != null) ...[
                  const Divider(height: 1),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xffF4F4F4),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: TextField(
                              controller: _priceController,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                hintText: 'Enter Price (AED)',
                                border: OutlineInputBorder(
                                    borderSide: BorderSide.none),
                                contentPadding: EdgeInsets.zero,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xff5B5EFC),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                          ),
                          onPressed: () {
                            final price = double.tryParse(
                                _priceController.text.trim()) ??
                                0.0;
                            if (price <= 0) return;
                            provider.addSelectedCouponProduct(
                                _selectedProduct!, price);
                            Navigator.pop(context);
                          },
                          child: const Text(
                            'OK',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}