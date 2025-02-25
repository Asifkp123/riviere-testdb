import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/databaseFuctionsController.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:url_launcher/url_launcher.dart';

class CustomerDetailsScreen extends StatelessWidget {
  final CustomerDetails customer;

  const CustomerDetailsScreen({Key? key, required this.customer})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: 20),
              _buildCustomerInfo(),
              const SizedBox(height: 20),
              _buildLocationInfo(),
              const SizedBox(height: 20),
              _buildServiceInfo(),
              const SizedBox(height: 20),
              _buildAdditionalInfo(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                customer.customerName,
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                'Customer ID: ${customer.customerId}',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
          Row(
            children: [
              _buildActionButton(
                icon: Icons.phone,
                color: Colors.green,
                onPressed: () => _launchUrl('tel:${customer.mobileNumber}'),
              ),
              const SizedBox(width: 10),
              _buildActionButton(
                icon: Icons.message,
                color: Colors.green,
                onPressed: () =>
                    _launchUrl('https://wa.me/${customer.whatsappNumber}'),
              ),
              const SizedBox(width: 10),
              _buildActionButton(
                icon: Icons.email,
                color: Colors.blue,
                onPressed: () => _launchUrl('mailto:${customer.email}'),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: () {},
                //_showEditDialog(context),
                child: Text('Edit'),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: () => _showDeleteConfirmation(context),
                child: Text('Delete'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerInfo() {
    return _buildSection(
      title: 'Customer Information',
      children: [
        _buildInfoRow('Customer Type', customer.customerType),
        _buildInfoRow('Mobile', customer.mobileNumber),
        _buildInfoRow('WhatsApp', customer.whatsappNumber),
        _buildInfoRow('Email', customer.email),
        _buildInfoRow('Status', customer.status),
        _buildInfoRow('Bachelor', customer.isBachelor ? 'Yes' : 'No'),
        _buildInfoRow(
            'Existing Customer', customer.isExistingCustomer ? 'Yes' : 'No'),
      ],
    );
  }

  Widget _buildLocationInfo() {
    return _buildSection(
      title: 'Location Information',
      children: [
        _buildInfoRow('Region', customer.region),
        _buildInfoRow('Route', customer.routeNumber),
        _buildInfoRow('Building Name', customer.buildingName),
        _buildInfoRow('Building Number', customer.buildingNumber),
        _buildInfoRow('Floor', customer.floor),
        _buildInfoRow('Room Number', customer.roomNumber),
        _buildInfoRow('Street Name', customer.streetName),
        _buildInfoRow('Main Road', customer.mainRoad),
        _buildInfoRow('Landmark', customer.landMark),
      ],
    );
  }

  Widget _buildServiceInfo() {
    return _buildSection(
      title: 'Service Information',
      children: [
        _buildInfoRow(
            'Weekly Consumption', '${customer.weeklyConsumption} bottles'),
        _buildInfoRow('Current Consumption',
            '${customer.currentWeeklyConsumption} bottles'),
        _buildInfoRow('Bottle Price', '${customer.bottlePrice} AED'),
        _buildInfoRow(
            'Number of Dispensers', customer.numberOfDispensers.toString()),
        _buildInfoRow('Current Supplier', customer.currentSupplier),
        _buildInfoRow('Do Not Disturb', customer.doNotDisturb ? 'Yes' : 'No'),
      ],
    );
  }

  Widget _buildAdditionalInfo() {
    return _buildSection(
      title: 'Additional Information',
      children: [
        _buildInfoRow('Added Date', customer.addedDate.toString()),
        _buildInfoRow('Added By', customer.addedAdminType),
        if (customer.remark.isNotEmpty)
          _buildInfoRow('Remarks', customer.remark),
      ],
    );
  }

  Widget _buildSection(
      {required String title, required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 2,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 15),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          SizedBox(
            width: 200,
            child: Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return IconButton(
      icon: Icon(icon),
      color: color,
      onPressed: onPressed,
    );
  }

  Future<void> _launchUrl(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    }
  }

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Delete Customer'),
          content: Text('Are you sure you want to delete this customer?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
              ),
              onPressed: () async {
                try {
                  final provider = Provider.of<DatabaseFunctionProvider>(
                      context,
                      listen: false);
                  await provider.deleteCustomer(customer.customerId);
                  Navigator.pop(context); // Close dialog
                  Navigator.pop(context); // Return to customer list
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Customer deleted successfully')),
                  );
                } catch (e) {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Error deleting customer: $e')),
                  );
                }
              },
              child: Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  // void _showEditDialog(BuildContext context) {
  //   final _formKey = GlobalKey<FormState>();
  //   final _nameController = TextEditingController(text: customer.customerName);
  //   final _phoneController = TextEditingController(text: customer.mobileNumber);
  //   final _whatsappController =
  //       TextEditingController(text: customer.whatsappNumber);
  //   final _emailController = TextEditingController(text: customer.email);
  //   // Add other controllers as needed

  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return AlertDialog(
  //         title: Text('Edit Customer'),
  //         content: SingleChildScrollView(
  //           child: Form(
  //             key: _formKey,
  //             child: Column(
  //               mainAxisSize: MainAxisSize.min,
  //               children: [
  //                 TextFormField(
  //                   controller: _nameController,
  //                   decoration: InputDecoration(labelText: 'Name'),
  //                   validator: (value) =>
  //                       value?.isEmpty ?? true ? 'Required' : null,
  //                 ),
  //                 // Add other form fields
  //               ],
  //             ),
  //           ),
  //         ),
  //         actions: [
  //           TextButton(
  //             onPressed: () => Navigator.pop(context),
  //             child: Text('Cancel'),
  //           ),
  //           TextButton(
  //             onPressed: () async {
  //               if (_formKey.currentState?.validate() ?? false) {
  //                 try {
  //                   final provider = Provider.of<DatabaseFunctionProvider>(
  //                     context,
  //                     listen: false,
  //                   );
  //                   await provider.updateCustomer(
  //                     customerId: customer.customerId,
  //                     customerName: _nameController.text,
  //                     mobileNumber: _phoneController.text,
  //                     whatsappNumber: _whatsappController.text,
  //                     email: _emailController.text,
  //                     // Add other fields
  //                   );
  //                   Navigator.pop(context); // Close dialog
  //                   ScaffoldMessenger.of(context).showSnackBar(
  //                     SnackBar(content: Text('Customer updated successfully')),
  //                   );
  //                 } catch (e) {
  //                   ScaffoldMessenger.of(context).showSnackBar(
  //                     SnackBar(content: Text('Error updating customer: $e')),
  //                   );
  //                 }
  //               }
  //             },
  //             child: Text('Save'),
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }
}
