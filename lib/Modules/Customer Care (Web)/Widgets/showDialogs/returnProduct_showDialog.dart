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
import '../../Controllers/activityLogsProvider.dart';
import '../../modalClass/jobRoles.dart';
import '../../views/PhoneOrderCustomerCareWeb/PhoneOrderPageCustomerCareWeb.dart';
import '../save_draft_button.dart';
import '../clear_draft_button.dart';

class ReturnProductShowDialog extends StatefulWidget {
  final String customerId, routeID, routeNo;
  final String? docId;
  final String? region;
  final bool isReassign;

  ReturnProductShowDialog({
    super.key,
    required this.customerId,
    required this.routeID,
    this.docId,
    this.region,
    required this.routeNo,
    this.isReassign = false,
  });

  @override
  State<ReturnProductShowDialog> createState() =>
      _ReturnProductShowDialogState();
}

class _ReturnProductShowDialogState extends State<ReturnProductShowDialog> {
  String get customerId => widget.customerId;
  String get routeID => widget.routeID;
  String get routeNo => widget.routeNo;
  String? get docId => widget.docId;
  String? get region => widget.region;
  bool get isReassign => widget.isReassign;

  bool _hasUserEdited = false;

  @override
  void initState() {
    super.initState();
    if (widget.docId == null && !widget.isReassign) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        context.read<CustomerCareWebMainProvider>().clearReturnProductFormData();
        _loadDraftIfExists();
      });
    }
  }

  Future<void> _loadDraftIfExists() async {
    final provider =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    await provider.loadReturnProductDraft(
      widget.customerId,
      shouldAbort: () => !mounted || _hasUserEdited,
    );
  }

  Future<void> _clearDraft() async {
    final confirmed = await showClearDraftConfirmationDialog(context);
    if (!confirmed || !mounted) return;
    final provider =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    final result = await provider.clearCustomerCareDraft(
      page: 'RETURN_PRODUCT',
      cusId: widget.customerId,
    );
    if (!mounted) return;
    switch (result) {
      case ClearDraftResult.deleted:
        provider.clearReturnProductFormData();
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

  Future<void> _saveDraft() async {
    _hasUserEdited = true;
    final provider =
        Provider.of<CustomerCareWebMainProvider>(context, listen: false);
    if (provider.isSavingReturnProductDraft) return;

    try {
      final error = await provider.saveReturnProductDraft(widget.customerId);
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
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to save draft: $e'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    InputDecoration textFieldDecoration = const InputDecoration(
      border: InputBorder.none,
      contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      isDense: true,
    );

    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Consumer3<CustomerCareWebMainProvider, CustomerDetailsProvider, ActivityLogsProvider>(
        builder: (context2, provider, custPro, activityPro, child) {
          return AlertDialog(
            backgroundColor: greyF4F4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    children: [
                      const Expanded(child: SizedBox.shrink()),
                      Text_Widget(
                        text: isReassign
                            ? "Reassign Return Product"
                            : (docId != null ? "Edit Return Product" : "Return Product"),
                        fontSize: font14,
                        fontweight: wt600,
                        color: black1111,
                      ),
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Padding(
                            padding: const EdgeInsets.only(right: 20.0),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (docId == null && !isReassign) ...[
                                    ClearDraftButton(
                                      onTap: _clearDraft,
                                      isLoading: provider.isClearingCustomerCareDraft,
                                      height: 28,
                                      width: 96,
                                    ),
                                    const SizedBox(width: 8),
                                    SaveDraftButton(
                                      onTap: _saveDraft,
                                      isLoading: provider.isSavingReturnProductDraft,
                                      height: 28,
                                      width: 82,
                                    ),
                                    const SizedBox(width: 10),
                                  ],
                                  InkWell(
                                    onTap: () {
                                      if (docId == null && !isReassign) {
                                        provider.clearReturnProductFormData();
                                      } else {
                                        provider.clearReturnControllers();
                                      }
                                      finish(context);
                                    },
                                    child: const Icon(
                                      Icons.cancel,
                                      color: Colors.black,
                                      size: 25,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: SizedBox(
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
                                  border: Border.all(width: 1, color: Colors.black12),
                                  borderRadius: BorderRadius.circular(14),
                                  color: clFFFFFF,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 10, top: 7),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: "Customer Message",
                                        fontSize: font14,
                                        fontweight: wt400,
                                        color: Colors.black,
                                      ),
                                      TextFormField(
                                        controller: provider.messageController,
                                        onChanged: (_) => _hasUserEdited = true,
                                        // readOnly: true,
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
                                onTap: () async {
                                  _hasUserEdited = true;
                                  final DateTime? picked = await showDatePicker(
                                    context: context,
                                    initialDate: provider.returnProductDateNew ?? DateTime.now(),
                                    firstDate: DateTime.now(),
                                    lastDate: DateTime(2030),
                                  );
                                  if (picked != null) {
                                    provider.setReturnProductDate(picked);
                                  }
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                                  // height: height / 20,
                                  decoration: BoxDecoration(
                                    color: whiteFFFF,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: provider.returnProductDateNew != null
                                            ? "${provider.returnProductDateNew!.day}-${provider.returnProductDateNew!.month}-${provider.returnProductDateNew!.year}"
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
                              const SizedBox(height: 20),
                              Consumer<CustomerCareWebMainProvider>(
                                builder: (context, value12, child) {
                                  return value12.selectedReturnProductImage != null
                                      ? GestureDetector(
                                    onTap: () {
                                      value12.pickTicketImage(context, "return_product", docId ?? "", 0);
                                    },
                                    child: Center(
                                      child: Stack(
                                        children: [

                                          Container(
                                            padding: const EdgeInsets.symmetric(vertical: 10),
                                            height: height / 4,
                                            width: 400,
                                            decoration: BoxDecoration(
                                              color: blueDBF3,
                                              borderRadius: BorderRadius.circular(12),
                                            ),
                                            child: Image.memory(
                                              value12.selectedReturnProductImage!,
                                              fit: BoxFit.contain,
                                            ),
                                          ),

                                          Positioned(
                                            top: 4,
                                            right: 4,
                                            child: InkWell(
                                              onTap: () {
                                                value12.clearSelectedImage(); // <-- you need to implement this in your provider
                                              },
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: Colors.black54,
                                                  shape: BoxShape.circle,
                                                ),
                                                padding: const EdgeInsets.all(4),
                                                child: const Icon(
                                                  Icons.close,
                                                  size: 18,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                          ),

                                        ],

                                      ),
                                    ),
                                  )
                                      : InkWell(
                                    onTap: () {
                                      value12.pickTicketImage(context, "return_product", docId ?? "", 0);
                                    },
                                    child: Center(
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                                        height: height / 15,
                                        width: width,
                                        decoration: BoxDecoration(
                                          color: blueDBF3,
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
                              sizedBoxHT15,

                              Row(

                                crossAxisAlignment:
                                CrossAxisAlignment.center,
                                children: [
                                  // const RouteSelector(),
                                  sizedBoxWT20,
                                  Text_Widget(
                                    text: "Previous Route : ",
                                    fontSize: font11,
                                    fontweight: wt500,
                                    color: grey9B9B,
                                  ),
                                  Text_Widget(
                                    text: routeNo,
                                    fontSize: font12,
                                    fontweight: wt600,
                                    color: Colors.black54,
                                  ),
                                ],
                              ),

                              sizedBoxHT15,
                              custPro.inHandProductIsLoading
                                  ? Container(
                                height: 100,
                                child: const Center(
                                  child: CircularProgressIndicator(
                                    color: blue3F9D,
                                  ),
                                ),
                              )
                                  : custPro.inHandProductData.isEmpty
                                  ? Container(
                                padding: const EdgeInsets.all(20),
                                child: Text_Widget(
                                  text: "No products in hand",
                                  fontSize: font10,
                                  fontweight: wt400,
                                  color: grey9B9B,
                                ),
                              )
                                  : Column(
                                children: [
                                  if (custPro.inHandProductData['fiveGallonBottle'] != null &&
                                      (custPro.inHandProductData['fiveGallonBottle']['deposit']['net'] > 0 ||
                                          custPro.inHandProductData['fiveGallonBottle']['facility']['net'] > 0))
                                    Container(
                                      margin: const EdgeInsets.only(bottom: 10),
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(color: Colors.black12),
                                      ),
                                      child: Row(
                                        children: [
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
                                          const SizedBox(width: 10),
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
                                                contentPadding: const EdgeInsets.only(left: 8, right: 8, bottom: 15),
                                              ),
                                              style: TextStyle(
                                                fontSize: font16,
                                                fontWeight: wt600,
                                                color: black1111,
                                              ),
                                              onChanged: (value) {
                                                _hasUserEdited = true;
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
                                    ),
                                  if (custPro.inHandProductData['products'] != null &&
                                      custPro.inHandProductData['products'].isNotEmpty)
                                    ...custPro.inHandProductData['products'].entries.map<Widget>((entry) {
                                      final productId = entry.key;
                                      final productData = entry.value;
                                      final totalCount = (productData['totalCount'] ?? 0.0);

                                      if (totalCount <= 0) return const SizedBox.shrink();

                                      return Container(
                                        margin: const EdgeInsets.only(bottom: 10),
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius: BorderRadius.circular(12),
                                          border: Border.all(color: Colors.black12),
                                        ),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Text_Widget(
                                                text: productData['name'] ?? 'Unknown Product',
                                                fontSize: font16,
                                                fontweight: wt600,
                                                color: black1111,
                                              ),
                                            ),
                                            Text_Widget(
                                              text: "Holding: $totalCount",
                                              fontSize: font16,
                                              fontweight: wt600,
                                              color: grey9B9B,
                                            ),
                                            const SizedBox(width: 10),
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
                                                  contentPadding: const EdgeInsets.only(left: 8, right: 8, bottom: 15),
                                                ),
                                                style: TextStyle(
                                                  fontSize: font16,
                                                  fontWeight: wt600,
                                                  color: black1111,
                                                ),
                                                onChanged: (value) {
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
                              AssigncheckboxforcustomerPhoneOrder(
                                routeId: routeID,
                                routeNo: routeNo,
                                custId: customerId,
                                region: region ?? '',
                              ),
                              sizedBoxHT20,
                              Align(
                                alignment: Alignment.bottomCenter,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        provider.clearReturnControllers();
                                        finish(context);
                                      },
                                      child: Container(
                                        height: 48,
                                        width: width / 5.5,
                                        decoration: BoxDecoration(
                                          color: whiteFFFF,
                                          borderRadius: BorderRadius.circular(25),
                                          boxShadow: [
                                            const BoxShadow(
                                              color: Colors.black12,
                                              blurStyle: BlurStyle.outer,
                                              blurRadius: 5,
                                            ),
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
                                    const SizedBox(width: 15),
                                    Consumer<CustomerCareWebMainProvider>(
                                      builder: (context1, value10, child) {
                                        return InkWell(
                                          onTap: () async {
                                            if (provider.returnProductDateNew == null) {
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                const SnackBar(
                                                  content: Text('Please select a return date'),
                                                  backgroundColor: Colors.red,
                                                ),
                                              );
                                              return;
                                            }

                                            bool hasReturnItems = false;
                                            double fiveGallonQuantity = double.tryParse(provider.fiveGallonReturnController.text) ?? 0.0;
                                            if (fiveGallonQuantity > 0) {
                                              hasReturnItems = true;
                                            }

                                            for (var controller in provider.productReturnControllers.values) {
                                              if ((double.tryParse(controller.text) ?? 0.0) > 0) {
                                                hasReturnItems = true;
                                                break;
                                              }
                                            }

                                            if (!hasReturnItems) {
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                const SnackBar(
                                                  content: Text('Please select at least one product to return'),
                                                  backgroundColor: Colors.red,
                                                ),
                                              );
                                              return;
                                            }

                                            final jobRoleError = provider.validateJobAssignment(
                                              rolesList: provider.fetchReturnJobRolesList,
                                              selectedAgents: provider.selectedAgents,
                                              selectedExecutive: provider.selectedExecutive,
                                              selectedRouteId: (provider.selectedPhoneOrderRouteId != null &&
                                                      provider.selectedPhoneOrderRouteId!.isNotEmpty)
                                                  ? provider.selectedPhoneOrderRouteId
                                                  : routeNo,
                                            );
                                            if (jobRoleError != null) {
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                SnackBar(
                                                  content: Text(jobRoleError),
                                                  backgroundColor: Colors.red,
                                                  duration: const Duration(seconds: 2),
                                                ),
                                              );
                                              return;
                                            }

                                            try {
                                              showDialog(
                                                context: context,
                                                barrierDismissible: false,
                                                builder: (context) => const Center(
                                                  child: CircularProgressIndicator(color: blue3F9D),
                                                ),
                                              );

                                              final returnData = {
                                                'fiveGallonBottle': {'return': double.tryParse(provider.fiveGallonReturnController.text) ?? 0.0},
                                                'products': provider.productReturnControllers.map((productId, controller) => MapEntry(
                                                    productId,
                                                    {'return': double.tryParse(controller.text) ?? 0.0}
                                                )),
                                                'returnDate': provider.returnProductDateNew!.toIso8601String(),
                                                'customerMessage': provider.messageController.text,
                                              };

                                              print("Return Data: $returnData");
                                              print(docId);

                                              await provider.submitReturnRequest(
                                                customerId,
                                                routeID,
                                                routeNo,
                                                returnData: returnData,
                                                docId: docId,
                                                context: context,
                                                isReassign: isReassign,
                                              );

                                              Navigator.pop(context); // Close loading dialog
                                              await provider.deleteReturnProductDraft(customerId);
                                              provider.clearReturnProductFormData();
                                              finish(context);

                                              ScaffoldMessenger.of(context).showSnackBar(
                                                SnackBar(
                                                  content: Text(isReassign
                                                      ? 'Return request reassigned successfully'
                                                      : (docId != null
                                                          ? 'Return request updated successfully'
                                                          : 'Return request submitted successfully')),
                                                  backgroundColor: Colors.green,
                                                ),
                                              );
                                            } catch (e) {
                                              Navigator.pop(context); // Close loading dialog
                                              ScaffoldMessenger.of(context).showSnackBar(
                                                SnackBar(
                                                  content: Text('Failed to ${isReassign ? 'reassign' : (docId != null ? 'update' : 'submit')} return request: $e'),
                                                  backgroundColor: Colors.red,
                                                ),
                                              );
                                            }
                                          },
                                          child: Container(
                                            height: 48,
                                            width: width / 5.5,
                                            decoration: BoxDecoration(
                                              color: isReassign ? const Color(0xFFE65100) : blue3F9D,
                                              boxShadow: [
                                                const BoxShadow(
                                                  color: Colors.black12,
                                                  blurStyle: BlurStyle.outer,
                                                  blurRadius: 5,
                                                ),
                                              ],
                                              borderRadius: BorderRadius.circular(25),
                                            ),
                                            child: Center(
                                              child: Text_Widget(
                                                text: isReassign
                                                    ? "Reassign"
                                                    : (docId != null ? "Update" : "Submit"),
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
  final String routeId;
  final String routeNo;
  final String custId;
  final String region;
   AssigncheckboxforcustomerPhoneOrder({super.key, required this.routeId, required this.routeNo, required this.custId, required this.region});

  @override
  Widget build(BuildContext context) {
    return Consumer2<CustomerCareWebMainProvider,ActivityLogsProvider>(
      builder: (context, provider,actPro, child) {
        if (provider.isLoadingJobRoles) {
          return const Center(child: CircularProgressIndicator());
        }
        if (provider.hasError) {
          return Center(child: Text('Error: ${provider.errorMessage}'));
        }
        if (provider.fetchReturnJobRolesList.isEmpty) {
          return const Center(child: Text('No job roles available'));
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (int i = 0; i < provider.fetchReturnJobRolesList.length; i += 4)
              Row(
                children: [
                  for (int j = 0; j < 4 && (i + j) < provider.fetchReturnJobRolesList.length; j++) ...[
                    _buildCheckbox(context, provider, i + j, routeId, routeNo, custId,region),
                    if (j < 4 && (i + j + 1) < provider.fetchReturnJobRolesList.length) sizedBoxWT25,
                  ],
                ],
              ),
            const SizedBox(height: 10,),
            // Text_Widget(
            //   text: provider.selectedPreviousRoute!=null?
            //   "${provider.selectedPreviousRoute!.route} - ${provider.selectedPreviousRoute!.region} (${provider.selectedPreviousRoute!.status})" : "",
            //   fontSize: font14,
            //   fontweight: wt400,
            //   color: grey5454,
            // ),
            if (provider.fetchReturnJobRolesList.any((role) => role.jobRollName == 'Route' && role.isJobRollSelected)) ...[
              Text_Widget(
                text: (provider.selectedPhoneOrderRouteId != null &&
                        provider.selectedPhoneOrderRouteId!.isNotEmpty)
                    ? "Route: ${provider.selectedPhoneOrderRouteId}"
                    : (routeNo.isNotEmpty ? "Route: $routeNo" : ""),
                fontSize: font14,
                fontweight: wt400,
                color: grey5454,
              ),
            ],
            if (provider.fetchReturnJobRolesList.any((role) => role.jobRollName == 'Sales Executive' && role.isJobRollSelected) &&
                provider.selectedExecutive.isNotEmpty) ...[
              const SizedBox(height: 5),
              Text_Widget(
                text: "Sales Executive: ${provider.selectedExecutive.map((e) => e.agentName).join(', ')}",
                fontSize: font14,
                fontweight: wt400,
                color: grey5454,
              ),
            ]
          ],
        );
      },
    );
  }

  Widget _buildCheckbox(BuildContext context, CustomerCareWebMainProvider provider, int index, String routeId, String routeNo, String custId, String region) {
    return Row(
      children: [
        Transform.scale(
          scale: 0.99,
          child: Checkbox(
            value: provider.fetchReturnJobRolesList[index].isJobRollSelected,
            activeColor: blue8ED0,
            onChanged: (bool? newValue) async {

              provider.selectSingleRoleProductReturn(index);
              showLoaderDialog(context);

              if(provider.fetchReturnJobRolesList[index].jobRollName == 'Route'){
                // await provider.getPreviousRoutes(custId);
                // selectPreviousRouteFromList(context);
                // Fetch routes from ROUTES collection
                provider.routeController.clear();
                await provider.fetchRoutesData(context);
                if (provider.selectedPhoneOrderRouteId == null ||
                    provider.selectedPhoneOrderRouteId!.isEmpty) {
                  provider.selectedPhoneOrderRouteId = routeNo;
                  final match = provider.phoneOrderRoutesList.firstWhere(
                    (r) => r['routeNumber']?.toString() == routeNo,
                    orElse: () => {},
                  );
                  if (match.isNotEmpty) {
                    provider.selectedPhoneOrderRegionId = match['regionId']?.toString() ?? '';
                    provider.selectedPhoneOrderRegionName = match['regionName']?.toString() ?? '';
                  }
                  provider.notifyListeners();
                }
                hideLoader(context);
                // Show route selection alert (all routes regardless of region)
                showRouteSelectionAlert(
                  context,
                  provider,
                  customerRegion: region,
                  jobRolesList: provider.fetchReturnJobRolesList,
                  filterByRegion: false,
                );
              }

              else if (provider.fetchReturnJobRolesList[index].jobRollName == 'Sales Executive') {



                  // if (regionId == null || regionId.isEmpty) {
                  //   final customerDoc = await FirebaseFirestore.instance.collection('CUSTOMERS').doc(custId).get();
                  //   if (customerDoc.exists) {
                  //     regionId = customerDoc.data()?['REGION_ID']?.toString();
                  //   }
                  // }

                  await provider.fetchSalesExecitiveDataByRegion(
                      '', context, region, regionName: region.isNotEmpty ? region : provider.regionName);
                  hideLoader(context);
                  selectStaffListPhoneOrderSalesExecutive(context, '');
                } else {
                  hideLoader(context);
                }
              },
          ),
        ),
        Text_Widget(
          text: provider.fetchReturnJobRolesList[index].jobRollName,
          fontSize: font11,
          fontweight: wt500,
          color: black1111,
        ),
      ],
    );
  }

  void selectStaffListPhoneOrderSalesExecutive(BuildContext context, String customer) {
    print("asfdsacxzasdzxzxc");
    var height = MediaQuery.of(context).size.height;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        String searchQuery = '';
        return StatefulBuilder(
          builder: (context, setState) {
            return Dialog(
              backgroundColor: Colors.transparent, // to avoid double shadow
              child: Consumer<CustomerCareWebMainProvider>(
                builder: (context1, provider, child) {
                  final filteredList = provider.salesExecutiveList.where((agent) {
                    return agent.agentName.toLowerCase().contains(searchQuery.toLowerCase());
                  }).toList();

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
                              'Assign to',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                if (provider.fetchReturnJobRolesList.isNotEmpty) {
                                  final execRole = provider.fetchReturnJobRolesList.firstWhere(
                                    (role) => role.jobRollName == 'Sales Executive',
                                    orElse: () => JobRolls(isJobRollSelected: false, jobRollID: '', jobRollName: ''),
                                  );
                                  execRole.isJobRollSelected = false;
                                  provider.selectedExecutive.clear();
                                  provider.selectSalesExecutiveAll = false;
                                  provider.notifyListeners();
                                }
                                Navigator.pop(context);
                              } ,
                              child: const Icon(Icons.close, size: 20),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        TextField(
                          decoration: InputDecoration(
                            hintText: 'Search Sales Executive...',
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
                        const SizedBox(height: 5),
                        provider.isLoadingExecutive
                            ? const Center(child: CircularProgressIndicator(color: Colors.blue))
                            : Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SizedBox(
                            height: 250,
                            child: ListView.builder(
                              shrinkWrap: true,
                              physics: const ScrollPhysics(),
                              itemCount: filteredList.length + 1, // +1 for "All"
                              itemBuilder: (context, index) {
                                if (index == 0) {
                                  // All Option
                                  final isSelected = provider.selectedAll;
                                  return GestureDetector(
                                    onTap: () {
                                      provider.selectAllExecutive();
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                                      decoration: BoxDecoration(
                                        color: isSelected ? const Color(0xffDBF3FF) : Colors.transparent,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: const Text(
                                        "All Sales Executives",
                                        style: TextStyle(color: Color(0xff545454), fontWeight: FontWeight.w400, fontSize: 14),
                                      ),
                                    ),
                                  );
                                } else {
                                  final agent = filteredList[index - 1];
                                  final isSelected = provider.isSalesExecutiveSelectedFun(agent);

                                  return GestureDetector(
                                    onTap: () {
                                      provider.toggleSalesExecutiveSelection(agent);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                                      decoration: BoxDecoration(
                                        color: isSelected ? const Color(0xffDBF3FF) : Colors.transparent,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        agent.agentName,
                                        style: const TextStyle(color: Color(0xff545454), fontWeight: FontWeight.w400, fontSize: 14),
                                      ),
                                    ),
                                  );
                                }
                              },
                            ),
                          ),
                        ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            height: 45,
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(30),
                            ),
                            alignment: Alignment.centerLeft,
                            child: Text(
                              provider.selectSalesExecutiveAll
                                  ? "All Sales Executives"
                                  : provider.selectedExecutive.map((a) => a.agentName).join(', '),
                              style: const TextStyle(color: Color(0xff545454), fontSize: 12, fontWeight: FontWeight.w400),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () {
                            if (provider.selectedExecutive.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Please assign to at least one staff"),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            } else {
                              Navigator.pop(context); // close the dialog
                              // Proceed with assignment logic here
                            }

                            // Send selected agents logic
                          },
                          child: const CircleAvatar(
                            backgroundColor: Colors.indigo,
                            radius: 22,
                            child: Icon(Icons.send, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  },
);
  }

  void selectPreviousRouteFromList(BuildContext context) {
    print("asfdsacxzasdzxzxc");
    var height = MediaQuery.of(context).size.height;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent, // to avoid double shadow
          child: Consumer<CustomerCareWebMainProvider>(
            builder: (context1, provider, child) {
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
                          'Select route',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            if (provider.fetchReturnJobRolesList.isNotEmpty) {
                              provider.fetchReturnJobRolesList[0].isJobRollSelected = false;
                              provider.selectedPreviousRoute = null;
                              provider.notifyListeners();
                            }
                            Navigator.pop(context);
                          } ,
                          child: const Icon(Icons.close, size: 20),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    provider.isLoadingPreviousRoutes
                        ? const Center(child: CircularProgressIndicator(color: Colors.blue))
                        : Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: SizedBox(
                        height: 250,
                        child: ListView.builder(
                          shrinkWrap: true,
                          physics: const ScrollPhysics(),
                          itemCount: provider.previousRouteList.length,
                          itemBuilder: (context, index) {

                              final route = provider.previousRouteList[index];
                              final isSelected = provider.isPreviousRouteSelected(route);

                              return GestureDetector(
                                onTap: () {
                                  provider.togglePreviousRouteSelection(route);
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                                  margin: const EdgeInsets.only(bottom: 5),
                                  decoration: BoxDecoration(
                                    color: isSelected ? const Color(0xffDBF3FF) : Colors.transparent,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    "${route.route} - ${route.region} (${route.status})",
                                    style: const TextStyle(color: Color(0xff545454), fontWeight: FontWeight.w400, fontSize: 14),
                                  ),
                                ),
                              );

                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            height: 45,
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(30),
                            ),
                            alignment: Alignment.centerLeft,
                            child: Text(provider.selectedPreviousRoute != null ?
                              provider.selectedPreviousRoute!.route : "",
                              style: const TextStyle(color: Color(0xff545454), fontSize: 12, fontWeight: FontWeight.w400),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () {
                            if (provider.selectedPreviousRoute == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Please select a route"),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            } else {
                              Navigator.pop(context); // close the dialog
                              // Proceed with assignment logic here
                            }

                            // Send selected agents logic
                          },
                          child: const CircleAvatar(
                            backgroundColor: Colors.indigo,
                            radius: 22,
                            child: Icon(Icons.send, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  // Widget _buildCheckbox(BuildContext context, CustomerCareWebMainProvider provider, int index) {
  //   return Row(
  //     children: [
  //       Transform.scale(
  //         scale: 0.99,
  //         child: Checkbox(
  //           value: provider.fetchPhoneOrderJobRolesList[index].isJobRollSelected,
  //           activeColor: blue8ED0,
  //           onChanged: (bool? newValue) async {
  //             if (newValue == true) {
  //               provider.selectSingleRolePhoneOrder(index);
  //             }
  //           },
  //         ),
  //       ),
  //       Text_Widget(
  //         text: provider.fetchPhoneOrderJobRolesList[index].jobRollName,
  //         fontSize: font11,
  //         fontweight: wt500,
  //         color: black1111,
  //       ),
  //     ],
  //   );
  // }
}
