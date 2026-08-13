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
    case 'add':
      return 'Add';
    case 'edit':
      return 'Edit';
    case 'delete':
      return 'Delete';
    case 'mark_vacation':
      return 'Mark Vacation';
    default:
      return actionKey;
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
