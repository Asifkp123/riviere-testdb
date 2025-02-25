import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';

import '../../../../../Constants/myColors.dart';
import '../../../modalClass/modalClass.dart';


class CustomerSearchBarForSalesManagerCustomers extends StatefulWidget {
  final List<CustomerDetailsSalesManager> customersList;
  final Function(CustomerDetailsSalesManager) onCustomerSelected;
  final String label;
  final Color? textColor;
  final double? length;
  final double? boxHeight;
  final Color? iconColor;
  final Color? borderColor;
  final double? borderRadius;

  const CustomerSearchBarForSalesManagerCustomers({
    Key? key,
    required this.customersList,
    required this.onCustomerSelected,
    required this.label,
    this.textColor,
    this.length,
    this.boxHeight,
    this.iconColor,
    this.borderColor,
    this.borderRadius,
  }) : super(key: key);

  @override
  State<CustomerSearchBarForSalesManagerCustomers> createState() => _CustomerSearchBarForSalesManagerCustomersState();
}

class _CustomerSearchBarForSalesManagerCustomersState extends State<CustomerSearchBarForSalesManagerCustomers> {
  final TextEditingController _controller = TextEditingController();
  List<CustomerDetailsSalesManager> _filteredCustomers = [];
  final FocusNode _focusNode = FocusNode();
  bool _showSuggestions = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onSearchChanged);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    if (_controller.text.isEmpty) {
      setState(() {
        _filteredCustomers = [];
        _showSuggestions = false;
      });
      return;
    }

    final query = _controller.text.toLowerCase();
    final results = widget.customersList.where((customer) {

      return (customer.customerName?.toLowerCase().contains(query) ?? false) ||
          (customer.customerMobileNumber?.toLowerCase().contains(query) ?? false) ||
          (customer.customerBuildingName?.toLowerCase().contains(query) ?? false) ||
          (customer.customerEmail?.toLowerCase().contains(query) ?? false) ||
          (customer.customerLocation?.toLowerCase().contains(query) ?? false);
    }).toList();

    setState(() {
      _filteredCustomers = results;
      _showSuggestions = true;
    });
  }

  void _clearSearch() {
    setState(() {
      _controller.clear();
      _filteredCustomers = [];
      _showSuggestions = false;
    });
  }

  void _selectCustomer(CustomerDetailsSalesManager customer) {
    widget.onCustomerSelected(customer);
    _controller.text = customer.customerName ?? '';
    setState(() {
      _showSuggestions = false;
    });
    _focusNode.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: widget.boxHeight ?? 50,
          width: widget.length ?? width,
          child: TextField(
            controller: _controller,
            focusNode: _focusNode,
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.only(bottom: 11),
              filled: true,
              fillColor: whiteFFFF,
              hintText: widget.label,
              hintStyle: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: font14,
                  fontWeight: wt400,
                  color: widget.textColor ?? grey5454,
                ),
              ),
              prefixIcon: Icon(
                Icons.search,
                color: widget.iconColor ?? black0000,
              ),
              suffixIcon: _controller.text.isNotEmpty
                  ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed:() {
                    _controller.clear();
                    FocusScope.of(context).unfocus();
                  }
              )
                  : null,
              border: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.borderColor ?? greyDEDEDE,
                  width: 1.0,
                ),
                borderRadius: BorderRadius.circular(
                  (widget.borderRadius ?? 12),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.borderColor ?? greyDEDEDE,
                  width: 1.0,
                ),
                borderRadius: BorderRadius.circular(
                  (widget.borderRadius ?? 12),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
                borderSide: BorderSide(
                  color: widget.borderColor ?? greyDEDEDE,
                  width: 1,
                ),
              ),
            ),
            onTap: () {
              if (_controller.text.isNotEmpty) {
                setState(() {
                  _showSuggestions = true;
                });
              }
            },
          ),
        ),
        if (_showSuggestions && _filteredCustomers.isNotEmpty)
          Container(
            width: widget.length ?? width,
            constraints: const BoxConstraints(maxHeight: 200),
            margin: const EdgeInsets.only(top: 4),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: _filteredCustomers.length,
              itemBuilder: (context, index) {
                final customer = _filteredCustomers[index];
                return ListTile(
                  title: Text(
                    customer.customerName ?? 'No Name',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  subtitle: Text(
                    '${customer.customerMobileNumber ?? 'No Mobile'} | ${customer.customerLocation ?? 'No Location'}',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: () => _selectCustomer(customer),
                );
              },
            ),
          ),
      ],
    );
  }
}


