import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../controllers/admin_controllers.dart';

class PermissionModule {
  final String key;
  final String title;
  final List<String> actions;

  const PermissionModule({
    required this.key,
    required this.title,
    required this.actions,
  });
}

class ReportItemPermission {
  final String key;
  final String title;
  final int index;

  const ReportItemPermission({
    required this.key,
    required this.title,
    required this.index,
  });
}

const List<ReportItemPermission> adminReportItems = [
  ReportItemPermission(key: 'all_customers_report', title: 'All Customers Report', index: 0),
  ReportItemPermission(key: 'existing_customers_report', title: 'Existing Customers Report', index: 1),
  ReportItemPermission(key: 'service_agreements_report', title: 'Service Agreements Report', index: 2),
  ReportItemPermission(key: 'company_adjustment_report', title: 'Company Adjustment Report', index: 3),
  ReportItemPermission(key: 'customer_consumption_report', title: 'Customer Consumption Report', index: 4),
  ReportItemPermission(key: 'deposit_report', title: 'Deposit Report', index: 5),
  ReportItemPermission(key: 'shifted_customers_report', title: 'Shifted Customers Report', index: 6),
  ReportItemPermission(key: 'daily_sales_report', title: 'Daily Sales Report', index: 7),
  ReportItemPermission(key: 'new_enquiries_report', title: 'New Enquiries Report', index: 8),
  ReportItemPermission(key: 'service_report', title: 'Service Report', index: 9),
  ReportItemPermission(key: 'complaints_report', title: 'Complaints Report', index: 10),
  ReportItemPermission(key: 'coupon_customers_report', title: 'Coupon Customers Report', index: 11),
  ReportItemPermission(key: 'coupon_redemption_report', title: 'Coupon Redemption Report', index: 12),
  ReportItemPermission(key: 'coupon_issue_report', title: 'Coupon Issue Report', index: 13),
  ReportItemPermission(key: 'dsr_clearance_report', title: 'DSR Clearance Report', index: 14),
  ReportItemPermission(key: 'store_report', title: 'Store Report', index: 15),
  ReportItemPermission(key: 'lost_adjustment_report', title: 'Lost Adjustment Report', index: 16),
  ReportItemPermission(key: 'price_request_report', title: 'Price Request Report', index: 17),
  ReportItemPermission(key: 'foc_request_report', title: 'FOC Request Report', index: 18),
  ReportItemPermission(key: 'cancelled_dsr_report', title: 'Cancelled DSR Report', index: 19),
  ReportItemPermission(key: 'performance_report', title: 'Performance Report', index: 20),
  ReportItemPermission(key: 're_active_report', title: 'Re-Active Report', index: 21),
];

