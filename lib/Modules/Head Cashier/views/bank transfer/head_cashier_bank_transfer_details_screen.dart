import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/HeadCashierMainProvider.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/headCashierDashboardScreenController.dart';
import 'package:riviere/Modules/Head%20Cashier/Controllers/head_cashier_controllers.dart';
import 'package:riviere/Modules/Head%20Cashier/model/BankTransferModel.dart';
import 'package:riviere/Modules/Head%20Cashier/views/Corporate%20Customers/views/payment_history.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';

import '../../../Salesman/pdfGenerate/invoicePdfForSalesMan.dart';



class HeadCashierBankTransferDetailsScreen extends StatefulWidget {
  final String customerId;
  final BankTransferModel? customer;
  final String moduleKey;
  HeadCashierBankTransferDetailsScreen({
    super.key,
    required this.customerId,
    required this.customer,
    this.moduleKey = 'bank_transfer',
  });

  @override
  _HeadCashierBankTransferDetailsScreenState createState() =>
      _HeadCashierBankTransferDetailsScreenState();
}

class _HeadCashierBankTransferDetailsScreenState
    extends State<HeadCashierBankTransferDetailsScreen> {
  BankTransferModel? customer;
  bool isApproving = false;
  bool isRejecting = false;

  @override
  void initState() {
    super.initState();
    customer = widget.customer;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        offset: const Offset(0, 4),
                        blurRadius: 4,
                        spreadRadius: -1,
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        offset: const Offset(0, 16),
                        blurRadius: 16,
                        spreadRadius: -2,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildCustomerDetailsCard(context, customer!),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Uint8List? _getImageBytes(dynamic imageSrc) {
    if (imageSrc == null) return null;
    try {
      if (imageSrc is Blob) {
        return Uint8List.fromList(imageSrc.bytes);
      } else if (imageSrc is Uint8List) {
        return Uint8List.fromList(imageSrc);
      } else if (imageSrc is List) {
        return Uint8List.fromList(List<int>.from(imageSrc));
      } else if (imageSrc.runtimeType.toString() == 'Blob') {
        final bytes = (imageSrc as dynamic).bytes;
        if (bytes != null) {
          return Uint8List.fromList(List<int>.from(bytes));
        }
      }
    } catch (e) {
      print('Error extracting image bytes: $e');
    }
    return null;
  }

  Widget _buildRenderedImage(dynamic imageSrc, {bool isThumbnail = true}) {
    if (imageSrc == null) return const Icon(Icons.broken_image);

    final imageBytes = _getImageBytes(imageSrc);
    if (imageBytes != null && imageBytes.isNotEmpty) {
      return Image.memory(
        imageBytes,
        fit: isThumbnail ? BoxFit.cover : null,
        errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
      );
    }

    if (imageSrc is String && imageSrc.trim().isNotEmpty) {
      final String rawUrl = imageSrc.trim();
      return Image.network(
        rawUrl,
        fit: isThumbnail ? BoxFit.cover : null,
        errorBuilder: (_, __, ___) {
          if (kIsWeb && rawUrl.startsWith('http') && !rawUrl.contains('cors-anywhere')) {
            final proxied = 'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$rawUrl';
            return Image.network(
              proxied,
              fit: isThumbnail ? BoxFit.cover : null,
              errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
            );
          }
          return const Icon(Icons.broken_image);
        },
      );
    }

    return const Icon(Icons.broken_image);
  }

  Widget _buildCustomerDetailsCard(
      BuildContext context, BankTransferModel customer) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Consumer<HeadCashierProvider>(
        builder: (context, controller, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              sizedBoxHT10,
              _buildTopSection(context, customer),
              sizedBoxHT10,
              _buildCustomerInfoGrid(controller.isExpanded),
              sizedBoxHT10,
              _buildViewLessButton(),
              sizedBoxHT10,
              Wrap(
                alignment: WrapAlignment.center,
                runSpacing: 12,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  if (customer.transactionImage != null && customer.transactionImage.toString().isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(right: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Transaction Image",
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Colors.grey.shade600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          GestureDetector(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (_) => Dialog(
                                  child: _buildRenderedImage(customer.transactionImage, isThumbnail: false),
                                ),
                              );
                            },
                            child: Container(
                              width: 250,
                              height: 150,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              clipBehavior: Clip.hardEdge,
                              child: _buildRenderedImage(customer.transactionImage, isThumbnail: true),
                            ),
                          ),
                        ],
                      ),
                    ),

                  if ((customer.status ?? '').toString().toUpperCase() == 'APPROVED' &&
                      customer.confirmedImage != null &&
                      customer.confirmedImage.toString().isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(right: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Confirmed Image",
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Colors.green,
                            ),
                          ),
                          const SizedBox(height: 4),
                          GestureDetector(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (_) => Dialog(
                                  child: _buildRenderedImage(customer.confirmedImage, isThumbnail: false),
                                ),
                              );
                            },
                            child: Container(
                              width: 250,
                              height: 150,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.green.shade200),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              clipBehavior: Clip.hardEdge,
                              child: _buildRenderedImage(customer.confirmedImage, isThumbnail: true),
                            ),
                          ),
                        ],
                      ),
                    ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildInfoItem(
                        label: 'Reference Code',
                        value: customer.referenceNo,
                      ),
                      if ((customer.status ?? '').toString().toUpperCase() == 'APPROVED' &&
                          customer.confirmedReferenceNo != null &&
                          customer.confirmedReferenceNo!.isNotEmpty) ...[
                        sizedBoxHT10,
                        _buildInfoItem(
                          label: 'Confirmed Reference Code',
                          value: customer.confirmedReferenceNo!,
                        ),
                      ],
                      sizedBoxHT10,
                      if (customer.status == 'PENDING' && Provider.of<AdminProvider>(context).canEdit(widget.moduleKey))
                        Wrap(
                          spacing: 12,
                          runSpacing: 10,
                          children: [
                            PrimaryButton_Widget(
                              height: 40,
                              width: 250,
                              text: "Approve",
                              backgroundColor: Colors.green,
                              showLoader: isApproving,
                              onPressed: () {
                                _showApproveConfirmationDialog(context, customer);
                              },
                            ),
                            PrimaryButton_Widget(
                              height: 40,
                              width: 250,
                              text: "Reject",
                              backgroundColor: Colors.red,
                              showLoader: isRejecting,
                              onPressed: () {
                                _showRejectConfirmationDialog(context, customer);
                              },
                            ),
                          ],
                        )
                      else
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 20),
                          child: Text_Widget(
                            text: "Status: ${customer.status}",
                            fontSize: 18,
                            fontweight: wt600,
                            color: customer.status == 'APPROVED' ? Colors.green : Colors.red,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }


  Widget _buildTopSection(
      BuildContext context, BankTransferModel customer) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildCompanyInfo(context, customer),
        _buildContactActions(),
        
      ],
    );
  }

  Widget _buildCompanyInfo(
      BuildContext context, BankTransferModel customer) {
    final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: const Icon(
            Icons.arrow_back_ios_new,
            size: 20,
            color: black1111,
          ),
        ),
        sizedBoxWT8,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text_Widget(
              text: customer.customerName,
              fontSize: 18,
              fontweight: wt500,
              color: black1111,
            ),
            _buildCustomerTypeChip(customer.customerCategory),
          ],
        ),
      ],
    );
  }

  Widget _buildCustomerTypeChip(String custCategory) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
      decoration: BoxDecoration(
        color: blueF3FF,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text_Widget(
        text: custCategory,
        fontSize: 12,
        fontweight: wt600,
        color: blue3F9D,
      ),
    );
  }

  Widget _buildContactActions() {
    return Row(
      children: [
        _buildIconButton('assets/whatsAppButton.png', scale: 2.8),
        sizedBoxWT20,
        _buildIconButton('assets/icons/phoneButton.png', scale: 4.5),
      ],
    );
  }

  Widget _buildIconButton(String assetPath, {double scale = 1.0}) {
    return GestureDetector(
      onTap: () {},
      child: Image.asset(
        assetPath,
        scale: scale,
      ),
    );
  }


  Widget _buildCustomerInfoGrid(bool isExpanded) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildInfoColumn1(isExpanded, customer!)),
        sizedBoxWT20,
        Expanded(child: _buildInfoColumn2(isExpanded, customer!)),
        sizedBoxWT20,
        Expanded(child: _buildInfoColumn3(isExpanded, customer!)),
      ],
    );
  }

  Widget _buildInfoColumn1(bool isExpanded, BankTransferModel customer) {
    return _buildInfoColumnContent(
      [
        _buildInfoItem(
          label: 'Customer Status',
          value: customer.customerStatus,
          valueColor: greenCB00,
          valueWeight: wt700,
        ),
        _buildInfoItem(
          label: 'Phone Number',
          value: customer.customerPhone,
        ),
        // _buildInfoItem(
        //   label: 'Phone Number 4',
        //   value: customer.customerPhone,
        // ),
      ],
      isExpanded
          ? [
              // _buildInfoItem(
              //   label: 'Authority Name',
              //   value: customer.authorityName,
              // ),
              _buildInfoItem(
                label: 'Customer ID',
                value: customer.customerId,
              ),
              _buildInfoItem(
                label: 'Email',
                value: customer.emailId,
              ),
              _buildInfoItem(
                label: 'Street Name',
                value: customer.streetName,
              ),
              // _buildInfoItem(
              //   label: 'Sales Executive',
              //   value: customer.staffName,
              // ),
              _buildInfoItem(
                label: 'Building Number',
                value: customer.buildingNumber,
              ),
              // _buildInfoItem(
              //   label: 'Previous Supplier',
              //   value: customer.currentSupplier,
              // ),
        _buildInfoItem(
          label: 'Route',
          value: customer.routeNumber,
        ),
            ]
          : [],
    );
  }


  Widget _buildInfoColumn2(bool isExpanded, BankTransferModel customer) {
    return _buildInfoColumnContent(
      [
        _buildInfoItem(
          label: 'Weekly Average Consumption',
          value: customer.currentWeeklyConsumption.toString(),
          valueColor: blue8ED0,
          valueWeight: wt700,
        ),
        // _buildInfoItem(
        //   label: 'Phone Number 2',
        //   value: customer.customerPhone,
        // ),
        _buildInfoItem(
          label: 'WhatsApp Number',
          value: customer.whatsappNumber,
        ),
      ],
      isExpanded
          ? [
              // _buildInfoItem(
              //   label: 'Designation',
              //   value: customer.designation,
              // ),
              _buildInfoItem(
                label: 'Service Day',
                value: customer.deliveryDay,
              ),
              _buildInfoItem(
                label: 'Emirates',
                value: customer.region,
              ),
              _buildInfoItem(
                label: 'Main Road',
                value: customer.mainRoad,
              ),
              // _buildInfoItem(
              //   label: 'Salesman',
              //   value: customer.staffName,
              // ),
              _buildInfoItem(
                label: 'Floor',
                value: customer.floor,
              ),
              // _buildInfoItem(
              //   label: 'Previous Weekly Consumption',
              //   value: '5',
              // ),
        _buildInfoItem(
          label: 'Added By',
          value: customer.addedByName,
        ),
            ]
          : [],
    );
  }

  Widget _buildInfoColumn3(bool isExpanded, BankTransferModel customer) {
    return _buildInfoColumnContent(
      [
        _buildInfoItem(
          label: 'Customer Price',
          value: customer.customerPrice.toStringAsFixed(2),
          valueColor: blue3F9D,
          valueWeight: wt700,
        ),
        // _buildInfoItem(
        //   label: 'Phone Number 3',
        //   value: customer.customerPhone,
        // ),
        _buildInfoItem(
          label: 'Joined Date',
          value: customer.addedTime.toString(),
        ),
      ],
      isExpanded
          ? [
              // _buildInfoItem(
              //   label: 'Mobile Number',
              //   value: customer.customerPhone,
              // ),
              _buildInfoItem(
                label: 'Next Service Date',
                value: customer.followUpDate.toString(),
              ),
              _buildInfoItem(
                label: 'Location',
                value: customer.location,
                valueColor: blue8ED0,
              ),
              _buildInfoItem(
                label: 'Landmark',
                value: customer.landMark,
              ),
              _buildInfoItem(
                label: 'Building Name',
                value: customer.buildingName,
              ),
              _buildInfoItem(
                label: 'Room Number',
                value: customer.roomNumber,
              ),
            ]
          : [],
    );
  }

  Widget _buildInfoColumnContent(
      List<Widget> baseItems, List<Widget> expandedItems) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...baseItems,
        if (expandedItems.isNotEmpty) ...[
          sizedBoxHT10,
          ...expandedItems,
        ],
      ],
    );
  }

  Widget _buildViewLessButton() {
    return Consumer<HeadCashierProvider>(
      builder: (context, controller, child) {
        return GestureDetector(
          onTap: controller.toggleExpansion,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 7),
            decoration: BoxDecoration(
              color: whiteF4F4,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  controller.isExpanded
                      ? 'assets/icons/compactModeIcon.png'
                      : 'assets/icons/ExpandModeIcon.png',
                  color: controller.isExpanded ? blue3F9D : null,
                  scale: 3.5,
                ),
                sizedBoxWT5,
                Text_Widget(
                  text: controller.isExpanded ? 'View Less' : 'View More',
                  fontSize: 16,
                  fontweight: wt400,
                  color: blue3F9D,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoItem({
    required String label,
    required String value,
    Color? labelColor,
    Color? valueColor,
    FontWeight? labelWeight,
    FontWeight? valueWeight,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: label,
            fontSize: 12,
            fontweight: labelWeight ?? wt400,
            color: labelColor ?? grey9B9B,
          ),
          Text_Widget(
            text: value,
            fontSize: 14,
            fontweight: valueWeight ?? wt400,
            color: valueColor ?? black1111,
          ),
        ],
      ),
    );
  }

  void _showApproveConfirmationDialog(
      BuildContext context, BankTransferModel customer) {
    final TextEditingController confirmedRefCtrl = TextEditingController();
    Uint8List? selectedImageBytes;
    String? selectedImageName;
    bool isDialogSubmitting = false;
    String? refError;
    String? imageError;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogCtx) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                width: 480,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header Row
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.green.withValues(alpha: 0.12),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.check_circle_outline,
                              color: Colors.green,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              widget.moduleKey == 'payment_link'
                                  ? "Approve Payment Link"
                                  : "Approve Bank Transfer",
                              style: GoogleFonts.poppins(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                          if (!isDialogSubmitting)
                            IconButton(
                              icon: const Icon(Icons.close, color: Colors.grey),
                              onPressed: () => Navigator.pop(dialogCtx),
                            ),
                        ],
                      ),
                      const Divider(height: 24),

                      // Customer & Amount summary
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF2C4BA6).withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: const Color(0xFF2C4BA6).withValues(alpha: 0.15),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    customer.customerName,
                                    style: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black87,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  if (customer.referenceNo.isNotEmpty)
                                    Text(
                                      "Submitted Ref: ${customer.referenceNo}",
                                      style: GoogleFonts.poppins(
                                        fontSize: 11,
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            Text(
                              "AED ${customer.amount.toStringAsFixed(2)}",
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF2C4BA6),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),

                      // 1. Confirmed Reference Code Field
                      Text(
                        "confirmed reference code",
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: confirmedRefCtrl,
                        textCapitalization: TextCapitalization.characters,
                        enabled: !isDialogSubmitting,
                        decoration: InputDecoration(
                          hintText: "Enter confirmed reference code",
                          hintStyle: GoogleFonts.poppins(
                              fontSize: 12, color: Colors.grey.shade400),
                          errorText: refError,
                          prefixIcon: const Icon(Icons.tag,
                              size: 18, color: Colors.grey),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 12),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide:
                                BorderSide(color: Colors.grey.shade300),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide:
                                BorderSide(color: Colors.grey.shade300),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(
                                color: Color(0xFF2C4BA6), width: 1.5),
                          ),
                        ),
                        onChanged: (val) {
                          if (refError != null) {
                            setDialogState(() {
                              refError = null;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 16),

                      // 2. Confirmed Image Upload Option
                      Text(
                        "confirmed image",
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 6),
                      if (selectedImageBytes == null)
                        InkWell(
                          onTap: isDialogSubmitting
                              ? null
                              : () async {
                                  try {
                                    FilePickerResult? result =
                                        await FilePicker.platform.pickFiles(
                                      type: FileType.custom,
                                      allowedExtensions: [
                                        'jpg',
                                        'jpeg',
                                        'png'
                                      ],
                                      allowMultiple: false,
                                    );
                                    if (result != null &&
                                        result.files.first.bytes != null) {
                                      setDialogState(() {
                                        selectedImageBytes =
                                            result.files.first.bytes;
                                        selectedImageName =
                                            result.files.first.name;
                                        imageError = null;
                                      });
                                    }
                                  } catch (e) {
                                    print("Error picking image: $e");
                                  }
                                },
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                vertical: 20, horizontal: 16),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade50,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: imageError != null
                                    ? Colors.red
                                    : Colors.grey.shade300,
                                style: BorderStyle.solid,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(
                                  Icons.cloud_upload_outlined,
                                  size: 36,
                                  color: Color(0xFF2C4BA6),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  "Click to upload confirmed image",
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF2C4BA6),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  "Supports JPG, JPEG, PNG",
                                  style: GoogleFonts.poppins(
                                    fontSize: 10,
                                    color: Colors.grey.shade500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      else
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.grey.shade300),
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: Image.memory(
                                  selectedImageBytes!,
                                  width: 70,
                                  height: 70,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      selectedImageName ??
                                          "confirmed_image.jpg",
                                      style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black87,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      "${(selectedImageBytes!.lengthInBytes / 1024).toStringAsFixed(1)} KB",
                                      style: GoogleFonts.poppins(
                                        fontSize: 11,
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    InkWell(
                                      onTap: isDialogSubmitting
                                          ? null
                                          : () async {
                                              try {
                                                FilePickerResult? result =
                                                    await FilePicker
                                                        .platform
                                                        .pickFiles(
                                                  type: FileType.custom,
                                                  allowedExtensions: [
                                                    'jpg',
                                                    'jpeg',
                                                    'png'
                                                  ],
                                                  allowMultiple: false,
                                                );
                                                if (result != null &&
                                                    result.files.first
                                                            .bytes !=
                                                        null) {
                                                  setDialogState(() {
                                                    selectedImageBytes =
                                                        result.files
                                                            .first.bytes;
                                                    selectedImageName =
                                                        result.files
                                                            .first.name;
                                                    imageError = null;
                                                  });
                                                }
                                              } catch (e) {
                                                print(
                                                    "Error picking image: $e");
                                              }
                                            },
                                      child: Text(
                                        "Change image",
                                        style: GoogleFonts.poppins(
                                          fontSize: 11,
                                          color: const Color(0xFF2C4BA6),
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (!isDialogSubmitting)
                                IconButton(
                                  icon: const Icon(Icons.delete_outline,
                                      color: Colors.red, size: 20),
                                  onPressed: () {
                                    setDialogState(() {
                                      selectedImageBytes = null;
                                      selectedImageName = null;
                                    });
                                  },
                                ),
                            ],
                          ),
                        ),
                      if (imageError != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          imageError!,
                          style: const TextStyle(
                              color: Colors.red, fontSize: 12),
                        ),
                      ],

                      const SizedBox(height: 24),

                      // Action Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: isDialogSubmitting
                                ? null
                                : () => Navigator.pop(dialogCtx),
                            child: Text(
                              "Cancel",
                              style: GoogleFonts.poppins(
                                color: Colors.grey.shade700,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 24, vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: isDialogSubmitting
                                ? null
                                : () async {
                                    final refCode = confirmedRefCtrl.text
                                        .trim()
                                        .toUpperCase();

                                    // Validate reference code
                                    if (refCode.isEmpty) {
                                      setDialogState(() {
                                        refError =
                                            "Please enter confirmed reference code";
                                      });
                                      return;
                                    }

                                    // Validate image
                                    if (selectedImageBytes == null) {
                                      setDialogState(() {
                                        imageError =
                                            "Please upload confirmed image";
                                      });
                                      return;
                                    }

                                    setDialogState(() {
                                      isDialogSubmitting = true;
                                      refError = null;
                                      imageError = null;
                                    });

                                    try {
                                      // 1. Check if confirmed reference code is already used (only check CONFIRMED_REFERENCE_CODE)
                                      final qPhoneOrders = await FirebaseFirestore
                                          .instance
                                          .collection('PHONE_ORDERS')
                                          .where('CONFIRMED_REFERENCE_CODE',
                                              isEqualTo: refCode)
                                          .get();

                                      final qCustomerCareLogs = await FirebaseFirestore
                                          .instance
                                          .collection('CUSTOMER_CARE_LOGS')
                                          .where('CONFIRMED_REFERENCE_CODE',
                                              isEqualTo: refCode)
                                          .get();

                                      final qBills = await FirebaseFirestore
                                          .instance
                                          .collection('BILLS')
                                          .where('CONFIRMED_REFERENCE_CODE',
                                              isEqualTo: refCode)
                                          .get();

                                      final bool isDuplicate = qPhoneOrders.docs.any(
                                              (d) => d.id != customer.id) ||
                                          qCustomerCareLogs.docs.any(
                                              (d) => d.id != customer.id) ||
                                          qBills.docs.any((d) =>
                                              (d.data()['PHONE_ORDER_ID']?.toString().trim() ?? '') != customer.id.trim() &&
                                              d.id != customer.id);

                                      if (isDuplicate) {
                                        setDialogState(() {
                                          isDialogSubmitting = false;
                                          refError =
                                              "This reference code has already been used!";
                                        });
                                        return;
                                      }

                                      // 2. Upload image to Firebase Storage
                                      final ext = selectedImageName
                                              ?.split('.')
                                              .last
                                              .toLowerCase() ??
                                          'jpg';
                                      final storageRef = FirebaseStorage
                                          .instance
                                          .ref()
                                          .child(
                                              'confirmed_transfer_images')
                                          .child(
                                              '${customer.id}_${DateTime.now().millisecondsSinceEpoch}.$ext');

                                      final uploadTask = storageRef.putData(
                                        selectedImageBytes!,
                                        SettableMetadata(
                                            contentType: 'image/$ext'),
                                      );
                                      final snapshot = await uploadTask;
                                      final imageUrl = await snapshot.ref
                                          .getDownloadURL();

                                      // 3. Update Firestore status
                                      final dynamic confirmedImageToSave =
                                          (selectedImageBytes != null &&
                                                  selectedImageBytes!
                                                          .lengthInBytes <
                                                      950000)
                                              ? Blob(selectedImageBytes!)
                                              : imageUrl;

                                      final pro = Provider.of<
                                              HeadCashierMainProvider>(
                                          context,
                                          listen: false);
                                      await pro.updateBankTransferStatus(
                                        customer.id,
                                        'APPROVED',
                                        widget.moduleKey,
                                        confirmedImageToSave,
                                        refCode,
                                        imageUrl,
                                      );

                                      final hcPro = Provider.of<
                                              HeadCashierProvider>(context,
                                          listen: false);
                                      hcPro.updateBankTransferStatusInList(
                                          customer.customerId, 'APPROVED');
                                      hcPro.updatePaymentLinkStatusInList(
                                          customer.customerId, 'APPROVED');

                                      if (mounted) {
                                        setState(() {
                                          customer.status = 'APPROVED';
                                          customer.confirmedReferenceNo =
                                              refCode;
                                          customer.confirmedImage =
                                              confirmedImageToSave;
                                        });
                                        Navigator.pop(dialogCtx); // close dialog
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                                'Approved successfully'),
                                            backgroundColor: Colors.green,
                                            duration: Duration(seconds: 2),
                                          ),
                                        );
                                        Navigator.pop(context); // pop details screen
                                      }
                                    } catch (e) {
                                      setDialogState(() {
                                        isDialogSubmitting = false;
                                      });
                                      if (mounted) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text('Error: $e'),
                                            backgroundColor: Colors.red,
                                            duration:
                                                const Duration(seconds: 2),
                                          ),
                                        );
                                      }
                                    }
                                  },
                            child: isDialogSubmitting
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                : Text(
                                    "Confirm",
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showRejectConfirmationDialog(
      BuildContext context, BankTransferModel customer) {
    bool isDialogSubmitting = false;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogCtx) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              title: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.red.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.cancel_outlined,
                      color: Colors.red,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    widget.moduleKey == 'payment_link'
                        ? "Reject Payment Link"
                        : "Reject Bank Transfer",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Are you sure you want to reject this ${widget.moduleKey == 'payment_link' ? 'payment link' : 'bank transfer'} for ${customer.customerName} (AED ${customer.amount.toStringAsFixed(2)})?",
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
              actionsPadding:
                  const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              actions: [
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: isDialogSubmitting
                      ? null
                      : () => Navigator.pop(dialogCtx),
                  child: Text(
                    "Cancel",
                    style: GoogleFonts.poppins(
                      color: Colors.grey.shade700,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: isDialogSubmitting
                      ? null
                      : () async {
                          setDialogState(() {
                            isDialogSubmitting = true;
                          });
                          try {
                            final pro = Provider.of<HeadCashierMainProvider>(
                                context,
                                listen: false);
                            await pro.updateBankTransferStatus(
                                customer.id, 'REJECTED', widget.moduleKey);
                            final hcPro = Provider.of<HeadCashierProvider>(
                                context,
                                listen: false);
                            hcPro.updateBankTransferStatusInList(
                                customer.customerId, 'REJECTED');
                            hcPro.updatePaymentLinkStatusInList(
                                customer.customerId, 'REJECTED');

                            if (mounted) {
                              setState(() {
                                customer.status = 'REJECTED';
                              });
                              Navigator.pop(dialogCtx); // close dialog
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Rejected successfully'),
                                  backgroundColor: Colors.red,
                                  duration: Duration(seconds: 2),
                                ),
                              );
                              Navigator.pop(context); // pop details screen
                            }
                          } catch (e) {
                            setDialogState(() {
                              isDialogSubmitting = false;
                            });
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Error: $e'),
                                  backgroundColor: Colors.red,
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            }
                          }
                        },
                  child: isDialogSubmitting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Text(
                          "Confirm",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ],
            );
          },
        );
      },
    );
  }

}

