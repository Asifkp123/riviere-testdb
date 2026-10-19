import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';

import '../../../../../Constants/myColors.dart';
import '../../../../Sales Executive/models/EnquiryModel.dart';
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
  final Function(String)? onSearchChanged;
  final TextEditingController controller; // Add controller as a parameter

  const CustomerSearchBarForSalesManagerCustomers({
    Key? key,
    required this.customersList,
    required this.onCustomerSelected,
    required this.label,
    required this.controller, // Require controller
    this.textColor,
    this.length,
    this.boxHeight,
    this.iconColor,
    this.borderColor,
    this.borderRadius,
    this.onSearchChanged,
  }) : super(key: key);

  @override
  State<CustomerSearchBarForSalesManagerCustomers> createState() =>
      _CustomerSearchBarForSalesManagerCustomersState();
}

class _CustomerSearchBarForSalesManagerCustomersState
    extends State<CustomerSearchBarForSalesManagerCustomers> {
  final FocusNode _focusNode = FocusNode();
  bool _showSuggestions = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onSearchChanged);
    _focusNode.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = widget.controller.text.trim();
    widget.onSearchChanged?.call(query);
    setState(() {
      _showSuggestions = query.isNotEmpty;
    });
  }

  void _clearSearch() {
    widget.controller.clear();
    widget.onSearchChanged?.call('');
    setState(() {
      _showSuggestions = false;
    });
    _focusNode.unfocus();
  }

  void _selectCustomer(CustomerDetailsSalesManager customer) {
    widget.onCustomerSelected(customer);
    widget.controller.text = customer.customerName ?? '';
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
            controller: widget.controller, // Use the passed controller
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
              suffixIcon: widget.controller.text.isNotEmpty
                  ? IconButton(
                icon: const Icon(Icons.clear),
                onPressed: _clearSearch,
              )
                  : null,
              border: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.borderColor ?? whiteFFFF,
                  width: 0.5,
                ),
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.borderColor ?? whiteFFFF,
                  width: 0.5,
                ),
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
                borderSide: BorderSide(
                  color: widget.borderColor ?? whiteFFFF,
                  width: 0.5,
                ),
              ),
            ),
            onTap: () {
              if (widget.controller.text.isNotEmpty) {
                setState(() {
                  _showSuggestions = true;
                });
              }
            },
          ),
        ),
        if (_showSuggestions && widget.customersList.isNotEmpty)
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
              itemCount: widget.customersList.length,
              itemBuilder: (context, index) {
                final customer = widget.customersList[index];
                return ListTile(
                  title: Text(
                    customer.customerName ?? 'No Name',
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text(
                    '${customer.customerMobileNumber ?? ''} | Route - ${customer.customerRoute ?? ''}',
                    style: GoogleFonts.poppins(fontSize: 12),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: () => _selectCustomer(customer),
                );
              },
            ),
          )
        else if (_showSuggestions)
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
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                "No data found",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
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
  final ValueChanged<String>? onChanged;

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
    this.onChanged,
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
    widget.onChanged?.call(_controller.text);
    if (_controller.text.isEmpty) {
      setState(() {
        _filteredCustomers = [];
        _showSuggestions = false;
      });
      return;
    }

    final query = _controller.text.toLowerCase();
    final results = widget.customersListSalesExecutive.where((customer) {

      return (customer.staffName.toLowerCase().contains(query)) ||
          (customer.staffPhoneNumber.toLowerCase().contains(query)) ||
          (customer.staffEmployeeId.toLowerCase().contains(query)) ||
          (customer.staffEmiratesId.toLowerCase().contains(query)) ||
          (customer.staffWhatsappNumber.toLowerCase().contains(query)) ||
          (customer.isSpareStaff && 'spare'.contains(query));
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
    widget.onChanged?.call('');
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
        if (_showSuggestions)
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
            child: _filteredCustomers.isNotEmpty
                ? ListView.builder(
              shrinkWrap: true,
              itemCount: _filteredCustomers.length,
              itemBuilder: (context, index) {
                final customer = _filteredCustomers[index];
                return ListTile(
                  title: Row(
                    children: [
                      Expanded(
                        child: Text(
                          customer.staffName.isNotEmpty ? customer.staffName : 'No Name',
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      if (customer.isSpareStaff)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: blue3F9D,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            "Spare",
                            style: TextStyle(fontSize: 10, color: whiteFFFF, fontWeight: FontWeight.bold),
                          ),
                        ),
                      if (customer.isDeactivated)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.red.shade50,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.red.shade200),
                          ),
                          child: Text(
                            "Inactive",
                            style: TextStyle(fontSize: 10, color: Colors.red.shade700, fontWeight: FontWeight.bold),
                          ),
                        ),
                    ],
                  ),
                  subtitle: Text(
                    '${customer.staffPhoneNumber} | Route - ${customer.staffRoute.join(",")}',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: () => _selectCustomer(customer),
                );
              },
            ):
               const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  "No data found",
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ),
            ),


      ],
    );
  }
}


