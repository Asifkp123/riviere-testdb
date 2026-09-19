import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import '../../../../../Sales Executive/models/customerDetailsModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';


import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Branch Manager (web)/views/sales/customers/customersScreen_BM.dart';
import '../../../../../Sales Executive/widgets/petBottleEnquiry_Widget.dart';

class UpdateFOCAndPriceScreen extends StatefulWidget {
  final CustomerDetailsModel customerData;
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String? staffType;

  const UpdateFOCAndPriceScreen({
    super.key,
    required this.customerData,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    this.staffType,
  });

  @override
  State<UpdateFOCAndPriceScreen> createState() => _UpdateFOCAndPriceScreenState();
}

class OriginalProductValues {
  final double price;
  final double salesCount;
  final double focCount;

  OriginalProductValues({
    required this.price,
    required this.salesCount,
    required this.focCount,
  });
}

class _UpdateFOCAndPriceScreenState extends State<UpdateFOCAndPriceScreen> {
  double? _originalFocQuantity;
  double? _originalMarketingFocQuantity;
  double? _originalCustomerPrice;
  final Map<String, OriginalProductValues> _originalPetBottles = {};
  final Set<TextEditingController> _listenedControllers = {};

  double _parseValue(dynamic val) {
    if (val == null) return 0.0;
    if (val is num) return val.toDouble();
    if (val is String) {
      final clean = val.trim();
      if (clean.isEmpty) return 0.0;
      return double.tryParse(clean) ?? 0.0;
    }
    return 0.0;
  }

  void _onTextChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  void _updateListeners(SalesExecutiveProvider exe) {
    final List<TextEditingController> targetControllers = [
      exe.enquiryCustomerFOCBottleCt,
      exe.enquiryCustomerMarketingFOCBottleCt,
      exe.enquiryCustomerPriceUpdateRequestCt,
    ];

    for (var item in exe.petBottleList) {
      targetControllers.add(item.priceController);
      targetControllers.add(item.salesCountController);
      targetControllers.add(item.focController);
    }

    // Remove listeners from controllers no longer in the target list
    final toRemove = _listenedControllers.difference(targetControllers.toSet());
    for (var controller in toRemove) {
      controller.removeListener(_onTextChanged);
    }
    _listenedControllers.removeAll(toRemove);

    // Add listeners to new controllers
    for (var controller in targetControllers) {
      if (!_listenedControllers.contains(controller)) {
        controller.addListener(_onTextChanged);
        _listenedControllers.add(controller);
      }
    }
  }

  bool _areRequiredFieldsEmpty(SalesExecutiveProvider exe) {
    if (exe.enquiryCustomerPriceUpdateRequestCt.text.trim().isEmpty) {
      return true;
    }
    for (var item in exe.petBottleList) {
      if (item.isSelected && item.priceController.text.trim().isEmpty) {
        return true;
      }
    }
    return false;
  }

  bool _hasChanges(SalesExecutiveProvider exe) {
    if (_parseValue(exe.enquiryCustomerPriceUpdateRequestCt.text) != _originalCustomerPrice) {
      return true;
    }
    if (_parseValue(exe.enquiryCustomerFOCBottleCt.text) != _originalFocQuantity) {
      return true;
    }
    if (_parseValue(exe.enquiryCustomerMarketingFOCBottleCt.text) != _originalMarketingFocQuantity) {
      return true;
    }

    for (var item in exe.petBottleList) {
      if (item.isSelected) {
        final orig = _originalPetBottles[item.productId];
        if (orig != null) {
          final currentPrice = _parseValue(item.priceController.text);
          final currentSales = _parseValue(item.salesCountController.text);
          final currentFoc = _parseValue(item.focController.text);

          if (currentPrice != orig.price ||
              currentSales != orig.salesCount ||
              currentFoc != orig.focCount) {
            return true;
          }
        } else {
          // Dynamic fallback if original values were not initialized in initState
          _originalPetBottles[item.productId] = OriginalProductValues(
            price: _parseValue(item.priceController.text),
            salesCount: _parseValue(item.salesCountController.text),
            focCount: _parseValue(item.focController.text),
          );
        }
      }
    }

    return false;
  }