const List<PermissionModule> adminPermissionModules = [
  PermissionModule(key: 'new_enquiry', title: 'New Enquiry', actions: ['view', 'edit']),
  PermissionModule(key: 'phone_order', title: 'Phone Order', actions: ['view']),
  PermissionModule(key: 'same_customer', title: 'Same Customer', actions: ['view']),
  PermissionModule(key: 'service_request', title: 'Service Request', actions: ['view']),
  PermissionModule(key: 'routes', title: 'Routes', actions: ['view', 'add', 'edit', 'delete']),
  PermissionModule(key: 'staffs', title: 'Staffs', actions: ['view', 'add', 'edit', 'delete', 'mark_vacation']),
  PermissionModule(key: 'coupons', title: 'Coupons', actions: ['view', 'add', 'delete']),
  PermissionModule(key: 'products', title: 'Products', actions: ['view', 'add', 'edit', 'delete']),
  PermissionModule(key: 'manage_notifications', title: 'Manage Notifications', actions: ['view', 'add']),
  PermissionModule(key: 'customers', title: 'Customers', actions: ['view', 'edit']),
  PermissionModule(key: 'reports', title: 'Reports', actions: ['view']),
  PermissionModule(key: 'complaint_category', title: 'Complaint Category', actions: ['view', 'add', 'edit', 'delete']),
  PermissionModule(key: 'region', title: 'Region', actions: ['view', 'add', 'edit', 'delete']),
  PermissionModule(key: 'location', title: 'Location', actions: ['view', 'add', 'edit', 'delete']),
  PermissionModule(key: 'buildings', title: 'Buildings', actions: ['view', 'add', 'edit', 'delete']),
  PermissionModule(key: 'customer_type', title: 'Customer Type', actions: ['view', 'add', 'edit', 'delete']),
  PermissionModule(key: 'add_job_role', title: 'Add Job Role', actions: ['view', 'add', 'edit', 'delete']),
  PermissionModule(key: 'current_supplier', title: 'Current Supplier', actions: ['view', 'add', 'edit', 'delete']),
  PermissionModule(key: 'update_agreement', title: 'Update Agreement', actions: ['view']),
  PermissionModule(key: 'update_permission', title: 'Update Permission', actions: ['view']),
  PermissionModule(key: 'dsr_clearance', title: 'DSR Clearance', actions: ['view']),
  PermissionModule(key: 'sales_clearance', title: 'Sales Clearance', actions: ['view']),
  PermissionModule(key: 'bulk_change', title: 'Bulk Change', actions: ['view']),
  PermissionModule(key: 'compositions', title: 'Compositions', actions: ['view', 'add', 'edit', 'delete']),
  PermissionModule(key: 'price_request', title: 'Price Request', actions: ['view']),
  PermissionModule(key: 'default_region', title: 'Default Region', actions: ['view']),
];

String getActionLabel(String actionKey) {
  switch (actionKey) {
    case 'view':
      return 'View';
    case 'view_all':
      return 'View';
    case 'add':
      return 'Add';
    case 'edit':
      return 'Edit';
    case 'delete':
      return 'Delete';
    case 'mark_vacation':
      return 'Mark Vacation';
    default:
      final reportItem = adminReportItems.firstWhere(
        (r) => r.key == actionKey,
        orElse: () => ReportItemPermission(key: actionKey, title: actionKey, index: -1),
      );
      return reportItem.title;
  }
}

class AdminPermissionsDialog extends StatelessWidget {
  final VoidCallback onSave;

  const AdminPermissionsDialog({
    super.key,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final dialogWidth = (screenSize.width * 0.85).clamp(320.0, 950.0);
    final dialogHeight = (screenSize.height * 0.85).clamp(400.0, 750.0);

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      backgroundColor: whiteFFFF,
      elevation: 8,
      child: Container(
        width: dialogWidth,
        height: dialogHeight,
        padding: const EdgeInsets.all(24),
        child: Consumer<AdminProvider>(
          builder: (context, adminPro, child) {
            final isAllSelected = adminPermissionModules.every((module) {
              final modPerms = adminPro.adminPermissions[module.key] ?? {};
              if (module.key == 'reports') {
                return modPerms['view_all'] == true || modPerms['view'] == true;
              }
              return module.actions.every((act) => modPerms[act] == true);
            });

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Dialog Header
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: blue3F9D.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.admin_panel_settings, color: blue3F9D, size: 28),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: 'Admin Permissions',
                            fontSize: 20,
                            fontweight: wt600,
                            color: black0000,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Select permissions for this admin user',
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: grey5454,
                            ),
                          ),
                        ],
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: () {
                        adminPro.toggleSelectAllGlobalPermissions(!isAllSelected);
                      },
                      icon: Icon(
                        isAllSelected ? Icons.deselect : Icons.select_all,
                        size: 18,
                        color: blue3F9D,
                      ),
                      label: Text(
                        isAllSelected ? 'Deselect All' : 'Select All',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: wt600,
                          color: blue3F9D,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: blue3F9D),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close, color: grey7070),
                      tooltip: 'Close',
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Divider(height: 1, color: greyEAED),
                const SizedBox(height: 16),