// salesMen...........

class SalesMenSearchBarForSalesManager extends StatefulWidget {
  final List<StaffDetailsClass> staffListSalesMen;
  final Function(StaffDetailsClass) onCustomerSelected;
  final String label;
  final Color? textColor;
  final double? length;
  final double? boxHeight;
  final Color? iconColor;
  final Color? borderColor;
  final double? borderRadius;
  final Function(String)? onSearchChanged;

  const SalesMenSearchBarForSalesManager({
    Key? key,
    required this.staffListSalesMen,
    required this.onCustomerSelected,
    required this.label,
    this.textColor,
    this.length,
    this.boxHeight,
    this.iconColor,
    this.borderColor,
    this.borderRadius,
    this.onSearchChanged,
  }) : super(key: key);

  @override
  State<SalesMenSearchBarForSalesManager> createState() => _SalesMenSearchBarForSalesManagerState();
}

class _SalesMenSearchBarForSalesManagerState extends State<SalesMenSearchBarForSalesManager> {
  final TextEditingController _controller = TextEditingController();
  List<StaffDetailsClass> _filteredSalesMen = [];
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
        _filteredSalesMen = [];
        _showSuggestions = false;
      });
      return;
    }

    final query = _controller.text.toLowerCase();
    final results = widget.staffListSalesMen.where((customer) {

      return (customer.staffName?.toLowerCase().contains(query) ?? false) ||
          (customer.staffPhoneNumber?.toLowerCase().contains(query) ?? false) ||
          (customer.staffEmployeeId?.toLowerCase().contains(query) ?? false) ||
          (customer.staffEmiratesId?.toLowerCase().contains(query) ?? false) ||
          (customer.staffWhatsappNumber?.toLowerCase().contains(query) ?? false);
    }).toList();

    setState(() {
      _filteredSalesMen = results;
      _showSuggestions = true;
    });
  }

  void _clearSearch() {
    setState(() {
      _controller.clear();
      _filteredSalesMen = [];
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
        if (_showSuggestions)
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
            child: _filteredSalesMen.isNotEmpty
                ? ListView.builder(
              shrinkWrap: true,
              itemCount: _filteredSalesMen.length,
              itemBuilder: (context, index) {
                final customer = _filteredSalesMen[index];
                return ListTile(
                  title: Text(
                    customer.staffName ?? 'No Name',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  subtitle: Text(
                    '${customer.staffPhoneNumber} | Route - ${customer.staffRoute.join(",")}',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: () => _selectCustomer(customer),
                );
              },
            )
                : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'No data found',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Colors.grey,
                ),
              ),
            ),
          ),

      ],
    );
  }
}



// salesExecutiveDetails Page Search...........

class SalesExecutiveDetailsPageSearch  extends StatefulWidget {
  final List<EnquiryModel> staffDetailPageListSalesExecutive;
  final Function(EnquiryModel) onCustomerSelected;
  final String label;
  final Color? textColor;
  final double? length;
  final double? boxHeight;
  final Color? iconColor;
  final Color? borderColor;
  final double? borderRadius;

