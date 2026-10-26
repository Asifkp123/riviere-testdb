import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_web_controller.dart';
import 'package:riviere/Modules/Sales%20Executive/models/EnquiryModel.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class NewEnquiryDetailsForBM extends StatefulWidget {
  final EnquiryModel enquiry;
  final String? addedRegion;

  const NewEnquiryDetailsForBM({
    super.key,
    required this.enquiry,
    this.addedRegion,
  });

  @override
  State<NewEnquiryDetailsForBM> createState() => _NewEnquiryDetailsForBMState();
}

class _NewEnquiryDetailsForBMState extends State<NewEnquiryDetailsForBM> {
  bool isExpanded = true;
  final DateFormat _dateFormat = DateFormat('dd-MM-yyyy');

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final adWebPro = Provider.of<AdminWebProvider>(context, listen: false);
      adWebPro.fetchAndAssignEnquiryData(widget.enquiry.enquiryId);
      adWebPro.fetchDeliveryDays();
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Consumer<AdminWebProvider>(
            builder: (context, adWebPro, child) {
              return Container(
                decoration: const BoxDecoration(
                  color: whiteFFFF,
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x1F000000),
                      offset: Offset(1, 4),
                      blurRadius: 15,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: adWebPro.isLoadingEnquiry
                      ? Column(
                          children: [
                            _buildHeader(width, context),
                            const Expanded(
                              child: Center(
                                child: CircularProgressIndicator(),
                              ),
                            ),
                          ],
                        )
                      : SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildHeader(width, context),
                              sizedBoxHT20,
                              _buildCustomerDetailsCard(context, adWebPro),
                            ],
                          ),
                        ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(double width, BuildContext context) {
    final iconSize = width / 53.33 > 18 ? width / 53.33 : 18.0;
    final fontSize = width / 58.18 > 18 ? width / 58.18 : 18.0;

    return Row(
      children: [
        InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Padding(
            padding: const EdgeInsets.all(4.0),
            child: Icon(Icons.arrow_back_ios_new, size: iconSize),
          ),
        ),
        sizedBoxWT5,
        Text_Widget(
          text: 'New Enquiry',
          fontSize: fontSize,
          fontweight: wt600,
          color: black1111,
        ),
        // Edit option is explicitly removed for Branch Manager
      ],
    );
  }