                // Modules Grid View
                Expanded(
                  child: SingleChildScrollView(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final crossAxisCount = constraints.maxWidth > 650 ? 2 : 1;
                        return Wrap(
                          spacing: 14,
                          runSpacing: 14,
                          children: adminPermissionModules.map((module) {
                            final itemWidth = crossAxisCount == 2
                                ? (constraints.maxWidth - 14) / 2
                                : constraints.maxWidth;
                            return SizedBox(
                              width: itemWidth,
                              child: module.key == 'reports'
                                  ? _buildReportsModuleCard(context, adminPro, module)
                                  : _buildModuleCard(context, adminPro, module),
                            );
                          }).toList(),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Divider(height: 1, color: greyEAED),
                const SizedBox(height: 16),

                // Footer Actions
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        fixedSize: const Size(120, 42),
                        side: const BorderSide(color: grey7070),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text(
                        'Cancel',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: wt600,
                          color: black0000,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        onSave();
                      },
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor: blue3F9D,
                        fixedSize: const Size(165, 42),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text(
                        'Save & Continue',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: wt600,
                          color: whiteFFFF,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildModuleCard(BuildContext context, AdminProvider adminPro, PermissionModule module) {
    final modulePerms = adminPro.adminPermissions[module.key] ?? {};
    final isModuleSelected = module.actions.every((act) => modulePerms[act] == true);

    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: greyEAED, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Module Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  module.title,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: wt600,
                    color: blue3F9D,
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  adminPro.toggleAllPermissionsForModule(module.key, !isModuleSelected);
                },
                borderRadius: BorderRadius.circular(6),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 4.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 18,
                        height: 18,
                        child: Checkbox(
                          value: isModuleSelected,
                          activeColor: blue3F9D,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          onChanged: (bool? val) {
                            if (val != null) {
                              adminPro.toggleAllPermissionsForModule(module.key, val);
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Select All',
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: wt600,
                          color: isModuleSelected ? blue3F9D : grey5454,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Divider(height: 1, color: greyF4F4),
          const SizedBox(height: 8),

          // Action Checkboxes
          Wrap(
            spacing: 12,
            runSpacing: 6,
            children: module.actions.map((act) {
              final isChecked = modulePerms[act] ?? false;
              return InkWell(
                onTap: () {
                  adminPro.toggleAdminPermission(module.key, act, !isChecked);
                },
                borderRadius: BorderRadius.circular(6),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 2.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 20,
                        height: 20,
                        child: Checkbox(
                          value: isChecked,
                          activeColor: blue3F9D,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          onChanged: (bool? val) {
                            if (val != null) {
                              adminPro.toggleAdminPermission(module.key, act, val);
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        getActionLabel(act),
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: isChecked ? wt600 : wt500,
                          color: isChecked ? black0000 : grey5454,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildReportsModuleCard(
      BuildContext context, AdminProvider adminPro, PermissionModule module) {
    final modulePerms = adminPro.adminPermissions['reports'] ?? {};
    final isViewAll = modulePerms['view_all'] == true || modulePerms['view'] == true;

    final selectedIndividualCount = adminReportItems
        .where((item) => modulePerms[item.key] == true)
        .length;

    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: greyEAED, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Module Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  module.title,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: wt600,
                    color: blue3F9D,
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  final newVal = !isViewAll;
                  adminPro.toggleAllPermissionsForModule('reports', newVal);
                },
                borderRadius: BorderRadius.circular(6),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 4.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 18,
                        height: 18,
                        child: Checkbox(
                          value: isViewAll,
                          activeColor: blue3F9D,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          onChanged: (bool? val) {
                            if (val != null) {
                              adminPro.toggleAllPermissionsForModule('reports', val);
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Select All',
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: wt600,
                          color: isViewAll ? blue3F9D : grey5454,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Divider(height: 1, color: greyF4F4),
          const SizedBox(height: 8),

          // Row with "View All" checkbox & "View Individually" dropdown button
          Wrap(
            spacing: 16,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              // 1. View Checkbox
              InkWell(
                onTap: () {
                  final newVal = !isViewAll;
                  adminPro.toggleAllPermissionsForModule('reports', newVal);
                },
                borderRadius: BorderRadius.circular(6),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 2.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 20,
                        height: 20,
                        child: Checkbox(
                          value: isViewAll,
                          activeColor: blue3F9D,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          onChanged: (bool? val) {
                            if (val != null) {
                              adminPro.toggleAllPermissionsForModule('reports', val);
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'View',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: isViewAll ? wt600 : wt500,
                          color: isViewAll ? black0000 : grey5454,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // 2. View Individually Dropdown Trigger
              InkWell(
                onTap: () {
                  _showIndividualReportsDialog(context, adminPro);
                },
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: selectedIndividualCount > 0 ? blue3F9D.withOpacity(0.08) : greyF4F4,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: selectedIndividualCount > 0 ? blue3F9D.withOpacity(0.3) : greyEAED,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.list_alt_rounded,
                        size: 16,
                        color: selectedIndividualCount > 0 ? blue3F9D : grey5454,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'View Individually',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: selectedIndividualCount > 0 ? wt600 : wt500,
                          color: selectedIndividualCount > 0 ? blue3F9D : black0000,
                        ),
                      ),
                      if (selectedIndividualCount > 0) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                          decoration: BoxDecoration(
                            color: blue3F9D,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            '$selectedIndividualCount',
                            style: GoogleFonts.poppins(
                              fontSize: 10,
                              fontWeight: wt600,
                              color: whiteFFFF,
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(width: 4),
                      Icon(
                        Icons.arrow_drop_down,
                        size: 18,
                        color: selectedIndividualCount > 0 ? blue3F9D : grey7070,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Chips preview if individual reports selected and view all is not active
          if (!isViewAll && selectedIndividualCount > 0) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: adminReportItems
                  .where((r) => modulePerms[r.key] == true)
                  .take(4)
                  .map((r) {
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                    color: blue3F9D.withOpacity(0.06),
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: blue3F9D.withOpacity(0.15)),
                  ),
                  child: Text(
                    r.title,
                    style: GoogleFonts.poppins(
                      fontSize: 10,
                      fontWeight: wt500,
                      color: blue3F9D,
                    ),
                  ),
                );
              }).toList(),
            ),
            if (selectedIndividualCount > 4)
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(
                  '+${selectedIndividualCount - 4} more selected',
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    fontWeight: wt500,
                    color: grey5454,
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }

  void _showIndividualReportsDialog(BuildContext context, AdminProvider adminPro) {
    showDialog(
      context: context,
      builder: (dialogCtx) {
        String searchQuery = '';
        return StatefulBuilder(
          builder: (context, setDialogState) {
            final modulePerms = adminPro.adminPermissions['reports'] ?? {};
            final filteredItems = adminReportItems.where((item) {
              if (searchQuery.isEmpty) return true;
              return item.title.toLowerCase().contains(searchQuery.toLowerCase());
            }).toList();

            final allFilteredSelected = filteredItems.isNotEmpty &&
                filteredItems.every((item) => modulePerms[item.key] == true);

            return Dialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              backgroundColor: whiteFFFF,
              child: Container(
                constraints: const BoxConstraints(maxWidth: 480, maxHeight: 580),
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: blue3F9D.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(Icons.list_alt_rounded, color: blue3F9D, size: 20),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              'Individual Reports Access',
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: wt600,
                                color: black0000,
                              ),
                            ),
                          ],
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, size: 20, color: grey7070),
                          onPressed: () => Navigator.of(dialogCtx).pop(),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Search input
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'Search report name...',
                        hintStyle: GoogleFonts.poppins(fontSize: 12, color: grey7070),
                        prefixIcon: const Icon(Icons.search, size: 18, color: grey7070),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: greyEAED),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: greyEAED),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                          borderSide: const BorderSide(color: blue3F9D),
                        ),
                        filled: true,
                        fillColor: whiteF7F7,
                      ),
                      onChanged: (val) {
                        setDialogState(() {
                          searchQuery = val;
                        });
                      },
                    ),
                    const SizedBox(height: 10),

                    // Select All / Deselect All Bar
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${adminReportItems.where((r) => modulePerms[r.key] == true).length} of ${adminReportItems.length} selected',
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            fontWeight: wt500,
                            color: grey5454,
                          ),
                        ),
                        Row(
                          children: [
                            TextButton(
                              onPressed: () {
                                final willSelect = !allFilteredSelected;
                                for (var item in filteredItems) {
                                  adminPro.toggleAdminPermission('reports', item.key, willSelect);
                                }
                                if (willSelect) {
                                  adminPro.toggleAdminPermission('reports', 'view_all', false);
                                  adminPro.toggleAdminPermission('reports', 'view', false);
                                }
                                setDialogState(() {});
                              },
                              child: Text(
                                allFilteredSelected ? 'Deselect All' : 'Select All',
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: wt600,
                                  color: blue3F9D,
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                for (var item in adminReportItems) {
                                  adminPro.toggleAdminPermission('reports', item.key, false);
                                }
                                setDialogState(() {});
                              },
                              child: Text(
                                'Clear All',
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  fontWeight: wt500,
                                  color: grey7070,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Divider(height: 1, color: greyEAED),
                    const SizedBox(height: 6),

                    // Reports List
                    Flexible(
                      child: ListView.separated(
                        shrinkWrap: true,
                        itemCount: filteredItems.length,
                        separatorBuilder: (context, index) => const Divider(height: 1, color: greyF4F4),
                        itemBuilder: (context, index) {
                          final report = filteredItems[index];
                          final isChecked = modulePerms[report.key] ?? false;

                          return InkWell(
                            onTap: () {
                              final willCheck = !isChecked;
                              adminPro.toggleAdminPermission('reports', report.key, willCheck);
                              if (willCheck) {
                                adminPro.toggleAdminPermission('reports', 'view_all', false);
                                adminPro.toggleAdminPermission('reports', 'view', false);
                              }
                              setDialogState(() {});
                            },
                            borderRadius: BorderRadius.circular(6),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: Checkbox(
                                      value: isChecked,
                                      activeColor: blue3F9D,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                                      onChanged: (bool? val) {
                                        if (val != null) {
                                          adminPro.toggleAdminPermission('reports', report.key, val);
                                          if (val) {
                                            adminPro.toggleAdminPermission('reports', 'view_all', false);
                                            adminPro.toggleAdminPermission('reports', 'view', false);
                                          }
                                          setDialogState(() {});
                                        }
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      report.title,
                                      style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        fontWeight: isChecked ? wt600 : wt400,
                                        color: isChecked ? black0000 : grey5454,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Divider(height: 1, color: greyEAED),
                    const SizedBox(height: 12),

                    // Done Button
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton(
                        onPressed: () => Navigator.of(dialogCtx).pop(),
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: blue3F9D,
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                        child: Text(
                          'Done',
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: wt600,
                            color: whiteFFFF,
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
      },
    );
  }
}

const List<PermissionModule> headCashierPermissionModules = [
  PermissionModule(key: 'dashboard', title: 'Dashboard', actions: ['view']),
  PermissionModule(key: 'settlement_report', title: 'Settlement Report', actions: ['view']),
  PermissionModule(key: 'credit_settlement_report', title: 'Credit Settlement Report', actions: ['view', 'edit']),
  PermissionModule(key: 'corporate_customers', title: 'Corporate Customers', actions: ['view', 'edit']),
  PermissionModule(key: 'credit_sheet', title: 'Credit Sheet', actions: ['view', 'edit']),
  PermissionModule(key: 'bank_transfer', title: 'Bank Transfer', actions: ['view', 'edit']),
  PermissionModule(key: 'payment_link', title: 'Payment Link', actions: ['view', 'edit']),
];

class HeadCashierPermissionsDialog extends StatelessWidget {
  final VoidCallback onSave;

  const HeadCashierPermissionsDialog({
    super.key,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final dialogWidth = (screenSize.width * 0.85).clamp(320.0, 950.0);
    final dialogHeight = (screenSize.height * 0.85).clamp(400.0, 750.0);

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      backgroundColor: whiteFFFF,
      elevation: 8,
      child: Container(
        width: dialogWidth,
        height: dialogHeight,
        padding: const EdgeInsets.all(24),
        child: Consumer<AdminProvider>(
          builder: (context, adminPro, child) {
            final isAllSelected = headCashierPermissionModules.every((module) {
              final modPerms = adminPro.adminPermissions[module.key] ?? {};
              return module.actions.every((act) => modPerms[act] == true);
            });

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Dialog Header
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: blue3F9D.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.point_of_sale, color: blue3F9D, size: 28),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: 'Head Cashier Permissions',
                            fontSize: 20,
                            fontweight: wt600,
                            color: black0000,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Select permissions for this head cashier user',
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              color: grey5454,
                            ),
                          ),
                        ],
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: () {
                        adminPro.toggleSelectAllGlobalPermissions(!isAllSelected);
                      },
                      icon: Icon(
                        isAllSelected ? Icons.deselect : Icons.select_all,
                        size: 18,
                        color: blue3F9D,
                      ),
                      label: Text(
                        isAllSelected ? 'Deselect All' : 'Select All',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: wt600,
                          color: blue3F9D,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: blue3F9D),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close, color: grey7070),
                      tooltip: 'Close',
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Divider(height: 1, color: greyEAED),
                const SizedBox(height: 16),

                // Modules Grid View
                Expanded(
                  child: SingleChildScrollView(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final crossAxisCount = constraints.maxWidth > 650 ? 2 : 1;
                        return Wrap(
                          spacing: 14,
                          runSpacing: 14,
                          children: headCashierPermissionModules.map((module) {
                            final itemWidth = crossAxisCount == 2
                                ? (constraints.maxWidth - 14) / 2
                                : constraints.maxWidth;
                            return SizedBox(
                              width: itemWidth,
                              child: _buildModuleCard(context, adminPro, module),
                            );
                          }).toList(),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Divider(height: 1, color: greyEAED),
                const SizedBox(height: 16),

                // Footer Actions
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        fixedSize: const Size(120, 42),
                        side: const BorderSide(color: grey7070),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text(
                        'Cancel',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: wt600,
                          color: black0000,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        onSave();
                      },
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor: blue3F9D,
                        fixedSize: const Size(165, 42),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: Text(
                        'Save & Continue',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: wt600,
                          color: whiteFFFF,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildModuleCard(BuildContext context, AdminProvider adminPro, PermissionModule module) {
    final modulePerms = adminPro.adminPermissions[module.key] ?? {};
    final isModuleSelected = module.actions.every((act) => modulePerms[act] == true);

    return Container(
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: greyEAED, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Module Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  module.title,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: wt600,
                    color: blue3F9D,
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  adminPro.toggleAllPermissionsForModule(module.key, !isModuleSelected);
                },
                borderRadius: BorderRadius.circular(6),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 4.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 18,
                        height: 18,
                        child: Checkbox(
                          value: isModuleSelected,
                          activeColor: blue3F9D,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          onChanged: (bool? val) {
                            if (val != null) {
                              adminPro.toggleAllPermissionsForModule(module.key, val);
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Select All',
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          fontWeight: wt600,
                          color: isModuleSelected ? blue3F9D : grey5454,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Divider(height: 1, color: greyF4F4),
          const SizedBox(height: 8),

          // Action Checkboxes
          Wrap(
            spacing: 12,
            runSpacing: 6,
            children: module.actions.map((act) {
              final isChecked = modulePerms[act] ?? false;
              return InkWell(
                onTap: () {
                  adminPro.toggleAdminPermission(module.key, act, !isChecked);
                },
                borderRadius: BorderRadius.circular(6),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 2.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 20,
                        height: 20,
                        child: Checkbox(
                          value: isChecked,
                          activeColor: blue3F9D,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          onChanged: (bool? val) {
                            if (val != null) {
                              adminPro.toggleAdminPermission(module.key, act, val);
                            }
                          },
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        getActionLabel(act),
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: isChecked ? wt600 : wt500,
                          color: isChecked ? black0000 : grey5454,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}


