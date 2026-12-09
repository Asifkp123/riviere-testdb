import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import '../../Controllers/CustomerCareWebMainProvider.dart';
import '../../Widgets/AddotherProduct_DropDown.dart';
import '../../Widgets/PaymentType_Widget.dart';
import '../../Widgets/assignto_chckbox.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../Constants/my_functions.dart';
import '../../Controllers/activityLogsProvider.dart';
import '../../Widgets/AssignCheckBoxForCustomer.dart';
import '../../Widgets/save_draft_button.dart';
import '../../Widgets/clear_draft_button.dart';
import '../../modalClass/jobRoles.dart';
import 'package:riviere/Models/callBackModel.dart';

class PhoneOrderPage_CustomerCareWeb extends StatefulWidget {
  String region, cusID, docID, routeId, routeNo;
  int cusDsrBottles;
  bool isEdit;
  bool isEditDetails;
  bool isReassign;
  String? customerCode;

  PhoneOrderPage_CustomerCareWeb({
    super.key,
    required this.region,
    required this.cusID,
    required this.docID,
    required this.isEdit,
    required this.routeId,
    required this.routeNo,
    required this.cusDsrBottles,
    required this.isEditDetails,
    this.isReassign = false,
    this.customerCode,
  });

  @override
  State<PhoneOrderPage_CustomerCareWeb> createState() =>
      _PhoneOrderPageCustomerCareWebState();
}