class HeadCashierBankTransferDetailsScreenBM extends StatefulWidget {
  final String customerId;
  final BankTransferModel? customer;
  HeadCashierBankTransferDetailsScreenBM({
    super.key,
    required this.customerId,
    required this.customer,
  });

  @override
  _HeadCashierBankTransferDetailsScreenBMState createState() =>
      _HeadCashierBankTransferDetailsScreenBMState();
}

class _HeadCashierBankTransferDetailsScreenBMState
    extends State<HeadCashierBankTransferDetailsScreenBM> {
  BankTransferModel? customer;

  @override
  void initState() {
    super.initState();
    _fetchCustomerDetails();
  }

  void _fetchCustomerDetails() {
    final provider =
        Provider.of<HeadCashierMainProvider>(context, listen: false);
    // setState(() {
    //   customer = provider.corporatesCustomerModelList.firstWhere(
    //     (c) => c.id == widget.customerId,
    //     orElse: () => widget.customer!,
    //   );
    // });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        offset: const Offset(0, 4),
                        blurRadius: 4,
                        spreadRadius: -1,
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        offset: const Offset(0, 16),
                        blurRadius: 16,
                        spreadRadius: -2,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildCustomerDetailsCard(context, customer!),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildCustomerDetailsCard(
      BuildContext context, BankTransferModel customer) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Consumer<HeadCashierProvider>(
        builder: (context, controller, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              sizedBoxHT10,
              _buildTopSection(context, customer),
              sizedBoxHT10,

              _buildCustomerInfoGrid(controller.isExpanded),
              sizedBoxHT10,
              _buildViewLessButton(),
              sizedBoxHT10,
              _buildPaymentMethod(context, customer),
              sizedBoxHT10,
              // _buildCashReceivedButton(context,customer),
            ],
          );
        },
      ),
    );
  }

  Widget _buildCashReceivedButton(
      BuildContext context, BankTransferModel customer) {
    final provider =
        Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
    return Consumer<HeadCashierMainProvider>(
        builder: (context11, value2, child) {
      return Consumer<HeadCashierProvider>(
        builder: (context1, value1, child) {
          final amount = value2.grandTotalForCorporateCustomer ?? 0.0;
          if (amount <= 0 || !Provider.of<AdminProvider>(context).canEdit('bank_transfer')) {
            return SizedBox.shrink();
          }
          return StatefulBuilder(
            builder: (context2, setState) {
              bool isLoading = false;

              if (isLoading) {
                return Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                  ),
                );
              }

              return PrimaryButton_Widget(
                text: 'Cash Received',
                onPressed: () async {
                  if (value1.isSelectedForPayment(0) &&
                      value1.checkNumberController.text.isEmpty) {
                    ScaffoldMessenger.of(context1).showSnackBar(
                      SnackBar(
                        content: Text('Please enter a check number'),
                        backgroundColor: Colors.red,
                        duration: Duration(seconds: 2),
                      ),
                    );
                    return;
                  }

                  setState(() {
                    isLoading = true;
                  });

                  try {
                    await value1.updatePaymentFunction(
                        customer.customerId,
                        context,
                        value2.grandTotalForCorporateCustomer.abs(),
                        customer.staffId,
                        customer.addedByAdminType,
                        customer.customerName,
                        customer.customerPhone,
                        customer.region,
                        customer.regionId,
                        customer.routeNumber);
                    Navigator.pop(context);
                    DateTime today = DateTime.now();
                    DateTime startOfDay =
                        DateTime(today.year, today.month, today.day);
                    DateTime endOfDay = DateTime(
                        today.year, today.month, today.day, 23, 59, 59);
                    value2.fetchInitialCorporateCustomerBm(
                        startOfDay, endOfDay, customer.regionId);
                    back(context);
                    ScaffoldMessenger.of(context1).showSnackBar(
                      SnackBar(
                        content: Text(
                            'Payment updated successfully for customer: ${customer.customerName}'),
                        backgroundColor: Colors.green,
                        duration: Duration(seconds: 2),
                      ),
                    );
                  } catch (e) {
                    ScaffoldMessenger.of(context1).showSnackBar(
                      SnackBar(
                        content: Text('Error updating payment: $e'),
                        backgroundColor: Colors.red,
                        duration: Duration(seconds: 2),
                      ),
                    );
                  } finally {
                    setState(() {
                      isLoading = false;
                    });
                  }
                },
                width: MediaQuery.of(context).size.width,
              );
            },
          );
        },
      );
    });
  }

  Widget _buildTopSection(
      BuildContext context, BankTransferModel customer) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [

        _buildCompanyInfo(context, customer),
        _buildContactActions(),
        
      ],
    );
  }

  Widget _buildCompanyInfo(
      BuildContext context, BankTransferModel customer) {
    final provider = Provider.of<HeadCashierDashboardScreenProvider>(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () {
            back(context);
          },
          child: const Icon(
            Icons.arrow_back_ios_new,
            size: 20,
            color: black1111,
          ),
        ),
        sizedBoxWT8,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text_Widget(
              text: customer.customerName,
              fontSize: 18,
              fontweight: wt500,
              color: black1111,
            ),
            _buildCustomerTypeChip(),
          ],
        ),
      ],
    );
  }

  Widget _buildCustomerTypeChip() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
      decoration: BoxDecoration(
        color: blueF3FF,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text_Widget(
        text: 'Corporate Customer',
        fontSize: 12,
        fontweight: wt600,
        color: blue3F9D,
      ),
    );
  }

  Widget _buildContactActions() {
    return Row(
      children: [
        _buildIconButton('assets/whatsAppButton.png', scale: 2.8),
        sizedBoxWT20,
        _buildIconButton('assets/icons/phoneButton.png', scale: 4.5),
      ],
    );
  }

  Widget _buildIconButton(String assetPath, {double scale = 1.0}) {
    return GestureDetector(
      onTap: () {},
      child: Image.asset(
        assetPath,
        scale: scale,
      ),
    );
  }

  Widget _buildPaymentHistoryButton(
      BuildContext context, BankTransferModel customer) {
    final provider =
        Provider.of<HeadCashierDashboardScreenProvider>(context, listen: false);
    final value = Provider.of<HeadCashierMainProvider>(context, listen: false);
    return InkWell(
      onTap: () async {
        await value.fetchPaymentHistory(customer.customerId);
        // provider.showPaymentHistory(customer);
        // callNext(
        //     PaymentHistoryForHeadCashierBm(
        //       customer: customer,
        //     ),
        //     context);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: blue8ED0,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text_Widget(
          text: 'Payment History',
          fontSize: 14,
          fontweight: wt400,
          color: whiteFFFF,
        ),
      ),
    );
  }

  Widget _buildCustomerInfoGrid(bool isExpanded) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildInfoColumn1(isExpanded, customer!)),
        sizedBoxWT20,
        Expanded(child: _buildInfoColumn2(isExpanded, customer!)),
        sizedBoxWT20,
        Expanded(child: _buildInfoColumn3(isExpanded, customer!)),
      ],
    );
  }

  Widget _buildInfoColumn1(bool isExpanded, BankTransferModel customer) {
    return _buildInfoColumnContent(
      [
        _buildInfoItem(
          label: 'Customer Status',
          value: customer.customerStatus,
          valueColor: greenCB00,
          valueWeight: wt700,
        ),
        _buildInfoItem(
          label: 'Phone Number 1',
          value: customer.customerPhone,
        ),
        _buildInfoItem(
          label: 'Phone Number 4',
          value: customer.customerPhone,
        ),
      ],
      isExpanded
          ? [
              _buildInfoItem(
                label: 'Authority Name',
                value: customer.authorityName,
              ),
              _buildInfoItem(
                label: 'Customer ID',
                value: customer.id,
              ),
              _buildInfoItem(
                label: 'Email',
                value: customer.emailId,
              ),
              _buildInfoItem(
                label: 'Street Name',
                value: customer.streetName,
              ),
              _buildInfoItem(
                label: 'Sales Executive',
                value: customer.staffName,
              ),
              _buildInfoItem(
                label: 'Building Number',
                value: customer.buildingNumber,
              ),
              _buildInfoItem(
                label: 'Previous Supplier',
                value: customer.currentSupplier,
              ),
            ]
          : [],
    );
  }

  Widget _buildInfoColumn2(bool isExpanded, BankTransferModel customer) {
    return _buildInfoColumnContent(
      [
        _buildInfoItem(
          label: 'Weekly Average Consumption',
          value: customer.currentWeeklyConsumption.toString(),
          valueColor: blue8ED0,
          valueWeight: wt700,
        ),
        _buildInfoItem(
          label: 'Phone Number 2',
          value: customer.customerPhone,
        ),
        _buildInfoItem(
          label: 'WhatsApp Number',
          value: customer.customerPhone,
        ),
      ],
      isExpanded
          ? [
              _buildInfoItem(
                label: 'Designation',
                value: customer.designation,
              ),
              _buildInfoItem(
                label: 'Service Day',
                value: customer.deliveryDay,
              ),
              _buildInfoItem(
                label: 'Emirates',
                value: customer.region,
              ),
              _buildInfoItem(
                label: 'Main Road',
                value: customer.mainRoad,
              ),
              _buildInfoItem(
                label: 'Salesman',
                value: customer.staffName,
              ),
              _buildInfoItem(
                label: 'Floor',
                value: customer.floor,
              ),
              // _buildInfoItem(
              //   label: 'Previous Weekly Consumption',
              //   value: '5',
              // ),
            ]
          : [],
    );
  }

  Widget _buildInfoColumn3(bool isExpanded, BankTransferModel customer) {
    return _buildInfoColumnContent(
      [
        _buildInfoItem(
          label: 'Customer Price',
          value: customer.customerPrice.toStringAsFixed(2),
          valueColor: blue3F9D,
          valueWeight: wt700,
        ),
        _buildInfoItem(
          label: 'Phone Number 3',
          value: customer.customerPhone,
        ),
        _buildInfoItem(
          label: 'Joined Date',
          value: customer.addedTime.toString(),
        ),
      ],
      isExpanded
          ? [
              _buildInfoItem(
                label: 'Mobile Number',
                value: customer.customerPhone,
              ),
              _buildInfoItem(
                label: 'Next Service Date',
                value: customer.followUpDate.toString(),
              ),
              _buildInfoItem(
                label: 'Location',
                value: customer.location,
                valueColor: blue8ED0,
              ),
              _buildInfoItem(
                label: 'Landmark',
                value: customer.landMark,
              ),
              _buildInfoItem(
                label: 'Building Name',
                value: customer.buildingName,
              ),
              _buildInfoItem(
                label: 'Room Number',
                value: customer.roomNumber,
              ),
              _buildInfoItem(
                label: 'Route',
                value: customer.routeNumber,
              ),
            ]
          : [],
    );
  }

  Widget _buildInfoColumnContent(
      List<Widget> baseItems, List<Widget> expandedItems) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...baseItems,
        if (expandedItems.isNotEmpty) ...[
          sizedBoxHT10,
          ...expandedItems,
        ],
      ],
    );
  }

  Widget _buildViewLessButton() {
    return Consumer<HeadCashierProvider>(
      builder: (context, controller, child) {
        return GestureDetector(
          onTap: controller.toggleExpansion,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 7),
            decoration: BoxDecoration(
              color: whiteF4F4,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  controller.isExpanded
                      ? 'assets/icons/compactModeIcon.png'
                      : 'assets/icons/ExpandModeIcon.png',
                  color: controller.isExpanded ? blue3F9D : null,
                  scale: 3.5,
                ),
                sizedBoxWT5,
                Text_Widget(
                  text: controller.isExpanded ? 'View Less' : 'View More',
                  fontSize: 16,
                  fontweight: wt400,
                  color: blue3F9D,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoItem({
    required String label,
    required String value,
    Color? labelColor,
    Color? valueColor,
    FontWeight? labelWeight,
    FontWeight? valueWeight,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: label,
            fontSize: 12,
            fontweight: labelWeight ?? wt400,
            color: labelColor ?? grey9B9B,
          ),
          Text_Widget(
            text: value,
            fontSize: 14,
            fontweight: valueWeight ?? wt400,
            color: valueColor ?? black1111,
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethod(
      BuildContext context, BankTransferModel customer) {
    return Row(
      children: [
        Expanded(
          child: _buildReceivedAmountCard(customer, context),
        ),
        sizedBoxWT10,
        Expanded(
          child: _buildPaymentMethodSection(context),
        ),
      ],
    );
  }

  Widget _buildReceivedAmountCard(
      BankTransferModel customer, BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 30),
      decoration: BoxDecoration(
        color: blueF3FF,
        borderRadius: BorderRadius.circular(9),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            offset: Offset(0, 4),
            blurRadius: 4,
            spreadRadius: -1,
          ),
          BoxShadow(
            color: Color(0x33000000),
            offset: Offset(0, 8),
            blurRadius: 16,
            spreadRadius: -2,
          ),
        ],
      ),
      child: Column(
        children: [
          Text_Widget(
            text: 'AED ${customer.totalPrice.abs().toStringAsFixed(2)}',
            fontSize: 24,
            fontweight: wt500,
            color: black1111,
          ),
          Text_Widget(
            text: 'Received Amount',
            fontSize: 14,
            fontweight: wt500,
            color: grey9B9B,
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethodSection(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text_Widget(
          text: 'Payment Method',
          fontSize: 14,
          fontweight: wt400,
          color: grey5454,
        ),
        // sizedBoxHT10,
        _buildPaymentMethodOptions(context),
        // sizedBoxHT10,
        // Row(
        //   children: [
        //     Consumer<HeadCashierProvider>(
        //       builder: (context, provider, child) {
        //         if (provider.isSelectedForPayment(0)) {
        //           return Expanded(
        //             child: Consumer<HeadCashierMainProvider>(
        //                 builder: (context22, value22, child) {
        //               return TextField(
        //                 controller: provider.checkNumberController,
        //                 decoration: InputDecoration(
        //                   hintText: 'Enter a Check Number Here',
        //                   hintStyle: TextStyle(
        //                     fontSize: 14,
        //                     fontWeight: wt400,
        //                     color: grey5454,
        //                   ),
        //                   border: const UnderlineInputBorder(),
        //                 ),
        //               );
        //             }),
        //           );
        //         }
        //         return const SizedBox.shrink();
        //       },
        //     ),
        //     Expanded(child: _buildCashReceivedButton(context, customer!)),
        //   ],
        // ),
      ],
    );
  }

  Widget _buildPaymentMethodOptions(BuildContext context) {
    return Row(
      children: [
        _buildPaymentMethodChip('Check', context, 0),
        sizedBoxWT10,
        _buildPaymentMethodChip('Bank Transfer', context, 1),
      ],
    );
  }

  Widget _buildPaymentMethodChip(
      String label, BuildContext context, int index) {
    final selectionProvider = Provider.of<HeadCashierProvider>(context);
    final bool isSelected = selectionProvider.isSelectedForPayment(index);
    return Container(
      padding: const EdgeInsets.only(top: 3, bottom: 3, left: 4, right: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: grey9B9B),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              selectionProvider.updateSelectedIndexForPaymnet(index);
            },
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? red3B30 : Colors.transparent,
                border: Border.all(
                  color: isSelected ? Colors.transparent : grey9B9B,
                ),
              ),
              child: isSelected
                  ? const Icon(
                      Icons.check,
                      size: 14,
                      color: whiteFFFF,
                    )
                  : null,
            ),
          ),
          sizedBoxWT5,
          Text_Widget(
            text: label,
            fontSize: 12,
            fontweight: wt400,
            color: grey5454,
          ),
        ],
      ),
    );
  }
}