// salesExicutive...........

class SalesExecutiveSearchBarForSalesManagerSalesExecutives extends StatefulWidget {
  final List<StaffDetailsClass> customersListSalesExecutive;
  final Function(StaffDetailsClass) onCustomerSelected;
  final String label;
  final Color? textColor;
  final double? length;
  final double? boxHeight;
  final Color? iconColor;
  final Color? borderColor;
  final double? borderRadius;

  const SalesExecutiveSearchBarForSalesManagerSalesExecutives({
    Key? key,
    required this.customersListSalesExecutive,
    required this.onCustomerSelected,
    required this.label,
    this.textColor,
    this.length,
    this.boxHeight,
    this.iconColor,
    this.borderColor,
    this.borderRadius,
  }) : super(key: key);

  @override
  State<SalesExecutiveSearchBarForSalesManagerSalesExecutives> createState() => _SalesExecutiveSearchBarForSalesManagerSalesExecutives();
}

class _SalesExecutiveSearchBarForSalesManagerSalesExecutives extends State<SalesExecutiveSearchBarForSalesManagerSalesExecutives> {
  final TextEditingController _controller = TextEditingController();
  List<StaffDetailsClass> _filteredCustomers = [];
  final FocusNode _focusNode = FocusNode();
  bool _showSuggestions = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onSearchChanged);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    if (_controller.text.isEmpty) {
      setState(() {
        _filteredCustomers = [];
        _showSuggestions = false;
      });
      return;
    }

    final query = _controller.text.toLowerCase();
    final results = widget.customersListSalesExecutive.where((customer) {

      return (customer.staffName?.toLowerCase().contains(query) ?? false) ||
          (customer.staffPhoneNumber?.toLowerCase().contains(query) ?? false) ||
          (customer.staffEmployeeId?.toLowerCase().contains(query) ?? false) ||
          (customer.staffEmiratesId?.toLowerCase().contains(query) ?? false) ||
          (customer.staffWhatsappNumber?.toLowerCase().contains(query) ?? false);
    }).toList();

    setState(() {
      _filteredCustomers = results;
      _showSuggestions = true;
    });
  }

  void _clearSearch() {
    setState(() {
      _controller.clear();
      _filteredCustomers = [];
      _showSuggestions = false;
    });
  }

  void _selectCustomer(StaffDetailsClass customer) {
    widget.onCustomerSelected(customer);
    _controller.text = customer.staffName ?? '';
    setState(() {
      _showSuggestions = false;
    });
    _focusNode.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: widget.boxHeight ?? 50,
          width: widget.length ?? width,
          child: TextField(
            controller: _controller,
            focusNode: _focusNode,
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.only(bottom: 11),
              filled: true,
              fillColor: whiteFFFF,
              hintText: widget.label,
              hintStyle: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: font14,
                  fontWeight: wt400,
                  color: widget.textColor ?? grey5454,
                ),
              ),
              prefixIcon: Icon(
                Icons.search,
                color: widget.iconColor ?? black0000,
              ),
              suffixIcon: _controller.text.isNotEmpty
                  ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed:() {
                    _controller.clear();
                    FocusScope.of(context).unfocus();
                  }
              )
                  : null,
              border: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.borderColor ?? greyDEDEDE,
                  width: 1.0,
                ),
                borderRadius: BorderRadius.circular(
                  (widget.borderRadius ?? 12),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.borderColor ?? greyDEDEDE,
                  width: 1.0,
                ),
                borderRadius: BorderRadius.circular(
                  (widget.borderRadius ?? 12),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
                borderSide: BorderSide(
                  color: widget.borderColor ?? greyDEDEDE,
                  width: 1,
                ),
              ),
            ),
            onTap: () {
              if (_controller.text.isNotEmpty) {
                setState(() {
                  _showSuggestions = true;
                });
              }
            },
          ),
        ),
        if (_showSuggestions && _filteredCustomers.isNotEmpty)
          Container(
            width: widget.length ?? width,
            constraints: const BoxConstraints(maxHeight: 200),
            margin: const EdgeInsets.only(top: 4),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: _filteredCustomers.length,
              itemBuilder: (context, index) {
                final customer = _filteredCustomers[index];
                return ListTile(
                  title: Text(
                    customer.staffName ?? 'No Name',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  subtitle: Text(
                    '${customer.staffEmployeeId ?? 'No Mobile'} | ${customer.staffPhoneNumber ?? 'No Location'}',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: () => _selectCustomer(customer),
                );
              },
            ),
          ),
      ],
    );
  }
}