  void _updateOriginalValues(SalesExecutiveProvider exe) {
    _originalFocQuantity = _parseValue(exe.enquiryCustomerFOCBottleCt.text);
    _originalMarketingFocQuantity = _parseValue(exe.enquiryCustomerMarketingFOCBottleCt.text);
    _originalCustomerPrice = _parseValue(exe.enquiryCustomerPriceUpdateRequestCt.text);

    _originalPetBottles.clear();
    for (var item in exe.petBottleList) {
      _originalPetBottles[item.productId] = OriginalProductValues(
        price: _parseValue(item.priceController.text),
        salesCount: _parseValue(item.salesCountController.text),
        focCount: _parseValue(item.focController.text),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    final exe = Provider.of<SalesExecutiveProvider>(context, listen: false);
    exe.enquiryCustomerFOCBottleCt.text =
        widget.customerData.approvedFocBottles.toString();
    exe.enquiryCustomerMarketingFOCBottleCt.text =
        (widget.customerData.approvedMarketingFocBottles ?? 0).toString();
    exe.enquiryCustomerPriceUpdateRequestCt.text =
        widget.customerData.customerPrice.toString();
    exe.fetchWaterPriceByRegion(regionName: widget.customerData.region);

    // Initialize original values
    _updateOriginalValues(exe);
  }

  @override
  void dispose() {
    for (var controller in _listenedControllers) {
      controller.removeListener(_onTextChanged);
    }
    _listenedControllers.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final exe = Provider.of<SalesExecutiveProvider>(context, listen: true);
    _updateListeners(exe);

    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteF1F1,
      appBar: AppBar(
        title: Text_Widget(
          text: 'Update FOC & Price',
          fontSize: 18,
          fontweight: wt600,
        ),
        backgroundColor: whiteFFFF,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: black1111),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSection(
              title: "Customer Details",
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text_Widget(
                    text: widget.customerData.customerName,
                    fontSize: 16,
                    fontweight: wt600,
                    color: blue3F9D,
                  ),
                  sizedBoxHT5,
                  Text_Widget(
                    text: "ID: ${widget.customerData.customerId}",
                    fontSize: 12,
                    color: grey9B9B,
                  ),
                ],
              ),
            ),
            sizedBoxHT20,
            _buildSection(
              title: "Pet Bottle Products",
              child: PetBottleEnquiry_Widget_New(),
            ),
            sizedBoxHT20,
            _buildSection(
              title: "FOC Details",
              child: Column(
                children: [
                  _buildInputField(
                    label: "FOC Quantity",
                    controller: exe.enquiryCustomerFOCBottleCt,
                    keyboardType: TextInputType.number,
                    hint: "Enter FOC Quantity",
                  ),
                  sizedBoxHT15,
                  _buildInputField(
                    label: "Marketing FOC Quantity",
                    controller: exe.enquiryCustomerMarketingFOCBottleCt,
                    keyboardType: TextInputType.number,
                    hint: "Enter M-FOC Quantity",
                  ),
                ],
              ),
            ),
            sizedBoxHT20,
            _buildSection(
              title: "Pricing Details",
              child: _buildInputField(
                label: "Customer Price (AED)",
                controller: exe.enquiryCustomerPriceUpdateRequestCt,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                hint: "Enter Customer Price",
              ),
            ),
            sizedBoxHT40,
            exe.isSavingFOC
                ? const Center(child: CircularProgressIndicator(color: blue3F9D))
                : PrimaryButton_Widget(
                    onPressed: (_hasChanges(exe) && !_areRequiredFieldsEmpty(exe))
                        ? () async {
                            showDialog(
                              context: context,
                              barrierDismissible: false,
                              builder: (context) => const Dialog(
                                backgroundColor: Colors.transparent,
                                elevation: 0,
                                child: Center(
                                  child: CircularProgressIndicator(color: blue3F9D),
                                ),
                              ),
                            );
                            print("enquiryId: ${widget.customerData.enquiryId}");
                            print("customerId: ${widget.customerData.customerId}");

                            /*
                            // ==================== PREVIOUS CODE (COMMENTED OUT) ====================
                            if (exe.discountedPetBottleList.isNotEmpty) {
                              for (var item in exe.discountedPetBottleList) {
                                print("Productsssssssssssss: ${item.productName} Price: ${item.price} FetchedPrice: ${item.fetchedPrice}");
                              }
                              exe.enquiryCustomerNameCt.text = widget.customerData.customerName;
                              exe.customerPhoneControllers[0].text = widget.customerData.customerPhone;
                              exe.enquiryCustomerEmailCt.text = widget.customerData.email ?? '';
                              exe.enquiryCustomerStreetCt.text = widget.customerData.streetName ?? '';
                              exe.enquiryCustomerMainRoadCt.text = widget.customerData.mainRoad ?? '';
                              exe.enquiryCustomerLandmarkCt.text = widget.customerData.landmark ?? '';
                              exe.enquiryCustomerBuildingNameCt.text = widget.customerData.buildingName ?? '';
                              exe.enquiryCustomerBuildingNumberCt.text = widget.customerData.buildingNumber ?? '';
                              exe.enquiryCustomerBuildingSectionCt.text = widget.customerData.section ?? '';
                              exe.enquiryCustomerBuildingIdCt.text = widget.customerData.buildingId ?? '';
                              exe.enquiryCustomerFloorCt.text = widget.customerData.floor ?? '';
                              exe.enquiryCustomerRoomNumberCt.text = widget.customerData.roomNumber ?? '';
                              exe.enquiryCustomerLocationCt.text = widget.customerData.location ?? '';
                              exe.enquiryCustomerWaterPriceCt.text = widget.customerData.customerPrice.toString();
                              exe.enquiryCustomerBuildingLocationCt.text = widget.customerData.buildingLocation ?? '';
                              exe.enquiryCustomerRequiredBottleCt.text = widget.customerData.requiredBottles.toString();
                              exe.enquiryTrnNumberController.text = widget.customerData.trnNumber ?? '';
                              exe.enquiryCustomerWhatsappCt.text = widget.customerData.whatsappNumber ?? '';
                              exe.isBachelor = widget.customerData.isBachelor == "YES";
                              exe.isExistingCustomer = widget.customerData.isExistingCustomer == "YES";
                              exe.isPetBottleCustomer = widget.customerData.isPetBottleCustomer == "YES";
                              exe.isCreditCustomer = widget.customerData.isCreditCustomer == "YES";
                              // exe.isSameAsMobile = widget.customerData.sameAsMobile == "YES";
                              exe.selectedCustomerCategory = widget.customerData.classification ?? '';
                              exe.enquiryBuildingLocationLatitude = widget.customerData.latitude ?? 0.0;
                              exe.enquiryBuildingLocationLongitude = widget.customerData.longitude ?? 0.0;
                              final String docId = widget.customerData.enquiryId.isNotEmpty
                                  ? widget.customerData.enquiryId
                                  : widget.customerData.customerId.replaceFirst("CT", "EN");
                              await exe.addPetBottleDiscountRequest(
                                context,
                                'SAVE',
                                widget.customerData.route,
                                widget.customerData.region,
                                widget.customerData.regionId,
                                widget.addedByName,
                                widget.addedById,
                                widget.addedByPhone,
                                docId,
                                'Save',
                                'UPDATE_SCREEN',
                                widget.customerData.customerId,
                                '',
                                false,
                              );
                            }

                            await exe.saveFocBottleDetails(
                              context: context,
                              userId: widget.addedById,
                              userName: widget.addedByName,
                              userPhone: widget.addedByPhone,
                              customerId: widget.customerData.customerId,
                              enquiryId: widget.customerData.enquiryId,
                              initialFoc: widget.customerData.approvedFocBottles,
                              initialMfoc: widget.customerData.approvedMarketingFocBottles ?? 0,
                              initialPrice: widget.customerData.customerPrice,
                            );
                            // ======================================================================
                            */

                            // ==================== NEW UPDATED CODE ====================
                            if (exe.regionWaterPrice == 0.0) {
                              await exe.fetchWaterPriceByRegion(regionName: widget.customerData.region);
                            }
                            final double regionalWaterPrice = exe.regionWaterPrice;
                            final double newCustomerPrice = double.tryParse(exe.enquiryCustomerPriceUpdateRequestCt.text) ?? widget.customerData.customerPrice;

                            // --- PET BOTTLE PRODUCTS ---
                            var selectedPetBottles = exe.petBottleList.where((p) => p.isSelected).toList();
                            List<dynamic> reducedPetBottles = [];
                            List<dynamic> directPetBottles = [];

                            for (var item in selectedPetBottles) {
                              double fetched = item.fetchedPrice ?? item.price;
                              if (item.price < fetched) {
                                reducedPetBottles.add(item);
                              } else {
                                directPetBottles.add(item);
                              }
                            }

                            // 1. Direct add for Pet Bottle Products >= regional price
                            if (directPetBottles.isNotEmpty) {
                              Map<String, dynamic> directProductsMap = {};
                              for (var item in directPetBottles) {
                                directProductsMap[item.productName] = {
                                  'PRODUCT_ID': item.productId,
                                  'NAME': item.productName,
                                  'PRICE': item.price,
                                  'QUANTITY': item.salesCount,
                                  'FOC_QUANTITY': item.focCount,
                                  'FOC_APPROVAL_STATUS': 'APPROVED',
                                  'APPROVAL_STATUS': 'APPROVED',
                                  'ORIGINAL_PRICE': item.fetchedPrice ?? item.price,
                                  'PLAN': item.plans,
                                  'CATEGORY': item.productCategory,
                                };
                              }
                              await FirebaseFirestore.instance
                                  .collection("CUSTOMERS")
                                  .doc(widget.customerData.customerId)
                                  .set({
                                'PRODUCTS': directProductsMap,
                                'CUSTOMER_CODE': widget.customerData.customerCode,
                              }, SetOptions(merge: true));
                            }

                            // 2. Send Discount Request ONLY for Pet Bottle Products < regional price
                            if (reducedPetBottles.isNotEmpty) {
                              exe.enquiryCustomerNameCt.text = widget.customerData.customerName;
                              if (exe.customerPhoneControllers.isNotEmpty) {
                                exe.customerPhoneControllers[0].text = widget.customerData.customerPhone;
                              }
                              exe.enquiryCustomerEmailCt.text = widget.customerData.email ?? '';
                              exe.enquiryCustomerStreetCt.text = widget.customerData.streetName ?? '';
                              exe.enquiryCustomerMainRoadCt.text = widget.customerData.mainRoad ?? '';
                              exe.enquiryCustomerLandmarkCt.text = widget.customerData.landMark ?? '';
                              exe.enquiryCustomerBuildingNameCt.text = widget.customerData.buildingName ?? '';
                              exe.enquiryCustomerBuildingNumberCt.text = widget.customerData.buildingNumber ?? '';
                              exe.enquiryCustomerBuildingSectionCt.text = widget.customerData.section ?? '';
                              exe.enquiryCustomerBuildingIdCt.text = widget.customerData.buildingId ?? '';
                              exe.enquiryCustomerFloorCt.text = widget.customerData.floor ?? '';
                              exe.enquiryCustomerRoomNumberCt.text = widget.customerData.roomNumber ?? '';
                              exe.enquiryCustomerLocationCt.text = widget.customerData.location ?? '';
                              exe.enquiryCustomerWaterPriceCt.text = widget.customerData.customerPrice.toString();
                              exe.enquiryCustomerBuildingLocationCt.text = widget.customerData.buildingLocation ?? '';
                              exe.enquiryCustomerRequiredBottleCt.text = widget.customerData.requiredBottles.toString();
                              exe.enquiryTrnNumberController.text = widget.customerData.trnNumber ?? '';
                              exe.enquiryCustomerWhatsappCt.text = widget.customerData.whatsappNumber ?? '';
                              exe.isBachelor = widget.customerData.isBachelor == "YES";
                              exe.isExistingCustomer = widget.customerData.isExistingCustomer == "YES";
                              exe.isPetBottleCustomer = widget.customerData.isPetBottleCustomer == "YES";
                              exe.isCreditCustomer = widget.customerData.isCreditCustomer == "YES";
                              exe.selectedCustomerCategory = widget.customerData.classification ?? '';
                              exe.enquiryBuildingLocationLatitude = widget.customerData.latitude ?? 0.0;
                              exe.enquiryBuildingLocationLongitude = widget.customerData.longitude ?? 0.0;
                              final String docId = widget.customerData.enquiryId.isNotEmpty
                                  ? widget.customerData.enquiryId
                                  : widget.customerData.customerId.replaceFirst("CT", "EN");

                              var backupList = List.from(exe.discountedPetBottleList);
                              exe.discountedPetBottleList = List.from(reducedPetBottles.cast());

                              await exe.addPetBottleDiscountRequest(
                                context,
                                'SAVE',
                                widget.customerData.route,
                                widget.customerData.region,
                                widget.customerData.regionId,
                                widget.addedByName,
                                widget.addedById,
                                widget.addedByPhone,
                                docId,
                                'Save',
                                'UPDATE_SCREEN',
                                widget.customerData.customerId,
                                '',
                                false,
                              );

                              exe.discountedPetBottleList = List.from(backupList.cast());
                            }

                            // --- 5-GALLON WATER / CUSTOMER PRICE ---
                            double? initialPriceForSaveFoc;
                            if (newCustomerPrice >= regionalWaterPrice) {
                              // Directly update price in CUSTOMERS collection if changed
                              if (newCustomerPrice != widget.customerData.customerPrice) {
                                await FirebaseFirestore.instance
                                    .collection("CUSTOMERS")
                                    .doc(widget.customerData.customerId)
                                    .update({
                                  "CUSTOMER_PRICE": newCustomerPrice,
                                  "CURRENT_PRICE": newCustomerPrice,
                                  "CUSTOMER_CODE": widget.customerData.customerCode,
                                });
                                if (widget.customerData.enquiryId.isNotEmpty) {
                                  await FirebaseFirestore.instance
                                      .collection("ENQUIRIES")
                                      .doc(widget.customerData.enquiryId)
                                      .update({
                                    "CUSTOMER_PRICE": newCustomerPrice,
                                    "CUSTOMER_CODE": widget.customerData.customerCode,
                                  }).catchError((_) {});
                                }
                              }
                              // Passing initialPrice == newCustomerPrice prevents saveFocBottleDetails from creating a price discount approval request
                              initialPriceForSaveFoc = newCustomerPrice;
                            } else {
                              // Price reduced below regional price: request will be sent in saveFocBottleDetails
                              initialPriceForSaveFoc = widget.customerData.customerPrice;
                            }

                            final prefs = await SharedPreferences.getInstance();
                            final String staffType = (widget.staffType != null && widget.staffType!.isNotEmpty)
                                ? widget.staffType!
                                : (prefs.getString('job_role') ??
                                    prefs.getString('staffJobRole') ??
                                    prefs.getString('loginType') ??
                                    exe.staffType);

                            await exe.saveFocBottleDetails(
                              context: context,
                              userId: widget.addedById,
                              userName: widget.addedByName,
                              userPhone: widget.addedByPhone,
                              customerId: widget.customerData.customerId,
                              enquiryId: widget.customerData.enquiryId,
                              initialFoc: widget.customerData.approvedFocBottles,
                              initialMfoc: widget.customerData.approvedMarketingFocBottles ?? 0,
                              initialPrice: initialPriceForSaveFoc,
                              staffType: staffType,
                            );

                            // 🔔 Send notification to Sales Manager if customer price or pet bottle price was edited
                            bool isCustomerPriceEdited = newCustomerPrice != widget.customerData.customerPrice;
                            bool isPetBottlePriceEdited = reducedPetBottles.isNotEmpty;

                            if (isCustomerPriceEdited || isPetBottlePriceEdited) {
                              try {
                                await exe.sendEnquiryNotificationToSalesManager(
                                  regionId: widget.customerData.regionId.isNotEmpty
                                      ? widget.customerData.regionId
                                      : widget.customerData.region,
                                  regionName: widget.customerData.region,
                                  routeNo: widget.customerData.route,
                                  customerName: widget.customerData.customerName,
                                  customerId: widget.customerData.customerId,
                                  callType: "DISCOUNT_WATER_PRICE",
                                  notificationTitle: "Water Price Change Requested",
                                  assignedByName: widget.addedByName,
                                  customEnteredPrice: newCustomerPrice,
                                );
                              } catch (e) {
                                print("⚠️ Error sending price notification to Sales Manager: $e");
                              }
                            }

                            // 🔔 Send notification to Sales Manager if FOC or M-FOC quantity was edited
                            int newFoc = int.tryParse(exe.enquiryCustomerFOCBottleCt.text) ?? 0;
                            int newMfoc = int.tryParse(exe.enquiryCustomerMarketingFOCBottleCt.text) ?? 0;
                            bool isFocEdited = newFoc != widget.customerData.approvedFocBottles;
                            bool isMfocEdited = newMfoc != (widget.customerData.approvedMarketingFocBottles ?? 0);

                            if (isFocEdited || isMfocEdited) {
                              try {
                                await exe.sendEnquiryNotificationToSalesManager(
                                  regionId: widget.customerData.regionId.isNotEmpty
                                      ? widget.customerData.regionId
                                      : widget.customerData.region,
                                  regionName: widget.customerData.region,
                                  routeNo: widget.customerData.route,
                                  customerName: widget.customerData.customerName,
                                  customerId: widget.customerData.customerId,
                                  callType: "FOC_REQUEST",
                                  notificationTitle: "FOC Requested",
                                  assignedByName: widget.addedByName,
                                );
                              } catch (e) {
                                print("⚠️ Error sending FOC notification to Sales Manager: $e");
                              }
                            }
                            // ==========================================================

                            // Explicit fetch calls for the UI to reflect changes (synced with provider)
                            await exe.getCustomerDetailsFromCustomers(widget.customerData.customerId);
                            exe.fetchFocRequestStatus(widget.customerData.customerId);
                            exe.fetchMarketingFocRequestStatus(widget.customerData.customerId);
                            exe.fetchPriceApprovalStatus(widget.customerData.customerId, widget.customerData.enquiryId);
                            exe.fetchPetBottleDiscountProducts(widget.customerData.customerId);
                            if (mounted) Navigator.pop(context);
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Details updated successfully'),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            }
                            for (var item in exe.petBottleList) {
                              item.isSelected = false;
                              item.salesCountController.clear();
                              // item.priceController.clear();
                              item.focController.clear();
                              item.salesCount = 0;
                              item.price = 0.0;
                            }
                            _updateOriginalValues(exe);
                            if (mounted) {
                              setState(() {});
                            }
                          }
                        : null,
                    backgroundColor: (_hasChanges(exe) && !_areRequiredFieldsEmpty(exe))
                        ? blue3F9D
                        : grey9B9B,
                    text: "Save Changes",
                    width: width,
                  ),
            sizedBoxHT30,
            Consumer<SalesExecutiveProvider>(
              builder: (context, salesExePro, child) {
                // Show "Recent Requests" heading only if there's at least one request across any category
                final petDiscountMap = salesExePro.petBottleDiscountProducts ??
                    salesExePro.petBottleFocProducts;
                if (salesExePro.focRequestsList.isEmpty &&
                    salesExePro.marketingFocRequestsList.isEmpty &&
                    salesExePro.priceApprovalRequestsList.isEmpty &&
                    (petDiscountMap == null || petDiscountMap.isEmpty)) {
                  return const SizedBox();
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text_Widget(
                      text: "Recent Requests",
                      fontSize: font16,
                      fontweight: wt600,
                    ),
                    sizedBoxHT15,
                    // List FOC Requests
                    ...salesExePro.focRequestsList.map((data) => _buildRequestCard(
                          title: "FOC Request",
                          value: "${data['NUMBER_OF_BOTTLES']} Bottles",
                          status: data['STATUS'] ?? 'PENDING',
                          date: data['ADDED_DATE'],
                        )),

                    // List Marketing FOC Requests
                    ...salesExePro.marketingFocRequestsList.map((data) => _buildRequestCard(
                          title: "Marketing FOC",
                          value: "${data['NUMBER_OF_BOTTLES']} Bottles",
                          status: data['STATUS'] ?? 'PENDING',
                          date: data['ADDED_DATE'],
                        )),

                    // List Price Approval Requests
                    ...salesExePro.priceApprovalRequestsList.map((data) => _buildRequestCard(
                          title: "Price Approval",
                          value: "${data['DISCOUNT_PRICE']} AED",
                          status: data['APPROVAL_STATUS'] ?? 'PENDING',
                          date: data['ADDED_DATE'],

                        )),

                    if (petDiscountMap != null)
                      ...petDiscountMap.entries.map((entry) {
                        final product = entry.value as Map<String, dynamic>;
                        return _buildRequestCardPet(
                          title: "Pet Bottle - ${product['PRODUCT_NAME'] ?? ''}",
                          value: "Actual: ${product['ACTUAL_PRICE'] ?? 0} AED → Requested: ${product['PRODUCT_PRICE'] ?? 0} AED | Qty: 1",
                          status: product['APPROVAL_STATUS'] ?? 'PENDING',
                          date: null,
                        );
                      }),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRequestCard({
    required String title,
    required String value,
    required String status,
    dynamic date,
  }) {
    Color? statusColor;
    switch (status.toUpperCase()) {
      case 'APPROVED':
        statusColor = greenCB00;
        break;
      case 'REJECTED':
        statusColor = red30000;
        break;
      default:
        statusColor = yellowD300;
    }

    String formattedDate = "N/A";
    if (date != null) {
      if (date is Timestamp) {
        formattedDate = DateFormat('dd MMM yyyy, hh:mm a').format(date.toDate());
      } else if (date is DateTime) {
        formattedDate = DateFormat('dd MMM yyyy, hh:mm a').format(date);
      }
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: greyEBEB, width: 0.5),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: statusColor!.withOpacity(0.1),
            radius: 20,
            child: Icon(Icons.history, color: statusColor, size: 20),
          ),
          sizedBoxWT15,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(text: title, fontweight: wt600, fontSize: font14),
                    Text_Widget(
                      text: status.toUpperCase(),
                      fontSize: font10,
                      fontweight: wt700,
                      color: statusColor,
                    ),
                  ],
                ),
                sizedBoxHT5,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text_Widget(text: value, fontSize: font13, color: blue3F9D, fontweight: wt500),
                    Text_Widget(text: formattedDate, fontSize: font11, color: grey9B9B),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildRequestCardPet({
    required String title,
    required String value,
    required String status,
    dynamic date,
  }) {
    Color? statusColor;
    switch (status.toUpperCase()) {
      case 'APPROVED':
        statusColor = greenCB00;
        break;
      case 'REJECTED':
        statusColor = red30000;
        break;
      default:
        statusColor = yellowD300;
    }

    String formattedDate = "N/A";
    if (date != null) {
      if (date is Timestamp) {
        formattedDate = DateFormat('dd MMM yyyy, hh:mm a').format(date.toDate());
      } else if (date is DateTime) {
        formattedDate = DateFormat('dd MMM yyyy, hh:mm a').format(date);
      }
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: greyEBEB, width: 0.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: statusColor!.withOpacity(0.1),
            radius: 20,
            child: Icon(Icons.history, color: statusColor, size: 20),
          ),
          sizedBoxWT15,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title + Status — UNCHANGED
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text_Widget(
                        text: title,
                        fontweight: wt600,
                        fontSize: font14,
                      ),
                    ),
                    Text_Widget(
                      text: status.toUpperCase(),
                      fontSize: font10,
                      fontweight: wt700,
                      color: statusColor,
                    ),
                  ],
                ),
                sizedBoxHT5,

                Text_Widget(
                  text: value,
                  fontSize: font13,
                  color: blue3F9D,
                  fontweight: wt500,
                ),
                // ✅ Date — downside
                if (formattedDate != "N/A")
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text_Widget(
                      text: formattedDate,
                      fontSize: font11,
                      color: grey9B9B,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildSection({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: title,
            fontSize: 14,
            fontweight: wt600,
            color: grey9B9B,
          ),
          const Divider(height: 24),
          child,
        ],
      ),
    );
  }

  Widget _buildInputField({
    required String label,
    required TextEditingController controller,
    required TextInputType keyboardType,
    required String hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text_Widget(text: label, fontSize: 13, fontweight: wt500),
        sizedBoxHT10,
        Container(
          decoration: BoxDecoration(
            color: greyF4F5,
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: grey9B9B, fontSize: 14),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
          ),
        ),
      ],
    );
  }
}