  Widget _buildCustomerDetailsCard(BuildContext context, AdminWebProvider pro) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCustomerInfoGrid(pro),
          if (isExpanded) ...[
            _buildInfoItem(
              label: 'Remarks',
              value: _resolveValue(
                pro.remarkController.text,
                widget.enquiry.remark,
              ),
            ),
          ],
          sizedBoxHT10,
          _buildViewToggleButton(),
          sizedBoxHT10,
        ],
      ),
    );
  }

  Widget _buildCustomerInfoGrid(AdminWebProvider pro) {
    List<String> phoneNumbers = pro.customerPhoneList.isNotEmpty
        ? pro.customerPhoneList
        : (widget.enquiry.customerPhone.isNotEmpty
            ? widget.enquiry.customerPhone.split(',').map((e) => e.trim()).toList()
            : []);

    final String custName = _resolveValue(
      pro.enqcustomerNameController.text,
      widget.enquiry.customerName,
    );
    final String custPrice = _resolveValue(
      pro.customerPriceController.text,
      widget.enquiry.customerPrice > 0 ? widget.enquiry.customerPrice.toString() : '',
    );
    final String custCategory = _resolveValue(
      pro.customerTypeController.text,
      widget.enquiry.customerCategory,
    );

    final List<Widget> column1BaseItems = [
      _buildInfoItem(
        label: 'Customer Name',
        value: custName,
        valueColor: blue3F9D,
        valueWeight: wt700,
      ),
      phoneNumbers.isNotEmpty
          ? _buildInfoItem(label: 'Phone Number 1', value: phoneNumbers[0])
          : const SizedBox(),
      phoneNumbers.length > 3
          ? _buildInfoItem(label: 'Phone Number 4', value: phoneNumbers[3])
          : const SizedBox(),
    ];

    final List<Widget> column1ExpandedItems = [
      _buildInfoItem(
        label: 'Required Bottles',
        value: _resolveValue(
          pro.requiredBottlesController.text,
          widget.enquiry.requiredBottles > 0 ? widget.enquiry.requiredBottles.toString() : '',
        ),
      ),
      _buildInfoItem(
        label: 'Email',
        value: _resolveValue(pro.emailController.text, widget.enquiry.email),
      ),
      _buildInfoItem(
        label: 'Street Name',
        value: _resolveValue(pro.streetNameController.text, widget.enquiry.street),
      ),
      _buildInfoItem(
        label: 'Building Number',
        value: _resolveValue(
          pro.buildingNumbersController.text.isNotEmpty
              ? pro.buildingNumbersController.text
              : pro.buildingNamesController.text,
          widget.enquiry.buildingNumber,
        ),
      ),
      _buildInfoItem(
        label: 'Previous Supplier',
        value: _resolveValue(
          pro.currentSupplierController.text,
          widget.enquiry.currentSupplier,
        ),
      ),
      widget.enquiry.addedType.toLowerCase() == 'salesman'
          ? _buildInfoItem(
              label: 'Salesman',
              value: _resolveValue(widget.enquiry.salesman, ''),
            )
          : widget.enquiry.addedType.toLowerCase() == 'sales executive'
              ? _buildInfoItem(
                  label: 'Sales Executive',
                  value: _resolveValue(widget.enquiry.salesexecutive, ''),
                )
              : _buildInfoItem(
                  label: 'Executive / Salesman',
                  value: _resolveValue(
                    widget.enquiry.salesexecutive.isNotEmpty
                        ? widget.enquiry.salesexecutive
                        : widget.enquiry.salesman,
                    '',
                  ),
                ),
    ];

    final List<Widget> column2BaseItems = [
      _buildInfoItem(
        label: 'Customer Price',
        value: custPrice != '-' ? '$custPrice AED' : '-',
        valueColor: blue3F9D,
        valueWeight: wt700,
      ),
      phoneNumbers.length > 1
          ? _buildInfoItem(label: 'Phone Number 2', value: phoneNumbers[1])
          : const SizedBox(),
      _buildInfoItem(
        label: 'WhatsApp Number',
        value: _resolveValue(
          pro.whatsappNumberController.text,
          widget.enquiry.whatsappNumber,
        ),
      ),
    ];

    final List<Widget> column2ExpandedItems = [
      _buildInfoItem(
        label: 'Service Day',
        value: _resolveValue(
          pro.serviceDayController.text,
          widget.enquiry.serviceDay.isNotEmpty
              ? widget.enquiry.serviceDay.join(', ')
              : '',
        ),
      ),
      _buildInfoItem(
        label: 'Region',
        value: _resolveValue(pro.regionController.text, widget.enquiry.region),
      ),
      _buildInfoItem(
        label: 'Main Road',
        value: _resolveValue(pro.mainRoadController.text, widget.enquiry.road),
      ),
      _buildInfoItem(
        label: 'Route',
        value: _resolveValue(pro.routeController.text, widget.enquiry.route),
      ),
      _buildInfoItem(
        label: 'Floor',
        value: _resolveValue(pro.floorController.text, widget.enquiry.floor),
      ),
    ];

    final List<Widget> column3BaseItems = [
      _buildInfoItem(
        label: 'Customer type',
        value: custCategory,
        valueColor: blue3F9D,
        valueWeight: wt700,
      ),
      phoneNumbers.length > 2
          ? _buildInfoItem(label: 'Phone Number 3', value: phoneNumbers[2])
          : const SizedBox(),
      _buildInfoItem(
        label: 'Location',
        value: _resolveValue(pro.locationController.text, widget.enquiry.location),
        valueColor: black1111,
      ),
    ];

    final List<Widget> column3ExpandedItems = [
      _buildInfoItem(
        label: 'Landmark',
        value: _resolveValue(pro.landmarkController.text, widget.enquiry.landmark),
      ),
      _buildInfoItem(
        label: 'Building Name',
        value: _resolveValue(
          pro.buildingNamesController.text,
          widget.enquiry.buildingName,
        ),
      ),
      _buildInfoItem(
        label: 'Room Numbers',
        value: _resolveValue(pro.roomNumberController.text, widget.enquiry.roomNumber),
      ),
      _buildInfoItem(
        label: 'Added By',
        value: _resolveValue(widget.enquiry.addedBy, ''),
      ),
      _buildInfoItem(
        label: 'Added Date',
        value: _dateFormat.format(widget.enquiry.enquiryDate),
      ),
      if (widget.enquiry.customerCategory.toLowerCase() == "watchman")
        _buildInfoItem(
          label: 'Foc',
          value: pro.focBottlesController.text.isNotEmpty
              ? pro.focBottlesController.text
              : '0',
        ),
      if (widget.enquiry.creditLimit.isNotEmpty ||
          widget.enquiry.paymentMode.isNotEmpty) ...[
        _buildInfoItem(
          label: 'Credit Customer',
          value: 'YES',
        ),
        if (widget.enquiry.paymentMode.isNotEmpty)
          _buildInfoItem(
            label: 'Payment Mode',
            value: widget.enquiry.paymentMode,
          ),
        if (widget.enquiry.paymentTerm.isNotEmpty)
          _buildInfoItem(
            label: 'Payment Term',
            value: widget.enquiry.paymentTerm,
          ),
        if (widget.enquiry.creditLimit.isNotEmpty)
          _buildInfoItem(
            label: 'Credit Limit',
            value: widget.enquiry.creditLimit,
          ),
      ],
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _buildInfoColumn(
            column1BaseItems,
            isExpanded ? column1ExpandedItems : [],
          ),
        ),
        sizedBoxWT20,
        Expanded(
          child: _buildInfoColumn(
            column2BaseItems,
            isExpanded ? column2ExpandedItems : [],
          ),
        ),
        sizedBoxWT20,
        Expanded(
          child: _buildInfoColumn(
            column3BaseItems,
            isExpanded ? column3ExpandedItems : [],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoColumn(List<Widget> baseItems, List<Widget> expandedItems) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        ...baseItems,
        if (expandedItems.isNotEmpty) ...[
          sizedBoxHT10,
          ...expandedItems,
        ],
      ],
    );
  }

  Widget _buildViewToggleButton() {
    return GestureDetector(
      onTap: () {
        setState(() {
          isExpanded = !isExpanded;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 7),
        decoration: const BoxDecoration(
          color: whiteF4F4,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(16),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              isExpanded
                  ? 'assets/icons/compactModeIcon.png'
                  : 'assets/icons/ExpandModeIcon.png',
              color: blue3F9D,
              scale: 3.5,
            ),
            sizedBoxWT5,
            Text_Widget(
              text: isExpanded ? 'View Less' : 'View More',
              fontSize: 16,
              fontweight: wt400,
              color: blue3F9D,
            ),
          ],
        ),
      ),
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

  String _resolveValue(String? controllerText, String? fallback) {
    if (controllerText != null && controllerText.trim().isNotEmpty) {
      return controllerText.trim();
    }
    if (fallback != null && fallback.trim().isNotEmpty) {
      return fallback.trim();
    }
    return '-';
  }
}