class _PhoneOrderPageCustomerCareWebState
    extends State<PhoneOrderPage_CustomerCareWeb> {
  final _formKey = GlobalKey<FormState>();
  bool _hasUserEdited = false;

  @override
  void initState() {
    super.initState();
    print("📱 initState - isEdit=${widget.isEdit}");

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final careProvider = context.read<CustomerCareWebMainProvider>();
      if (!widget.isEdit && !widget.isReassign) {
        careProvider.clearPhoneOrderFormData();
      }
      careProvider.regionName = widget.region;
      careProvider.selectedPhoneOrderRegionName = widget.region;
      careProvider.routeController.clear();
      careProvider.ensureFilledFiveGallonSelected(region: widget.region);
      careProvider.resetAddOtherProducts();
      careProvider.listenToStoreInventoryStock(
        region: widget.region,
        customerId: widget.cusID,
        routeId: widget.routeId,
      );
      if (!widget.isEdit && !widget.isReassign) {
        _loadDraftIfExists();
      }
    });
    // Small delay to ensure provider data is ready
    if (widget.isEdit) {
      Future.delayed(const Duration(milliseconds: 100), () {
        if (mounted) {
          setState(() {
            print("📱 initState - Forcing rebuild after delay");
          });
        }
      });
    }
  }

  @override
  void dispose() {
    context.read<CustomerCareWebMainProvider>().cancelStoreInventoryStockListener();
    super.dispose();
  }

  Future<void> _loadDraftIfExists() async {
    final provider =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    await provider.loadPhoneOrderDraft(
      widget.cusID,
      shouldAbort: () => !mounted || _hasUserEdited,
    );
  }

  Future<void> _saveDraft() async {
    _hasUserEdited = true;
    final provider =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    final error = await provider.savePhoneOrderDraft(widget.cusID);
    if (!mounted) return;
    if (error == null) {
      final screenWidth = MediaQuery.of(context).size.width;
      final leftMargin = (screenWidth - 320).clamp(16.0, double.infinity);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Draft saved successfully'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.only(left: leftMargin, right: 20, bottom: 20),
          duration: const Duration(seconds: 2),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  Future<void> _clearDraft() async {
    final confirmed = await showClearDraftConfirmationDialog(context);
    if (!confirmed || !mounted) return;
    final provider =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    final result = await provider.clearCustomerCareDraft(
      page: 'PHONE_ORDER',
      cusId: widget.cusID,
    );
    if (!mounted) return;
    switch (result) {
      case ClearDraftResult.deleted:
        provider.clearPhoneOrder();
        provider.clearPhoneOrderFormData();
        setState(() {
          _hasUserEdited = false;
        });
        showDraftFeedbackSnackBar(
          context,
          message: 'Draft cleared successfully',
          backgroundColor: Colors.green,
        );
        break;
      case ClearDraftResult.noDraftFound:
        showDraftFeedbackSnackBar(
          context,
          message: 'No saved draft found',
          backgroundColor: Colors.orange,
        );
        break;
      case ClearDraftResult.error:
        showDraftFeedbackSnackBar(
          context,
          message: 'Failed to clear draft',
          backgroundColor: Colors.red,
          durationSeconds: 3,
        );
        break;
    }
  }

  void _clearAndClose() {
    if (!widget.isEdit && !widget.isReassign) {
      try {
        final provider =
            Provider.of<CustomerCareWebMainProvider>(context, listen: false);
        provider.clearPhoneOrder();
        provider.clearPhoneOrderFormData();
      } catch (e) {
        debugPrint('Error clearing phone order state: $e');
      }
    }
    back(context);
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    const formElementWidth = 800.0;

    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Consumer<CustomerCareWebMainProvider>(
        builder: (context1, value, child) {
          final effectiveRegion = (value.selectedPhoneOrderRegionName != null &&
                  value.selectedPhoneOrderRegionName!.isNotEmpty)
              ? value.selectedPhoneOrderRegionName!
              : widget.region;
          if (value.currentStockRegion != null &&
              value.currentStockRegion!.toLowerCase() != effectiveRegion.toLowerCase()) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              value.listenToStoreInventoryStock(
                region: effectiveRegion,
                regionId: value.selectedPhoneOrderRegionId,
                customerId: widget.cusID,
                routeId: widget.routeId,
              );
            });
          }
          return Scaffold(
            backgroundColor: whiteF7F7,
            body: SingleChildScrollView(
              child: Column(
                children: [
                  sizedBoxHT10,
                  Container(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 25, vertical: 10),
                    height: 52,
                    padding: const EdgeInsets.symmetric(),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: _clearAndClose,
                            child: const Icon(
                              Icons.arrow_back_ios_new,
                              color: grey4F4F,
                              size: 17,
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: Text_Widget(
                              text: widget.isReassign
                                  ? "Reassign Phone Order"
                                  : "PhoneOrder",
                              fontSize: 12,
                              fontweight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                          if (!widget.isEdit && !widget.isReassign) ...[
                            ClearDraftButton(
                              onTap: _clearDraft,
                              isLoading: value.isClearingCustomerCareDraft,
                              height: 28,
                              width: 96,
                            ),
                            const SizedBox(width: 8),
                            SaveDraftButton(
                              onTap: _saveDraft,
                              isLoading: value.isSavingPhoneOrderDraft,
                              height: 28,
                              width: 82,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  sizedBoxHT10,
                  Consumer<CustomerCareWebMainProvider>(
                    builder: (context, value14, child) {
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 25),
                        height: 87,
                        decoration: BoxDecoration(
                          border: Border.all(width: 1, color: Colors.black12),
                          borderRadius: BorderRadius.circular(14),
                          color: const Color(0xffF4F4F4),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 15, top: 5),
                              child: Text_Widget(
                                text: "Customer Message",
                                fontSize: font14,
                                color: grey5454,
                                fontweight: wt500,
                              ),
                            ),
                            TextFormField(
                              controller: value14.messageController,
                              onChanged: (_) => _hasUserEdited = true,
                              // readOnly: true,
                              decoration: InputDecoration(
                                hintText: "",
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: BorderSide.none,
                                ),
                                filled: true,
                                fillColor: const Color(0xffF4F4F4),
                                contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 7),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  sizedBoxHT20,
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 25),
                    width: width,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 25, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Form(
                      key: _formKey,
                      onChanged: () {
                        _hasUserEdited = true;
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          sizedBoxHT5,
                          Text_Widget(
                            text: "Delivery Date",
                            fontSize: font14,
                            fontweight: wt400,
                            color: const Color(0xfff545454),
                          ),
                          sizedBoxHT10,
                          InkWell(
                            onTap: () async {
                              _hasUserEdited = true;
                              DateTime? pickedDate = await showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime.now(),
                                lastDate: DateTime(2101),
                              );
                              if (pickedDate != null) {
                                value.updateDate(pickedDate);
                              }
                            },
                            child: Container(
                              width: width / 3.5,
                              height: 45,
                              padding: const EdgeInsets.symmetric(vertical: 13),
                              decoration: BoxDecoration(
                                color: const Color(0xffF4F4F4),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      value.selectedDate != null
                                          ? "${value.selectedDate!.day}/${value.selectedDate!.month}/${value.selectedDate!.year}"
                                          : "Select",
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () async {
                                        _hasUserEdited = true;
                                        DateTime? pickedDate =
                                            await showDatePicker(
                                          context: context,
                                          initialDate: DateTime.now(),
                                          firstDate: DateTime.now(),
                                          lastDate: DateTime(2101),
                                        );
                                        if (pickedDate != null) {
                                          value.updateDate(pickedDate);
                                        }
                                      },
                                      child: const Icon(
                                        Icons.calendar_month,
                                        color: Colors.black,
                                        size: 18,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          // Products list
                          sizedBoxHT10,
                          value.selectedProductsForCC.isNotEmpty
                              ? Wrap(
                                  spacing: 10,
                                  runSpacing: 10,
                                  children: value.selectedProductsForCC
                                      .where((product) =>
                                          product.productName !=
                                          "Empty Five Gallon Bottle")
                                      .map((product) {
                                    final index = value.selectedProductsForCC
                                        .indexOf(product);

                                    // Set default quantity for "Filled Five Gallon Bottle" if conditions are met
                                    // Skip this logic when editing (isEdit == true) to preserve existing quantities
                                    if (!widget.isEdit &&
                                        product.productName ==
                                            "Filled Five Gallon Bottle" &&
                                        widget.cusDsrBottles == 0 &&
                                        (value.selectedProducts[index]
                                                .proQuantity.text.isEmpty ||
                                            value.selectedProducts[index]
                                                    .proQuantity.text ==
                                                '0')) {
                                      print(
                                          "⚠️ RESETTING QUANTITY TO 1 - This should NOT happen when editing!");
                                      value.selectedProducts[index].proQuantity
                                          .text = '1';
                                    } else {
                                      print(
                                          "✅ Skipped reset logic - isEdit=${widget.isEdit}");
                                    }

                                    return Container(
                                      width: width / 3.3, // 3 items per row
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 4),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                            width: 1, color: Colors.black12),
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 12),
                                        child: Column(
                                          children: [
                                            // Top Row (Product Name and Price)
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Flexible(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.start,
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Text_Widget(
                                                        text: product
                                                            .productName!,
                                                        fontSize: 14,
                                                        fontweight: wt500,
                                                        color: blue3F9D,
                                                      ),
                                                      if (value
                                                          .isProductOutOfStock(
                                                              product.productID,
                                                              product
                                                                  .productName)) ...[
                                                        const SizedBox(
                                                            height: 2),
                                                        Text_Widget(
                                                          text: "Out of Stock",
                                                          fontSize: 11,
                                                          fontweight: wt600,
                                                          color: Colors.red,
                                                        ),
                                                      ],
                                                    ],
                                                  ),
                                                ),
                                                Row(
                                                  children: [
                                                    Text_Widget(
                                                      text: product.displayPrice,
                                                      fontSize: 14,
                                                      fontweight: wt500,
                                                      color: blue3F9D,
                                                    ),
                                                    const SizedBox(width: 8),
                                                    InkWell(
                                                      onTap: () {
                                                        value.removeProduct(
                                                            index);
                                                      },
                                                      child: const Icon(
                                                        Icons.close,
                                                        color: Colors.red,
                                                        size: 18,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                            sizedBoxHT15,
                                            // Quantity Row
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Row(
                                                  children: [
                                                    const Icon(
                                                        Icons.sell_outlined,
                                                        size: 17),
                                                    sizedBoxWT10,
                                                    Text_Widget(
                                                      text: "Quantity",
                                                      fontSize: font12,
                                                      fontweight: wt600,
                                                      color: black1111,
                                                    ),
                                                  ],
                                                ),
                                                Container(
                                                  width: width / 6,
                                                  height: 46,
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                        width: 1,
                                                        color: Colors.black12),
                                                    color:
                                                        const Color(0xffF4F4F4),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
                                                  ),
                                                  child: TextFormField(
                                                      controller: value
                                                          .selectedProducts[
                                                              index]
                                                          .proQuantity,
                                                      // controller: value.selectedProducts[index].proQuantity,
                                                      keyboardType:
                                                          TextInputType.number,
                                                      textAlign:
                                                          TextAlign.center,
                                                      validator: (val) {
                                                        if (val == null ||
                                                            val.isEmpty) {
                                                          return "     Enter quantity";
                                                        }
                                                        return null;
                                                      },
                                                      style: TextStyle(
                                                        fontSize: font14,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        color: black1111,
                                                      ),
                                                      decoration:
                                                          const InputDecoration(
                                                        border:
                                                            InputBorder.none,
                                                        contentPadding:
                                                            EdgeInsets.zero,
                                                      ),
                                                      inputFormatters: [
                                                        FilteringTextInputFormatter
                                                            .digitsOnly,
                                                        // LengthLimitingTextInputFormatter(4), // Allow up to 9999
                                                      ],
                                                      onChanged: (newValue) {
                                                        int enteredValue =
                                                            int.tryParse(
                                                                    newValue) ??
                                                                1;

                                                        final selectedProduct =
                                                            value.selectedProducts[
                                                                index];

                                                        if (selectedProduct
                                                                .productName ==
                                                            "Filled Five Gallon Bottle") {
                                                          int maxAllowed = widget
                                                                      .cusDsrBottles ==
                                                                  0
                                                              ? 1
                                                              : widget
                                                                  .cusDsrBottles;

                                                          if (enteredValue <
                                                              1) {
                                                            enteredValue = 1;
                                                            value
                                                                    .selectedProducts[
                                                                        index]
                                                                    .proQuantity
                                                                    .text =
                                                                enteredValue
                                                                    .toString();
                                                          } else if (enteredValue >
                                                              maxAllowed) {
                                                            enteredValue =
                                                                maxAllowed;
                                                            value
                                                                    .selectedProducts[
                                                                        index]
                                                                    .proQuantity
                                                                    .text =
                                                                enteredValue
                                                                    .toString();
                                                          }
                                                        }

                                                        value.updateQuantity(
                                                            index,
                                                            enteredValue
                                                                .toDouble());
                                                      }),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                )
                              : const Text("No Products"),
                          sizedBoxHT10,
                          AddOtherProductDropDown(
                              region: widget.region, from: 'phoneorder'),
                          sizedBoxHT10,
                          const PaymentType_Widget(),
                          value.radioVal.trim().toUpperCase() == "BANK TRANSFER" ||
                                  value.radioVal.trim().toUpperCase() == "PAYMENT LINK" ||
                                  value.radioVal == "Bank Transfer" ||
                                  value.radioVal == "Payment Link"
                              ? Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: "Upload Document",
                                      fontSize: font14,
                                      fontweight: wt400,
                                      color: const Color(0xfff545454),
                                    ),
                                    const SizedBox(height: 10),
                                    Align(
                                      alignment: Alignment.centerLeft,
                                      child: value.selectedPhoneOrderImage !=
                                              null
                                          ? InkWell(
                                              onTap: () {
                                                value.pickTicketImage(context,
                                                    "phone_order", "", 0);
                                              },
                                              child: DottedBorder(
                                                color: Colors.blue.shade700,
                                                strokeWidth: 1,
                                                dashPattern: const [6, 3],
                                                borderType: BorderType.RRect,
                                                radius:
                                                    const Radius.circular(10),
                                                child: Container(
                                                  height: height / 4,
                                                  width: width / 2,
                                                  decoration: BoxDecoration(
                                                    color: whiteF4F4,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            12),
                                                  ),
                                                  child: Image.memory(
                                                    value
                                                        .selectedPhoneOrderImage!,
                                                    fit: BoxFit.contain,
                                                  ),
                                                ),
                                              ),
                                            )
                                          : InkWell(
                                              onTap: () {
                                                value.pickTicketImage(context,
                                                    "phone_order", "", 0);
                                              },
                                              child: DottedBorder(
                                                color: Colors.blue.shade700,
                                                strokeWidth: 1,
                                                dashPattern: const [6, 3],
                                                borderType: BorderType.RRect,
                                                radius:
                                                    const Radius.circular(10),
                                                child: Container(
                                                  margin: const EdgeInsets
                                                      .symmetric(vertical: 5),
                                                  width: width / 5.3,
                                                  height: height / 13,
                                                  decoration: BoxDecoration(
                                                    color:
                                                        const Color(0xFFE8F5FF),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                  ),
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 10),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Text_Widget(
                                                        text:
                                                            "Upload Transaction Document",
                                                        fontSize: font12,
                                                        fontweight: wt500,
                                                        color: black1111,
                                                      ),
                                                      const Icon(
                                                        Icons
                                                            .add_photo_alternate,
                                                        color:
                                                            Color(0xFF3F9DFF),
                                                        size: 21,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                    if (value.radioVal.trim().toUpperCase() == "BANK TRANSFER" ||
                                        value.radioVal.trim().toUpperCase() == "PAYMENT LINK" ||
                                        value.radioVal == "Bank Transfer" ||
                                        value.radioVal == "Payment Link") ...[
                                      const SizedBox(height: 15),
                                      Container(
                                        width: width / 3.3, // 3 items per row
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 4),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                              width: 1, color: Colors.black12),
                                          color: whiteFFFF,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10, vertical: 12),
                                          child: Column(
                                            children: [
                                            // Top Row (Product Name and Price)

                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Row(
                                                    children: [
                                                      const Icon(
                                                          Icons.sell_outlined,
                                                          size: 17),
                                                      sizedBoxWT10,
                                                      Text_Widget(
                                                        text: "Amount",
                                                        fontSize: font12,
                                                        fontweight: wt600,
                                                        color: black1111,
                                                      ),
                                                    ],
                                                  ),
                                                  Container(
                                                    width: width / 6,
                                                    height: 46,
                                                    decoration: BoxDecoration(
                                                      border: Border.all(
                                                          width: 1,
                                                          color:
                                                              Colors.black12),
                                                      color: const Color(
                                                          0xffF4F4F4),
                                                      borderRadius:
                                                          BorderRadius
                                                              .circular(12),
                                                    ),
                                                    child: TextFormField(
                                                      // controller: value.selectedProducts[index].proQuantity,
                                                        controller: value
                                                            .phoneOrderAmountController,
                                                        keyboardType:
                                                            TextInputType.number,
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: TextStyle(
                                                          fontSize: font14,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          color: black1111,
                                                        ),
                                                        decoration:
                                                            const InputDecoration(
                                                          border:
                                                              InputBorder.none,
                                                          contentPadding:
                                                              EdgeInsets.zero,
                                                        ),
                                                        inputFormatters: [
                                                          FilteringTextInputFormatter
                                                              .digitsOnly,
                                                        // LengthLimitingTextInputFormatter(4), // Allow up to 9999
                                                        ],
                                                        onChanged:
                                                            (newValue) {}),
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(height: 10),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Row(
                                                    children: [
                                                      const Icon(
                                                          Icons.pin_outlined,
                                                          size: 17),
                                                      sizedBoxWT10,
                                                      Text_Widget(
                                                        text: "Reference Code",
                                                        fontSize: font12,
                                                        fontweight: wt600,
                                                        color: black1111,
                                                      ),
                                                    ],
                                                  ),
                                                  Container(
                                                    width: width / 6,
                                                    height: 46,
                                                    decoration: BoxDecoration(
                                                      border: Border.all(
                                                          width: 1,
                                                          color:
                                                              Colors.black12),
                                                      color: const Color(
                                                          0xffF4F4F4),
                                                      borderRadius:
                                                          BorderRadius
                                                              .circular(12),
                                                    ),
                                                    child: TextFormField(
                                                        controller: value
                                                            .phoneOrderReferenceCodeController,
                                                        textAlign:
                                                            TextAlign.center,
                                                        textCapitalization:
                                                            TextCapitalization.characters,
                                                        inputFormatters: [
                                                          UpperCaseTextFormatter(),
                                                        ],
                                                        style: TextStyle(
                                                          fontSize: font14,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          color: black1111,
                                                        ),
                                                        decoration:
                                                            const InputDecoration(
                                                          border:
                                                              InputBorder.none,
                                                          contentPadding:
                                                              EdgeInsets.zero,
                                                        ),
                                                        onChanged:
                                                            (newValue) {}),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                )
                              : const SizedBox(),
                          sizedBoxHT5,
                          // Urgent button
                          sizedBoxHT10,
                          Container(
                            height: 46,
                            width: width / 5.3,
                            decoration: BoxDecoration(
                              border:
                                  Border.all(color: Colors.black26, width: 1),
                              color: value.isUrgentOrderSelected
                                  ? Colors.green
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: GestureDetector(
                              onTap: () {
                                _hasUserEdited = true;
                                value.toggleUrgentOrder();
                              },
                              child: Row(
                                children: [
                                  const SizedBox(width: 8),
                                  Container(
                                    height: 22,
                                    width: 22,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(color: Colors.black26),
                                      color: value.isUrgentOrderSelected
                                          ? Colors.green
                                          : Colors.transparent,
                                    ),
                                    child: value.isUrgentOrderSelected
                                        ? const Icon(Icons.check,
                                            color: Colors.white, size: 16)
                                        : null,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    "Very Urgent Order",
                                    style: GoogleFonts.poppins(
                                      fontSize: 13,
                                      color: value.isUrgentOrderSelected
                                          ? Colors.white
                                          : Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          sizedBoxHT10,
                        ],
                      ),
                    ),
                  ),
                  sizedBoxHT20,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "Assign to ",
                          fontSize: font14,
                          fontweight: wt400,
                          color: const Color(0xfff545454),
                        ),
                        sizedBoxHT10,
                        AssigncheckboxforcustomerPhoneOrder(
                          routeId: widget.routeId,
                          routeNo: widget.routeNo,
                          region: widget.region,
                        ),
                        sizedBoxHT10,
                        // Display selected assignment
                        Consumer<CustomerCareWebMainProvider>(
                          builder: (context, provider, child) {
                            final selectedRole =
                                provider.fetchPhoneOrderJobRolesList.firstWhere(
                              (role) => role.isJobRollSelected == true,
                              orElse: () => JobRolls(
                                isJobRollSelected: false,
                                jobRollID: '',
                                jobRollName: 'No Role',
                              ),
                            );

                            if (!selectedRole.isJobRollSelected) {
                              return const SizedBox.shrink();
                            }

                            String displayText = '';
                            if (selectedRole.jobRollName == 'Route') {
                              displayText = provider
                                              .selectedPhoneOrderRouteId !=
                                          null &&
                                      provider
                                          .selectedPhoneOrderRouteId!.isNotEmpty
                                  ? 'Route: ${provider.selectedPhoneOrderRouteId}'
                                  : 'Route: Not selected';
                            } else if (selectedRole.jobRollName ==
                                'Sales Manager') {
                              if (provider.selectedAgents.isNotEmpty) {
                                final names = provider.selectedAgents
                                    .map((a) => a.agentName)
                                    .join(', ');
                                displayText = 'Sales Manager: $names';
                              } else {
                                displayText = 'Sales Manager: Not selected';
                              }
                            } else if (selectedRole.jobRollName ==
                                'Sales Executive') {
                              if (provider.selectedExecutive.isNotEmpty) {
                                final names = provider.selectedExecutive
                                    .map((a) => a.agentName)
                                    .join(', ');
                                displayText = 'Sales Executive: $names';
                              } else {
                                displayText = 'Sales Executive: Not selected';
                              }
                            }

                            if (displayText.isEmpty) {
                              return const SizedBox.shrink();
                            }

                            return Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: blue3F9D.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                    color: blue3F9D.withOpacity(0.3)),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.check_circle,
                                      color: blue3F9D, size: 18),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text_Widget(
                                      text: displayText,
                                      fontSize: font12,
                                      fontweight: wt500,
                                      color: blue3F9D,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  sizedBoxHT15,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: _clearAndClose,
                        child: Container(
                          height: 45,
                          width: formElementWidth / 3,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black12,
                                blurStyle: BlurStyle.outer,
                                blurRadius: 5,
                              )
                            ],
                            borderRadius: BorderRadius.circular(25),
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
                      sizedBoxWT10,
                      Consumer<CustomerCareWebMainProvider>(
                        builder: (context1, value1, child) {
                          return value1.addCustomerPhoneOrderLoading
                              ? const CircularProgressIndicator(
                                  color: Colors.blue)
                              : InkWell(
                                  onTap: () async {
                                    print('phone order submit button clicked');
                                    if (_formKey.currentState!.validate()) {
                                      final selectedJobRoll = value1
                                          .fetchPhoneOrderJobRolesList
                                          .firstWhere(
                                        (role) =>
                                            role.isJobRollSelected == true,
                                        orElse: () => JobRolls(
                                          isJobRollSelected: false,
                                          jobRollID: "",
                                          jobRollName: 'No Role',
                                        ),
                                      );

                                      print(
                                          "jxhvgadasdsdmmmmmmmmmmmmmmmmmmmm ${value.radioVal}");
                                      if (!selectedJobRoll.isJobRollSelected) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                                "Please select a job role"),
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                      } else if (value
                                          .selectedProducts.isEmpty) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                                "Please add at least one product"),
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                      } else if (value.selectedDate == null ||
                                          value.selectedDate
                                              .toString()
                                              .isEmpty) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content:
                                                Text("Please select a date"),
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                      } else if (value.radioVal.isEmpty) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                                "Please select a payment method"),
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                      } else if ((value.radioVal.trim().toUpperCase() == "BANK TRANSFER" ||
                                              value.radioVal.trim().toUpperCase() == "PAYMENT LINK" ||
                                              value.radioVal == "Bank Transfer" ||
                                              value.radioVal == "Payment Link") &&
                                          value.selectedPhoneOrderImage ==
                                              null) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                                "Please upload ${value.radioVal.toLowerCase().contains('bank') ? 'bank transfer' : 'payment link'} document"),
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                      } else if ((value.radioVal.trim().toUpperCase() == "BANK TRANSFER" ||
                                              value.radioVal.trim().toUpperCase() == "PAYMENT LINK" ||
                                              value.radioVal == "Bank Transfer" ||
                                              value.radioVal == "Payment Link") &&
                                          value.phoneOrderAmountController.text
                                              .isEmpty) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content:
                                                Text("Please enter amount"),
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                      } else if ((value.radioVal.trim().toUpperCase() == "BANK TRANSFER" ||
                                              value.radioVal.trim().toUpperCase() == "PAYMENT LINK" ||
                                              value.radioVal == "Bank Transfer" ||
                                              value.radioVal == "Payment Link") &&
                                          value.phoneOrderReferenceCodeController.text
                                              .trim()
                                              .isEmpty) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content:
                                                Text("Please enter reference code"),
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                      } else if (value.selectedProducts
                                          .any((p) => p.quantity == 0)) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                                "Please enter quantity for all selected products"),
                                            backgroundColor: Colors.red,
                                          ),
                                        );
                                      } else {
                                        final jobRoleError = value.validateJobAssignment(
                                            rolesList: value.fetchPhoneOrderJobRolesList,
                                            selectedAgents: value.selectedAgents,
                                            selectedExecutive: value.selectedExecutive,
                                            selectedRouteId: value.selectedPhoneOrderRouteId,
                                        );
                                        if (jobRoleError != null) {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text(jobRoleError),
                                              backgroundColor: Colors.red,
                                            ),
                                          );
                                          return;
                                        }

                                        if (value.radioVal.trim().toUpperCase() == "BANK TRANSFER" ||
                                            value.radioVal.trim().toUpperCase() == "PAYMENT LINK" ||
                                            value.radioVal == "Bank Transfer" ||
                                            value.radioVal == "Payment Link") {
                                          final refCode = value
                                              .phoneOrderReferenceCodeController
                                              .text
                                              .trim()
                                              .toUpperCase();
                                          showLoaderDialog(context);
                                          try {
                                            // final query1 =
                                            //     await FirebaseFirestore.instance
                                            //         .collection('PHONE_ORDERS')
                                            //         .where('PAYMENT_TYPE',
                                            //             isEqualTo:
                                            //                 'BANK TRANSFER')
                                            //         .where('REFERENCE_CODE',
                                            //             isEqualTo: refCode)
                                            //         .get();
                                            final query2 =
                                                await FirebaseFirestore.instance
                                                    .collection('PHONE_ORDERS')
                                                    .where('PAYMENT_TYPE',
                                                        whereIn: ['Bank Transfer','Payment Link'])
                                                    .where('REFERENCE_CODE',
                                                        isEqualTo: refCode)
                                                    .get();

                                            // final allDocs = [
                                            //   // ...query1.docs,
                                            //   ...query2.docs
                                            // ];
                                            // final duplicateDocs =
                                            //     allDocs.where((doc) {
                                            //   if (widget.isEdit &&
                                            //       doc.id == widget.docID) {
                                            //     return false;
                                            //   }
                                            //   return true;
                                            // }).toList();

                                            hideLoader(context);

                                            if (query2.docs.isNotEmpty) {
                                              showDashboardAlert(context,
                                                  "reference code already existed");
                                              return;
                                            }
                                          } catch (e) {
                                            hideLoader(context);
                                            print(
                                                "Error checking reference code: $e");
                                          }
                                        }

                                        print("isEdit ${widget.isEdit}");

                                        String assignedRegion = '';
                                        String assignedRegionId = '';

                                        final currentRole = value
                                            .fetchPhoneOrderJobRolesList
                                            .firstWhere(
                                          (role) =>
                                              role.isJobRollSelected == true,
                                          orElse: () => JobRolls(
                                            isJobRollSelected: false,
                                            jobRollID: "",
                                            jobRollName: 'No Role',
                                          ),
                                        );

                                        if (currentRole.jobRollName == 'Route') {
                                          final assignedRoute = (value.selectedPhoneOrderRouteId != null &&
                                                  value.selectedPhoneOrderRouteId!.isNotEmpty)
                                              ? value.selectedPhoneOrderRouteId!
                                              : widget.routeNo;

                                          Map<String, dynamic> matchedRoute = value
                                              .phoneOrderRoutesList
                                              .firstWhere(
                                            (r) =>
                                                r['routeNumber']?.toString() ==
                                                    assignedRoute ||
                                                r['routeId']?.toString() ==
                                                    assignedRoute,
                                            orElse: () => <String, dynamic>{},
                                          );

                                          assignedRegion = (value.selectedPhoneOrderRegionName != null &&
                                                  value.selectedPhoneOrderRegionName!.isNotEmpty)
                                              ? value.selectedPhoneOrderRegionName!
                                              : (matchedRoute['regionName']?.toString() ?? '');

                                          assignedRegionId = (value.selectedPhoneOrderRegionId != null &&
                                                  value.selectedPhoneOrderRegionId!.isNotEmpty)
                                              ? value.selectedPhoneOrderRegionId!
                                              : (matchedRoute['regionId']?.toString() ?? '');

                                          if (assignedRegion.isEmpty || assignedRegionId.isEmpty) {
                                            try {
                                              if (widget.routeId.isNotEmpty) {
                                                final rDoc = await FirebaseFirestore.instance
                                                    .collection('ROUTES')
                                                    .doc(widget.routeId)
                                                    .get();
                                                if (rDoc.exists) {
                                                  final rData = rDoc.data();
                                                  if (assignedRegion.isEmpty) {
                                                    assignedRegion = rData?['REGION_NAME']?.toString() ?? '';
                                                  }
                                                  if (assignedRegionId.isEmpty) {
                                                    assignedRegionId = rData?['REGION_ID']?.toString() ?? '';
                                                  }
                                                }
                                              }
                                              if ((assignedRegion.isEmpty || assignedRegionId.isEmpty) &&
                                                  assignedRoute.isNotEmpty) {
                                                final q = await FirebaseFirestore.instance
                                                    .collection('ROUTES')
                                                    .where('ROUTE_NO', isEqualTo: assignedRoute)
                                                    .limit(1)
                                                    .get();
                                                if (q.docs.isNotEmpty) {
                                                  final rData = q.docs.first.data();
                                                  if (assignedRegion.isEmpty) {
                                                    assignedRegion = rData['REGION_NAME']?.toString() ?? '';
                                                  }
                                                  if (assignedRegionId.isEmpty) {
                                                    assignedRegionId = rData['REGION_ID']?.toString() ?? '';
                                                  }
                                                }
                                              }
                                            } catch (e) {
                                              print("Error fetching route region in PhoneOrderPage: $e");
                                            }
                                          }
                                        } else {
                                          Callbackmodel? targetStaff;
                                          if (value.selectedAgents.isNotEmpty) {
                                            targetStaff = value.selectedAgents.first;
                                          } else if (value.selectedExecutive.isNotEmpty) {
                                            targetStaff = value.selectedExecutive.first;
                                          }

                                          if (targetStaff != null) {
                                            assignedRegion = targetStaff.staffRegion;
                                            assignedRegionId = targetStaff.staffRegionId;

                                            if (assignedRegion.isEmpty || assignedRegionId.isEmpty) {
                                              try {
                                                final staffDoc = await FirebaseFirestore.instance
                                                    .collection('STAFF_DETAILS')
                                                    .doc(targetStaff.agentID)
                                                    .get();
                                                if (staffDoc.exists) {
                                                  final sData = staffDoc.data() ?? {};
                                                  if (assignedRegion.isEmpty) {
                                                    if (sData['STAFF_REGION'] is List) {
                                                      final list = sData['STAFF_REGION'] as List;
                                                      assignedRegion = list.isNotEmpty ? list.first.toString() : '';
                                                    } else {
                                                      assignedRegion = sData['STAFF_REGION']?.toString() ?? '';
                                                    }
                                                  }
                                                  if (assignedRegionId.isEmpty) {
                                                    if (sData['STAFF_REGION_ID'] is List) {
                                                      final list = sData['STAFF_REGION_ID'] as List;
                                                      assignedRegionId = list.isNotEmpty ? list.first.toString() : '';
                                                    } else {
                                                      assignedRegionId = sData['STAFF_REGION_ID']?.toString() ?? '';
                                                    }
                                                  }
                                                }
                                              } catch (e) {
                                                print("Error fetching staff region in PhoneOrderPage: $e");
                                              }
                                            }
                                          }
                                        }

                                        value.addCustomerPhoneOrder(
                                            isEditDetails: widget.isEditDetails,
                                            customerCode: widget.customerCode ?? '',
                                            routeNo: widget.routeNo,
                                            widget.isEdit,
                                            widget.docID,
                                            widget.cusID,
                                            context,
                                            widget.routeId,
                                            widget.cusDsrBottles,
                                            isReassign: widget.isReassign,
                                            assignedRegion: assignedRegion,
                                            assignedRegionId: assignedRegionId);
                                      }
                                    } else {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                              "Enter quantity for all selected products"),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    }
                                  },
                                  child: Container(
                                    height: 48,
                                    width: formElementWidth / 3,
                                    decoration: BoxDecoration(
                                      color: blue3F9D,
                                      boxShadow: const [
                                        BoxShadow(
                                          color: Colors.black12,
                                          blurStyle: BlurStyle.outer,
                                          blurRadius: 5,
                                        )
                                      ],
                                      borderRadius: BorderRadius.circular(25),
                                    ),
                                    child: Center(
                                      child: Text_Widget(
                                        text: widget.isReassign ? "Reassign" : "Submit",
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
                  sizedBoxHT10,
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class AssigncheckboxforcustomerPhoneOrder extends StatelessWidget {
  String routeId, routeNo;
  String? region;
  AssigncheckboxforcustomerPhoneOrder(
      {super.key, required this.routeId, required this.routeNo, this.region});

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
            for (int i = 0;
                i < provider.fetchPhoneOrderJobRolesList.length;
                i += 4)
              Row(
                children: [
                  for (int j = 0;
                      j < 4 &&
                          (i + j) < provider.fetchPhoneOrderJobRolesList.length;
                      j++) ...[
                    _buildCheckbox(context, provider, i + j, routeId, routeNo),
                    if (j < 4 &&
                        (i + j + 1) <
                            provider.fetchPhoneOrderJobRolesList.length)
                      sizedBoxWT25,
                  ],
                ],
              ),
          ],
        );
      },
    );
  }

  Widget _buildCheckbox(
      BuildContext context,
      CustomerCareWebMainProvider provider,
      int index,
      String routeId,
      String routeNo) {
    return Row(
      children: [
        Transform.scale(
          scale: 0.99,
          child: Consumer<ActivityLogsProvider>(builder: (context2, value, _) {
            return Checkbox(
              value:
                  provider.fetchPhoneOrderJobRolesList[index].isJobRollSelected,
              activeColor: blue8ED0,
              onChanged: (bool? newValue) async {
                print(newValue);
                print("newValuenewValuenewValue");
                provider.selectSingleRolePhoneOrder(index);
                showLoaderDialog(context);
                if (provider.fetchPhoneOrderJobRolesList[index].jobRollName ==
                    'Route') {
                  provider.routeController.clear();
                  await provider.fetchRoutesData(context);
                  // Set initial route if not already set, but allow user to change it in dialog
                  if (provider.selectedPhoneOrderRouteId == null ||
                      provider.selectedPhoneOrderRouteId!.isEmpty) {
                    provider.selectedPhoneOrderRouteId = routeNo;
                    provider.notifyListeners();
                  }
                  hideLoader(context);
                  showRouteSelectionAlert(context, provider, customerRegion: region, jobRolesList: provider.fetchPhoneOrderJobRolesList);
                } else if (provider
                        .fetchPhoneOrderJobRolesList[index].jobRollName ==
                    'Sales Manager') {
                  final selectedRegionStr = (provider.selectedPhoneOrderRegionName != null && provider.selectedPhoneOrderRegionName!.isNotEmpty)
                      ? provider.selectedPhoneOrderRegionName!
                      : provider.regionName;
                  await provider.fetchSalesMangerData(
                      '', context, value.selectedCustomerRouteId, region: selectedRegionStr);
                  hideLoader(context);
                  selectStaffList(context, '', jobRolesList: provider.fetchPhoneOrderJobRolesList);
                } else if (provider
                        .fetchPhoneOrderJobRolesList[index].jobRollName ==
                    'Sales Executive') {
                  String? regionId;

                  if (provider.selectedPhoneOrderRouteId != null &&
                      provider.selectedPhoneOrderRouteId!.isNotEmpty) {
                    final matchedRoute = provider.phoneOrderRoutesList.firstWhere(
                      (r) => r['routeNumber'] == provider.selectedPhoneOrderRouteId,
                      orElse: () => <String, dynamic>{},
                    );
                    if (matchedRoute.isNotEmpty && matchedRoute['regionId'] != null) {
                      regionId = matchedRoute['regionId']!.toString();
                    }
                  }
                  //
                  // if (regionId == null || regionId.isEmpty) {
                  //   // final customerDoc = await FirebaseFirestore.instance.collection('CUSTOMERS').doc(widget.cusID).get();
                  //   if (customerDoc.exists) {
                  //     regionId = customerDoc.data()?['REGION_ID']?.toString();
                  //   }
                  // }

                  final selectedRegionStr = (provider.selectedPhoneOrderRegionName != null && provider.selectedPhoneOrderRegionName!.isNotEmpty)
                      ? provider.selectedPhoneOrderRegionName!
                      : (value.selectedCustomerRegion.isNotEmpty ? value.selectedCustomerRegion : provider.regionName);
                  await provider.fetchSalesExecitiveDataByRegion(
                      '', context, regionId ?? '', regionName: selectedRegionStr);
                  hideLoader(context);
                  selectStaffListPhoneOrderSalesExecutive(context, '', jobRolesList: provider.fetchPhoneOrderJobRolesList);
                } else {
                  hideLoader(context);
                }
              },
            );
          }),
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

void showLoaderDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return Center(
        child: Image.asset(
          'assets/loading-ezgif.com-gif-to-webp-converter.webp',
          height: 300,
          width: 300,
        ),
      );
    },
  );
}

void hideLoader(BuildContext context) {
  if (Navigator.of(context, rootNavigator: true).canPop()) {
    Navigator.of(context, rootNavigator: true).pop();
  }
}

void showDashboardAlert(BuildContext context, String message) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          width: 360,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: const BoxDecoration(
                  color: Color(0xFFFFF0F0),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.warning_amber_rounded,
                  color: Colors.red,
                  size: 32,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Alert",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 20),
              InkWell(
                onTap: () => Navigator.pop(context),
                child: Container(
                  height: 40,
                  width: 120,
                  decoration: BoxDecoration(
                    color: blue3F9D,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: const Center(
                    child: Text(
                      "OK",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

void showRouteSelectionNewAlert(
  BuildContext context, {
  String? customerRegion,
}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      String searchQuery = '';

      return Dialog(
        backgroundColor: Colors.transparent,
        child: Consumer<CustomerCareWebMainProvider>(
          builder: (context1, provider, child) {
            final targetRegion = (customerRegion != null && customerRegion.trim().isNotEmpty)
                ? customerRegion.trim().toLowerCase()
                : (provider.selectedPhoneOrderRegionName != null && provider.selectedPhoneOrderRegionName!.trim().isNotEmpty)
                    ? provider.selectedPhoneOrderRegionName!.trim().toLowerCase()
                    : provider.regionName.trim().isNotEmpty
                        ? provider.regionName.trim().toLowerCase()
                        : provider.regionId.trim().toLowerCase();

            /// Filter routes
            final filteredRoutes = provider.phoneOrderRoutesList.where((route) {
              final routeNumber =
                  route['routeNumber']?.toString().toLowerCase() ?? '';
              final routeRegionId = route['regionId']?.toString().trim().toLowerCase() ?? '';
              final routeRegionName = route['regionName']?.toString().trim().toLowerCase() ?? '';

              bool matchesRegion = true;
              if (targetRegion.isNotEmpty) {
                final cleanTarget = targetRegion.replaceAll(' ', '');
                final cleanRouteRegion = routeRegionName.replaceAll(' ', '');
                final cleanRouteRegionId = routeRegionId.replaceAll(' ', '');

                matchesRegion = (routeRegionName == targetRegion ||
                    routeRegionId == targetRegion ||
                    cleanRouteRegion == cleanTarget ||
                    cleanRouteRegionId == cleanTarget ||
                    routeRegionName.contains(targetRegion) ||
                    targetRegion.contains(routeRegionName));
              }

              return matchesRegion &&
                  routeNumber.contains(searchQuery.toLowerCase());
            }).toList();

            /// Keep selected route on top
            if (provider.selectedPhoneOrderRouteId != null &&
                provider.selectedPhoneOrderRouteId!.isNotEmpty) {
              filteredRoutes.sort((a, b) {
                final aId = a['routeNumber']?.toString() ?? '';
                final bId = b['routeNumber']?.toString() ?? '';
                if (aId == provider.selectedPhoneOrderRouteId) return -1;
                if (bId == provider.selectedPhoneOrderRouteId) return 1;
                return 0;
              });
            }

            return Container(
              width: 350,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Select Route',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(Icons.close, size: 20),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  /// Search
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Search route...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onChanged: (value) {
                      searchQuery = value;
                    },
                  ),

                  const SizedBox(height: 10),

                  /// Route List
                  SizedBox(
                    height: 280,
                    child: provider.routesLoader
                        ? const Center(child: CircularProgressIndicator())
                        : filteredRoutes.isEmpty
                            ? const Center(child: Text('No routes found'))
                            : ListView.builder(
                                itemCount: filteredRoutes.length,
                                itemBuilder: (context, index) {
                                  final route = filteredRoutes[index];
                                  final routeNumber =
                                      route['routeNumber']?.toString() ?? 'N/A';
                                  final isSelected =
                                      provider.selectedPhoneOrderRouteId ==
                                          routeNumber;

                                  return GestureDetector(
                                    onTap: () {
                                      provider.selectedPhoneOrderRouteId =
                                          routeNumber;
                                      provider.selectedPhoneOrderRegionId =
                                          route['regionId'] ?? '';
                                      provider.selectedPhoneOrderRegionName =
                                          route['regionName'] ?? '';
                                      provider.notifyListeners();

                                      /// ✅ correct pop
                                      Navigator.pop(context);
                                    },
                                    child: Container(
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 4),
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12, horizontal: 10),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? const Color(0xffDBF3FF)
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Route: $routeNumber',
                                            style: TextStyle(
                                              fontWeight: isSelected
                                                  ? FontWeight.bold
                                                  : FontWeight.normal,
                                            ),
                                          ),
                                          if (isSelected)
                                            const Icon(Icons.check_circle,
                                                color: Colors.blue),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                  ),
                ],
              ),
            );
          },
        ),
      );
    },
  );
}

void showRouteSelectionAlert(
    BuildContext context, CustomerCareWebMainProvider provider,
    {String? customerRegion,
    List<JobRolls>? jobRolesList,
    bool filterByRegion = true}) {
  showDialog(
    context: context,
    builder: (context) {
      String searchQuery = '';

      return StatefulBuilder(
        builder: (context, setState) {
          return Consumer<CustomerCareWebMainProvider>(
            builder: (context3, provider, child) {
              final targetRegion = (customerRegion != null && customerRegion.trim().isNotEmpty)
                  ? customerRegion.trim().toLowerCase()
                  : (provider.selectedPhoneOrderRegionName != null && provider.selectedPhoneOrderRegionName!.trim().isNotEmpty)
                      ? provider.selectedPhoneOrderRegionName!.trim().toLowerCase()
                      : provider.regionName.trim().isNotEmpty
                          ? provider.regionName.trim().toLowerCase()
                          : provider.regionId.trim().toLowerCase();

              // Filter routes based on search query and selected region
              final filteredRoutes =
                  provider.phoneOrderRoutesList.where((route) {
                final routeNumber =
                    route['routeNumber']?.toString().toLowerCase() ?? '';
                final routeRegionId = route['regionId']?.toString().trim().toLowerCase() ?? '';
                final routeRegionName = route['regionName']?.toString().trim().toLowerCase() ?? '';

                bool matchesRegion = true;
                if (filterByRegion && targetRegion.isNotEmpty) {
                  final cleanTarget = targetRegion.replaceAll(' ', '');
                  final cleanRouteRegion = routeRegionName.replaceAll(' ', '');
                  final cleanRouteRegionId = routeRegionId.replaceAll(' ', '');

                  matchesRegion = (routeRegionName == targetRegion ||
                      routeRegionId == targetRegion ||
                      cleanRouteRegion == cleanTarget ||
                      cleanRouteRegionId == cleanTarget ||
                      routeRegionName.contains(targetRegion) ||
                      targetRegion.contains(routeRegionName));
                }

                final q = searchQuery.toLowerCase();
                return matchesRegion &&
                    (routeNumber.contains(q) ||
                        (!filterByRegion && routeRegionName.contains(q)));
              }).toList();

              // Sort routes so selected route appears first
              final sortedRoutes = List.from(filteredRoutes);
              if (provider.selectedPhoneOrderRouteId != null &&
                  provider.selectedPhoneOrderRouteId!.isNotEmpty) {
                sortedRoutes.sort((a, b) {
                  final aRouteNumber = a['routeNumber']?.toString() ?? '';
                  final bRouteNumber = b['routeNumber']?.toString() ?? '';
                  final aIsSelected =
                      aRouteNumber == provider.selectedPhoneOrderRouteId;
                  final bIsSelected =
                      bRouteNumber == provider.selectedPhoneOrderRouteId;

                  if (aIsSelected && !bIsSelected) return -1;
                  if (!aIsSelected && bIsSelected) return 1;
                  return 0; // Keep original order for non-selected items
                });
              }

              return AlertDialog(
                backgroundColor: clFFFFFF,
                title: const Text('Select Route'),
                content: Container(
                  width: 300,
                  height: 400,
                  child: Column(
                    children: [
                      // Search TextField
                      TextField(
                        decoration: InputDecoration(
                          hintText: 'Search route...',
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 12),
                        ),
                        onChanged: (value) {
                          setState(() {
                            searchQuery = value;
                          });
                        },
                      ),
                      const SizedBox(height: 10),
                      // Routes List
                      Expanded(
                        child: provider.routesLoader
                            ? const Center(child: CircularProgressIndicator())
                            : sortedRoutes.isEmpty
                                ? const Center(child: Text('No routes found'))
                                : ListView.builder(
                                    itemCount: sortedRoutes.length,
                                    itemBuilder: (context, index) {
                                      final route = sortedRoutes[index];
                                      final routeNumber =
                                          route['routeNumber']?.toString() ??
                                              'N/A';
                                      final isSelected =
                                          provider.selectedPhoneOrderRouteId ==
                                              routeNumber;

                                      return Container(
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 2),
                                        decoration: BoxDecoration(
                                          color: isSelected
                                              ? Colors.blue.shade50
                                              : Colors.transparent,
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          border: isSelected
                                              ? Border.all(
                                                  color: Colors.blue, width: 2)
                                              : null,
                                        ),
                                        child: ListTile(
                                          title: Text(
                                            'Route: $routeNumber',
                                            style: TextStyle(
                                              fontWeight: isSelected
                                                  ? FontWeight.bold
                                                  : FontWeight.normal,
                                              color: isSelected
                                                  ? Colors.blue
                                                  : Colors.black,
                                            ),
                                          ),
                                          subtitle: (!filterByRegion &&
                                                  (route['regionName']
                                                          ?.toString()
                                                          .trim()
                                                          .isNotEmpty ??
                                                      false))
                                              ? Text(
                                                  route['regionName'].toString(),
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                    color: Colors.grey,
                                                  ),
                                                )
                                              : null,
                                          trailing: isSelected
                                              ? const Icon(Icons.check_circle,
                                                  color: Colors.blue)
                                              : null,
                                          onTap: () {
                                            provider.selectedPhoneOrderRouteId =
                                                routeNumber;
                                            provider.selectedPhoneOrderRegionId =
                                                route['regionId'] ?? '';
                                            provider.selectedPhoneOrderRegionName =
                                                route['regionName'] ?? '';
                                            print(
                                                "Selected region ID: ${provider.selectedPhoneOrderRegionId}");
                                            print(
                                                "Selected regionid ID: ${provider.selectedPhoneOrderRegionName}");
                                            provider.notifyListeners();
                                            setState(
                                                () {}); // Update dialog state
                                            Navigator.pop(context);
                                          },
                                        ),
                                      );
                                    },
                                  ),
                      ),
                    ],
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      final activeList = jobRolesList ?? provider.fetchPhoneOrderJobRolesList;
                      if (activeList.isNotEmpty) {
                        final routeIndex = activeList.indexWhere((r) => r.jobRollName == 'Route');
                        if (routeIndex != -1) {
                          activeList[routeIndex].isJobRollSelected = false;
                        }
                      }
                      provider.selectedPhoneOrderRouteId = null;
                      provider.selectedPhoneOrderRegionId = '';
                      provider.selectedPhoneOrderRegionName = '';
                      provider.notifyListeners();
                      Navigator.pop(context);
                    },
                    child: const Text('Cancel'),
                  ),
                ],
              );
            },
          );
        },
      );
    },
  );
}