  const SalesExecutiveDetailsPageSearch({
    Key? key,
    required this.staffDetailPageListSalesExecutive,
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
  State<SalesExecutiveDetailsPageSearch> createState() => _SalesExecutiveDetailsPageSearchState();
}

class _SalesExecutiveDetailsPageSearchState  extends State<SalesExecutiveDetailsPageSearch> {
  final TextEditingController _controller = TextEditingController();
  List<EnquiryModel> _filteredSalesExecutive = [];
  final FocusNode _focusNode = FocusNode();
  bool _showSuggestions = false;
  bool _isDateSelected = false;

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
  void updateDateSelection(bool isSelected) {
    setState(() {
      _isDateSelected = isSelected;
    });
  }

  void _onSearchChanged() {
    if (_controller.text.isEmpty) {
      setState(() {
        _filteredSalesExecutive = [];
        _showSuggestions = false;
      });
      return;
    }

    // Only search if date is selected or if there are items in the list
    if (_isDateSelected || widget.staffDetailPageListSalesExecutive.isNotEmpty) {
      final query = _controller.text.toLowerCase();
      final results = widget.staffDetailPageListSalesExecutive.where((customer) {
        return (customer.customerName?.toLowerCase().contains(query) ?? false) ||
            (customer.customerPhone.toLowerCase().contains(query) ?? false);
      }).toList();

      setState(() {
        _filteredSalesExecutive = results;
        _showSuggestions = true;
      });
    } else {
      // If no date selected and list is empty, don't show any results
      setState(() {
        _filteredSalesExecutive = [];
        _showSuggestions = false;
      });
    }
  }

  void _clearSearch() {
    setState(() {
      _controller.clear();
      _filteredSalesExecutive = [];
      _showSuggestions = false;
    });
  }

  void _selectCustomer(EnquiryModel customer) {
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
              if (_controller.text.isNotEmpty &&
                  (_isDateSelected || widget.staffDetailPageListSalesExecutive.isNotEmpty)) {
                setState(() {
                  _showSuggestions = true;
                });
              }
            },
          ),
        ),
        if (_showSuggestions && _filteredSalesExecutive.isNotEmpty)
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
              itemCount: _filteredSalesExecutive.length,
              itemBuilder: (context, index) {
                final customer = _filteredSalesExecutive[index];
                return ListTile(
                  title: Text(
                    customer.customerName ?? 'No Name',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  subtitle: Text(
                    '${customer.customerPhone } | Route - ${customer.route}',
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

// DriverHome.......Search......
class DriverSearch extends StatefulWidget {
  final List<StaffDetailsClass> staffDetailPageListDriver;
  final Function(StaffDetailsClass) onCustomerSelected;
  final String label;
  final Color? textColor;
  final double? length;
  final double? boxHeight;
  final Color? iconColor;
  final Color? borderColor;
  final double? borderRadius;
  final TextEditingController controller;

  const DriverSearch({
    Key? key,
    required this.staffDetailPageListDriver,
    required this.onCustomerSelected,
    required this.label,
    required this.controller,
    this.textColor,
    this.length,
    this.boxHeight,
    this.iconColor,
    this.borderColor,
    this.borderRadius,
  }) : super(key: key);

  @override
  State<DriverSearch> createState() => _DriverSearchState();
}

class _DriverSearchState extends State<DriverSearch> {
  List<StaffDetailsClass> _filteredDriverList = [];
  final FocusNode _focusNode = FocusNode();
  bool _showSuggestions = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onSearchChanged);
    print("Initial driver list size: ${widget.staffDetailPageListDriver.length}"); // Debug
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onSearchChanged);
    _focusNode.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = widget.controller.text.trim().toLowerCase();
    print("Search query: '$query'"); // Debug
    print("Input list size: ${widget.staffDetailPageListDriver.length}"); // Debug

    if (query.isEmpty) {
      setState(() {
        _filteredDriverList = [];
        _showSuggestions = false;
      });
      return;
    }

    final results = widget.staffDetailPageListDriver.where((customer) {
      final name = customer.staffName?.toLowerCase() ?? '';
      final phone = customer.staffPhoneNumber?.toLowerCase() ?? '';
      final empId = customer.staffEmployeeId?.toLowerCase() ?? '';
      return name.contains(query) || phone.contains(query) || empId.contains(query);
    }).toList();

    print("Filtered results: ${results.length}"); // Debug
    setState(() {
      _filteredDriverList = results;
      _showSuggestions = true;
    });
  }

  void _clearSearch() {
    setState(() {
      widget.controller.clear();
      _filteredDriverList = [];
      _showSuggestions = false;
    });
    _focusNode.unfocus();
  }

  void _selectCustomer(StaffDetailsClass staff) {
    widget.onCustomerSelected(staff);
    widget.controller.text = staff.staffName ?? '';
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
            controller: widget.controller,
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
              suffixIcon: widget.controller.text.isNotEmpty
                  ? IconButton(
                icon: const Icon(Icons.clear),
                onPressed: _clearSearch,
              )
                  : null,
              border: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.borderColor ?? greyDEDEDE,
                  width: 1.0,
                ),
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: widget.borderColor ?? greyDEDEDE,
                  width: 1.0,
                ),
                borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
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
              setState(() {
                _showSuggestions = true;
                _filteredDriverList = widget.controller.text.isEmpty
                    ? widget.staffDetailPageListDriver
                    : _filteredDriverList;
              });
            },
          ),
        ),
        if (_showSuggestions)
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
            child: _filteredDriverList.isNotEmpty
                ? ListView.builder(
              shrinkWrap: true,
              itemCount: _filteredDriverList.length,
              itemBuilder: (context, index) {
                final customer = _filteredDriverList[index];
                print("Rendering suggestion: ${customer.staffName}"); // Debug
                return ListTile(
                  title: Text(
                    customer.staffName ?? 'No Name',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  subtitle: Text(
                    '${customer.staffPhoneNumber} | Route - ${customer.staffRoute.join(",")}',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: () => _selectCustomer(customer),
                );
              },
            )
                : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'No data found',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Colors.grey,
                ),
              ),
            ),
          ),
      ],
    );
  }
}



