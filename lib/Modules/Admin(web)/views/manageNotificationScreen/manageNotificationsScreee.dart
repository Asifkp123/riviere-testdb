import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:riviere/Modules/Admin(web)/views/manageNotificationScreen/createNotificationScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/manageNotificationScreen/regionTab.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'editNotificationScreen.dart';

import 'package:riviere/Modules/Admin(web)/widgets/admin_filter_widget.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_filter_widgets.dart';

class ManageNotificationsScreen extends StatefulWidget {
  const ManageNotificationsScreen({super.key});

  @override
  State<ManageNotificationsScreen> createState() =>
      _ManageNotificationsScreenState();
}

class _ManageNotificationsScreenState extends State<ManageNotificationsScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _notificationSearchController =
      TextEditingController();
  AdminFilterModel? appliedFilters;

  @override
  void dispose() {
    _notificationSearchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // ─── Helper: _hasActiveFilters ───
  bool _hasActiveFilters(
    AdminProvider adminValue,
    DashboardScreenProviderForAdmin dashValue,
  ) {
    return (appliedFilters != null && appliedFilters!.hasAnyFilter) ||
        adminValue.hasActiveManageNotificationFilters ||
        (dashValue.selectedEmployee != null &&
            dashValue.selectedEmployee != 'All');
  }

  // ─── Helper: _onRefresh ───
  void _onRefresh(
    AdminProvider adminValue,
    DashboardScreenProviderForAdmin dashValue,
  ) {
    setState(() {
      appliedFilters = null;
    });
    _notificationSearchController.clear();
    adminValue.resetManageNotificationFilters(context);
    adminValue.getNotification(isInitialLoad: true);
  }

  // ─── Helper: _openFilterDialog ───
  Future<void> _openFilterDialog(
    BuildContext context,
    AdminProvider adminValue,
    DashboardScreenProviderForAdmin dashValue,
  ) async {
    if (adminValue.jobRollModelList.isEmpty) {
      await adminValue.getJobRollForAdmin();
    }
    if (adminValue.regionModelList.isEmpty) {
      await adminValue.fetchRegions();
    }
    if (!context.mounted) return;

    final regionNames = adminValue.regionModelList
        .map((e) => e.regionName ?? '')
        .where((n) => n.trim().isNotEmpty)
        .toList();
    final regions = ['All', ...regionNames];

    final jobRoles = [
      'All',
      ...adminValue.jobRollModelList.map((e) => e.jobRollTitle),
      'Customer',
    ];

    final result = await showDialog<AdminFilterModel>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) {
        return AdminFilterWidget(
          title: 'Filters',
          initialFilter: appliedFilters,
          showDate: false,
          showRegion: true,
          showRoute: true,
          showStaffType: true,
          staffTypeHeading: 'Job Role',
          staffTypes: jobRoles,
          showStaff: false,
          showLocation: false,
          showBuildingDetails: false,
          showCustomerType: false,
          showStatus: false,
          showProduct: false,
          showServiceDay: false,
          showFoc: false,
          showMFoc: false,
          showPetBottle: false,
          showPrice: false,
          showDsrBottles: false,
          regions: regions,
          routes: [
            'All',
            ...adminValue.getRoutesByRegion(
              context,
              adminValue.selectedNotificationRegion.isEmpty
                  ? 'All'
                  : adminValue.selectedNotificationRegion,
            ),
          ],
          onGetRoutesByRegion: (region) {
            return [
              'All',
              ...adminValue.getRoutesByRegion(context, region ?? 'All'),
            ];
          },
          onRegionChanged: (region) async {
            final sel = (region == null || region == 'All') ? 'All' : region;
            adminValue.filterForNotification(sel, context);
          },
          onRouteChange: (route) async {
            final sel = (route == null || route == 'All') ? 'All' : route;
            adminValue.setNotificationListRouteFilter(sel, context);
          },
        );
      },
    );

    if (result != null) {
      if (!mounted) return;
      setState(() {
        appliedFilters = result.hasAnyFilter ? result : null;
      });

      // Apply Region
      final selectedReg = (result.region != null && result.region != 'All')
          ? result.region!
          : 'All';
      adminValue.filterForNotification(selectedReg, context);

      // Apply Route
      final selectedRoute = (result.route != null && result.route != 'All')
          ? result.route!
          : 'All';
      adminValue.setNotificationListRouteFilter(selectedRoute, context);

      // Apply Job Role
      final selectedRole =
          (result.staffType != null && result.staffType != 'All')
              ? result.staffType!
              : 'All';
      dashValue.setSelectedEmployee(selectedRole);

      adminValue.applyNotificationFilters(context);
    }
  }

  void _onJobRoleTabSelected(
    String role,
    DashboardScreenProviderForAdmin dashValue,
    AdminProvider adminValue,
  ) {
    dashValue.setSelectedEmployee(role);
    if (appliedFilters != null) {
      setState(() {
        appliedFilters = AdminFilterModel(
          region: appliedFilters!.region,
          route: appliedFilters!.route,
          staffType: role == 'All' ? null : role,
          staffTypeHeading: 'Job Role',
        );
        if (!appliedFilters!.hasAnyFilter) {
          appliedFilters = null;
        }
      });
    }
    adminValue.applyNotificationFilters(context);
  }

  @override
  Widget build(BuildContext context) {
    final adminProvider = Provider.of<AdminProvider>(context, listen: false);
    if (adminProvider.notificationList.isEmpty &&
        !adminProvider.isLoading &&
        adminProvider.hasMore) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        adminProvider.getNotification();
      });
    }

    return Scaffold(
      backgroundColor: whiteF7F7,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          children: [
            _buildTopBar(context),
            const SizedBox(height: 10),
            _buildJobRoleTabs(context),
            const SizedBox(height: 10),
            Expanded(child: _buildNotificationList(context)),
          ],
        ),
      ),
    );
  }

  // ---------------- Top Bar with search + Region + Route + Create ----------------
  Widget _buildTopBar(BuildContext context) {
    return Consumer2<AdminProvider, DashboardScreenProviderForAdmin>(
      builder: (context, adminValue, dashValue, _) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: cl000000.withOpacity(0.06),
                spreadRadius: 0,
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text_Widget(
                    text: "Manage Notifications",
                    fontweight: FontWeight.w600,
                    fontSize: 20,
                  ),
                  const Spacer(),
                  CustomSearchFieldForReports(
                    controller: _notificationSearchController,
                    width: 250,
                    hintText: 'Search here',
                    onChanged: (text) {
                      adminValue.setNotificationListSearchQuery(text, context);
                    },
                    onSubmitted: (text) {
                      adminValue.setNotificationListSearchQuery(text, context);
                    },
                  ),
                  const SizedBox(width: 10),
                  ReportFilterButton(
                    onTap: () =>
                        _openFilterDialog(context, adminValue, dashValue),
                    hasActiveFilters: _hasActiveFilters(adminValue, dashValue),
                  ),
                  const SizedBox(width: 10),
                  ReportSearchButton(
                    onTap: () {
                      adminValue.applyNotificationFilters(context);
                    },
                  ),
                  const SizedBox(width: 10),
                  ReportActionButton(
                    icon: Icons.refresh,
                    tooltip: 'Refresh',
                    onTap: () => _onRefresh(adminValue, dashValue),
                  ),
                  if (adminValue.canAdd('manage_notifications')) ...[
                    const SizedBox(width: 10),
                    PrimaryButton_Widget(
                      width: 200,
                      text: 'Create Notification',
                      fontSize: 14,
                      fontweight: wt500,
                      height: 40,
                      onPressed: () {
                        adminValue.clearNotificationFields();
                        callNext(const CreateNotificationScreen(), context);
                      },
                    ),
                  ],
                ],
              ),
              AdminAppliedFiltersWidget(appliedFilters: appliedFilters),
            ],
          ),
        );
      },
    );
  }

  // ---------------- JobRole Tabs ----------------
  Widget _buildJobRoleTabs(BuildContext context) {
    return Consumer2<DashboardScreenProviderForAdmin, AdminProvider>(
        builder: (context, sidebarProvider, admin, child) {
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _jobRoleButton(
              context,
              title: 'All',
              selected: sidebarProvider.selectedEmployee == null ||
                  sidebarProvider.selectedEmployee == 'All',
              count: admin.notificationList.length,
              onTap: () {
                _onJobRoleTabSelected('All', sidebarProvider, admin);
              },
            ),
            ...admin.jobRollModelList.map((jobRole) {
              int roleCount = admin.getCountForJobroleNotificationFilter(
                  admin.selectedNotificationRegion.isEmpty
                      ? 'All'
                      : admin.selectedNotificationRegion,
                  jobRole.jobRollTitle);
              return _jobRoleButton(
                context,
                title: jobRole.jobRollTitle,
                selected:
                    sidebarProvider.selectedEmployee == jobRole.jobRollTitle,
                count: roleCount,
                onTap: () {
                  _onJobRoleTabSelected(
                      jobRole.jobRollTitle, sidebarProvider, admin);
                },
              );
            }),
            _jobRoleButton(
              context,
              title: 'Customer',
              selected: sidebarProvider.selectedEmployee == 'Customer',
              count: admin.getCountForJobroleNotificationFilter(
                  admin.selectedNotificationRegion.isEmpty
                      ? 'All'
                      : admin.selectedNotificationRegion,
                  'Customer'),
              onTap: () {
                _onJobRoleTabSelected('Customer', sidebarProvider, admin);
              },
            ),
          ],
        ),
      );
    });
  }

  Widget _jobRoleButton(BuildContext context,
      {required String title,
      required bool selected,
      required int count,
      required VoidCallback onTap}) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: selected ? blue3F9D : Colors.grey),
            color: selected ? blue3F9D : Colors.white,
          ),
          child: Row(
            children: [
              Text(
                title,
                style: TextStyle(color: selected ? Colors.white : Colors.black),
              ),
              const SizedBox(width: 10),
              if (selected)
                Container(
                  decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(15)),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  child: Text(
                    count.toString(),
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                )
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- Region Tab ----------------
  Widget _buildRegionTab(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4),
      child: getContentForEmployee(context),
    );
  }

  // ---------------- Optimized Notification List ----------------
  Widget _buildNotificationList(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context55, admin, child) {
        // Initial loading
        if (admin.isLoading && admin.filteredStaffListForNotification.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        // No data
        if (admin.filteredStaffListForNotification.isEmpty) {
          return const Center(
            child: Text(
              "No notifications",
              style: TextStyle(color: Colors.black, fontSize: 23),
            ),
          );
        }

        return NotificationListener<ScrollNotification>(
          onNotification: (scrollInfo) {
            // Trigger pagination when within 200 pixels of bottom
            if (!admin.isLoading &&
                admin.hasMore &&
                scrollInfo.metrics.pixels >=
                    scrollInfo.metrics.maxScrollExtent - 200) {
              admin.getNotification();
            }
            return false;
          },
          child: MasonryGridView.count(
            controller: _scrollController,
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: admin.filteredStaffListForNotification.length +
                (admin.hasMore ? 1 : 0),
            itemBuilder: (contexta, index) {
              // Loading indicator at the end for pagination
              if (index == admin.filteredStaffListForNotification.length) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(12.0),
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              final data = admin.filteredStaffListForNotification[index];

              return Container(
                key: ValueKey(data.notificationId),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text_Widget(
                      text: data.notificationTitle,
                      fontSize: 14,
                      fontweight: wt700,
                    ),
                    Text_Widget(
                      text: data.notificationDescription,
                      fontSize: 14,
                      fontweight: wt500,
                    ),
                    Text_Widget(
                      text: data.notificationAddedTime,
                      fontSize: 12,
                      fontweight: wt400,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        InkWell(
                          onTap: () {
                            admin.notificationTitleController.text =
                                data.notificationTitle;
                            admin.notificationDescriptionController.text =
                                data.notificationDescription;
                            admin.setNotificationPageRegion(
                                data.notificationRegionName.join(","));
                            admin.setNotificationPageRoutes(
                                data.notificationRouteName.join(","));

                            callNext(
                              Editnotificationscreen(
                                notificationId: data.notificationId,
                                notificationRegionName:
                                    admin.notificationRegion.split(","),
                                notificationRoutesName:
                                    admin.notificationRoutes.split(","),
                                notificationJobRole: data.notificationJobRole,
                                notificationTitle: data.notificationTitle,
                                notificationDescription:
                                    data.notificationDescription,
                                notificationDatetime:
                                    data.notificationAddedTime,
                              ),
                              context,
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(30),
                              border:
                                  Border.all(color: const Color(0xFF2C3F9D)),
                            ),
                            child:
                                Image.asset("assets/editIcons.png", scale: 6),
                          ),
                        ),
                        const SizedBox(width: 10),
                        if (admin.canDelete('manage_notifications'))
                          InkWell(
                            onTap: () {
                              print(' FIOJRIOFRFRRJIFERI ');
                              showDeleteConfirmationDialoggg(
                                context,
                                sub:
                                    "Are you sure you want to delete the notification?",
                                cancelText: "Cancel",
                                okText: "Delete",
                                onOkPressed: () {
                                  admin.deletedNotifications(
                                      data.notificationId, context);
                                },
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: red04700),
                              ),
                              child: const Icon(
                                Icons.delete_outline_outlined,
                                color: Colors.red,
                                size: 15,
                              ),
                            ),
                          ),
                      ],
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

  // Helper methods extracted for cleaner code and better performance
  void _handleEdit(AdminProvider admin, NotificationClass data) {
    admin.notificationTitleController.text = data.notificationTitle;
    admin.notificationDescriptionController.text = data.notificationDescription;
    admin.setNotificationPageRegion(data.notificationRegionName.join(","));
    admin.setNotificationPageRoutes(data.notificationRouteName.join(","));

    callNext(
      Editnotificationscreen(
        notificationId: data.notificationId,
        notificationRegionName: admin.notificationRegion.split(","),
        notificationRoutesName: admin.notificationRoutes.split(","),
        notificationJobRole: data.notificationJobRole,
        notificationTitle: data.notificationTitle,
        notificationDescription: data.notificationDescription,
        notificationDatetime: data.notificationAddedTime,
      ),
      context,
    );
  }
}

// -------------------- Separate Widget for Notification Item --------------------
// This prevents unnecessary rebuilds and improves performance significantly
class _NotificationItemWidget extends StatelessWidget {
  final NotificationClass data;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _NotificationItemWidget({
    Key? key,
    required this.data,
    required this.onEdit,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 5,
            spreadRadius: 2,
          ),
        ],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Notification Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text_Widget(
                  text: data.notificationTitle,
                  fontSize: 14,
                  fontweight: wt700,
                ),
                Text_Widget(
                  text: data.notificationDescription,
                  fontSize: 14,
                  fontweight: wt500,
                ),
                Text_Widget(
                  text: data.notificationAddedTime,
                  fontSize: 12,
                  fontweight: wt400,
                ),
              ],
            ),
          ),
          // Edit / Delete Buttons
          Row(
            children: [
              _ActionButton(
                iconPath: "assets/editIcons.png",
                borderColor: const Color(0xFF2C3F9D),
                onTap: onEdit,
              ),
              const SizedBox(width: 10),
              _ActionButton(
                icon: Icons.delete_outline_outlined,
                borderColor: red04700,
                iconColor: Colors.red,
                onTap: onDelete,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// -------------------- Extracted Action Button Widget --------------------
class _ActionButton extends StatelessWidget {
  final String? iconPath;
  final IconData? icon;
  final Color borderColor;
  final Color iconColor;
  final VoidCallback onTap;

  const _ActionButton({
    Key? key,
    this.iconPath,
    this.icon,
    required this.borderColor,
    this.iconColor = Colors.black,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: borderColor),
        ),
        child: iconPath != null
            ? Image.asset(iconPath!, scale: 6)
            : Icon(icon, color: iconColor, size: 15),
      ),
    );
  }
}

// -------------------- Helper functions for Regions/Employees --------------------

Widget getContentForSelectedCategory(BuildContext context, String category) {
  switch (category) {
    case "All":
    case "Abu Dhabi":
    case "Dubai":
    case "Sharjah":
    case "Ajman":
    case "Al Ain":
      return RegionTabAllEmployeesForNotifcation();
    default:
      return const Center(child: Text("No notification Available"));
  }
}

Widget getContentForEmployee(BuildContext context) {
  final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
  switch (provider.selectedEmployee) {
    case 'All':
      return getContentForSelectedCategory(context, provider.selectedAllRegion);
    case 'Sales Executive':
      return getContentForSelectedCategory(
          context, provider.selectedSalesExecutive);
    case 'Salesman':
      return getContentForSelectedCategory(context, provider.selectedSalesman);
    case 'Driver':
      return getContentForSelectedCategory(context, provider.selectedDriver);
    case 'Store Operator':
      return getContentForSelectedCategory(
          context, provider.selectedStoreOperator);
    case 'Customer Care Agent':
      return getContentForSelectedCategory(context, provider.selectedCCAgent);
    case 'Cashier':
      return getContentForSelectedCategory(context, provider.selectedCashier);
    case 'Head Cashier':
      return getContentForSelectedCategory(
          context, provider.selectedHeadCashier);
    case 'Finance Manager':
      return getContentForSelectedCategory(
          context, provider.selectedFinanceManager);
    case 'Service Technician':
      return getContentForSelectedCategory(
          context, provider.selectedServiceTechnician);
    case 'Sales Manager':
      return getContentForSelectedCategory(
          context, provider.selectedSalesManager);
    case 'Customer Care Manager':
      return getContentForSelectedCategory(context, provider.selectedCCManager);
    case 'Store Manager':
      return getContentForSelectedCategory(
          context, provider.selectedStoreManager);
    case 'Branch Manager':
      return getContentForSelectedCategory(
          context, provider.selectedBranchManager);
    case 'General Manager':
      return getContentForSelectedCategory(
          context, provider.selectedBranchManager);
    default:
      return const SizedBox();
  }
}

void showDeleteConfirmationDialoggg(
  BuildContext context, {
  required String sub,
  required String cancelText,
  required String okText,
  required VoidCallback onOkPressed,
}) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        backgroundColor: whiteFFFF,
        title: Text(sub), // Custom Message
        actions: [
          Consumer<AdminProvider>(builder: (contextl, value, child) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Visibility(
                  visible: !value.deleteNotiBool,
                  child: SecondaryButton_Widget(
                    text: cancelText,
                    onPressed: () {
                      back(context);
                    },
                  ),
                ),
                sizedBoxWT10,
                // OK Button with Custom Action

                value.deleteNotiBool
                    ? Center(
                        child:
                            CircularProgressIndicator(color: Color(0xFF3F9DFF)),
                      )
                    : PrimaryButton_Widget(
                        text: okText,
                        onPressed: () {
                          onOkPressed();
                        },
                      ),
              ],
            );
          }),
        ],
      );
    },
  );
}
