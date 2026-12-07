import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Cashier(Web)/models/staff.dart';
import 'package:riviere/Modules/store manager (Web)/modal/couponModel.dart';
import '../../Common/web_coupon_camera_scanner_dialog.dart';
import '../../Sales Executive/views/stockTransferScreen/transfer_for_salesexecutives.dart';
import '../Controllers/casher_controller.dart';

class CashierCouponTransferPage extends StatefulWidget {
  final String cashierId;
  final String regionId;

  const CashierCouponTransferPage({
    super.key,
    required this.cashierId,
    required this.regionId,
  });

  @override
  State<CashierCouponTransferPage> createState() =>
      _CashierCouponTransferPageState();
}

class _CashierCouponTransferPageState extends State<CashierCouponTransferPage> {
  final TextEditingController _searchController = TextEditingController();
  bool isSerializedTransfer = false;

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<CashierProvider>(context, listen: false);
    provider.clearAllStaffCouponControllers(notify: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (provider.salesManList.isEmpty && provider.driverList.isEmpty) {
        provider.fetchAllStaff(widget.regionId);
      }
      if (provider.couponList.isEmpty) {
        provider.fetchCoupons(widget.cashierId);
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC), // Modern clean slate background
      appBar: AppBar(
        title: const Text(
          'Coupon Transfer',
          style: TextStyle(
            color: Color(0xFF0F172A),
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: const Color(0xFFE2E8F0), height: 1),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: Color(0xFF0F172A)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Consumer<CashierProvider>(
        builder: (context, provider, child) {
          final isRoute = provider.selectedTransferMainOption == 'ROUTE';
          final targetStaffList = isRoute
              ? provider.getStaffForSelectedRoute()
              : (provider.selectedTransferExecutive != null
                  ? [provider.selectedTransferExecutive!]
                  : <StaffModel>[]);

          return Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.only(
                  left: 24,
                  right: 24,
                  top: 24,
                  bottom: 110,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1400),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Top Section Card: Options & Search Bar
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.03),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // 0. Primary Transfer Mode Selector: Serialized vs Quantity
                              _buildTransferModeSelector(),

                              const SizedBox(height: 18),

                              if (isSerializedTransfer) ...[
                                // 1. Transfer Direction Selector: LOADING | UNLOADING
                                _buildTransferDirectionSelector(provider),

                                const SizedBox(height: 18),

                                // 2. Primary Tabs: ROUTE | EXECUTIVE
                                _buildTopOptionSelector(provider),

                                const SizedBox(height: 18),

                                // 3. Contextual Search Bar
                                _buildSearchSection(provider),
                              ] else ...[
                                // Quantity Transfer Staff Selector
                                _buildStaffTypeTabs(provider),

                                const SizedBox(height: 18),

                                _buildStaffDropdown(provider),
                              ],
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Main Content Section
                        if (provider.isFetchingStaff || provider.isFetchingCoupons)
                          const Center(
                            child: Padding(
                              padding: EdgeInsets.all(48),
                              child: CircularProgressIndicator(color: blue3F9D),
                            ),
                          )
                        else if (isSerializedTransfer)
                          _buildStaffCardsSection(provider, targetStaffList)
                        else
                          _buildQuantityCouponSections(provider),
                      ],
                    ),
                  ),
                ),
              ),

              // 4. Floating / Sticky Bottom Submit Bar
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: _buildBottomSubmitBar(provider, targetStaffList),
              ),

              // Loading overlay during submission
              if (provider.isSubmittingCouponTransfer)
                Container(
                  color: Colors.black45,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.15),
                            blurRadius: 20,
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircularProgressIndicator(
                            color: provider.couponTransferType == 'UNLOADING'
                                ? Colors.deepOrange
                                : blue3F9D,
                            strokeWidth: 3,
                          ),
                          const SizedBox(height: 18),
                          Text(
                            provider.couponTransferType == 'UNLOADING'
                                ? 'Processing Coupon Unloading...'
                                : 'Processing Coupon Transfer...',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Updating inventory and creating ledgers',
                            style: TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  // --- 0. Transfer Direction Selector (LOADING vs UNLOADING) ---
  Widget _buildTransferDirectionSelector(CashierProvider provider) {
    final isUnloading = provider.couponTransferType == 'UNLOADING';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.swap_vert_circle_outlined,
              size: 16,
              color: Color(0xFF64748B),
            ),
            const SizedBox(width: 6),
            const Text(
              'TRANSFER MODE:',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: Color(0xFF64748B),
                letterSpacing: 0.8,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: isUnloading
                    ? Colors.deepOrange.withValues(alpha: 0.1)
                    : blue3F9D.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: isUnloading
                      ? Colors.deepOrange.withValues(alpha: 0.3)
                      : blue3F9D.withValues(alpha: 0.3),
                ),
              ),
              child: Text(
                isUnloading ? 'RECEIVING STOCK' : 'ISSUING STOCK',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  color: isUnloading ? Colors.deepOrange : blue3F9D,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          height: 48,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              // LOADING Tab
              Expanded(
                child: InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () {
                    provider.setCouponTransferType('LOADING');
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    decoration: BoxDecoration(
                      color: !isUnloading ? blue3F9D : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: !isUnloading
                          ? [
                              BoxShadow(
                                color: blue3F9D.withValues(alpha: 0.3),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ]
                          : null,
                    ),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.arrow_upward_rounded,
                          size: 18,
                          color: !isUnloading ? Colors.white : const Color(0xFF64748B),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'LOADING (ISSUE TO STAFF)',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: !isUnloading ? FontWeight.w700 : FontWeight.w600,
                            letterSpacing: 0.5,
                            color: !isUnloading ? Colors.white : const Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // UNLOADING Tab
              Expanded(
                child: InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () {
                    provider.setCouponTransferType('UNLOADING');
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    decoration: BoxDecoration(
                      color: isUnloading ? Colors.deepOrange : Colors.transparent,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: isUnloading
                          ? [
                              BoxShadow(
                                color: Colors.deepOrange.withValues(alpha: 0.3),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ]
                          : null,
                    ),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.arrow_downward_rounded,
                          size: 18,
                          color: isUnloading ? Colors.white : const Color(0xFF64748B),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'UNLOADING (RETURN FROM STAFF)',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: isUnloading ? FontWeight.w700 : FontWeight.w600,
                            letterSpacing: 0.5,
                            color: isUnloading ? Colors.white : const Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
  Widget _buildTopOptionSelector(CashierProvider provider) {
    final isRoute = provider.selectedTransferMainOption == 'ROUTE';

    return Container(
      height: 48,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9), // Subtle grey container
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // ROUTE Tab
          Expanded(
            child: InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: () {
                _searchController.clear();
                provider.selectTransferMainOption('ROUTE');
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                decoration: BoxDecoration(
                  color: isRoute ? blue3F9D : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: isRoute
                      ? [
                          BoxShadow(
                            color: blue3F9D.withValues(alpha: 0.3),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.alt_route_rounded,
                      size: 18,
                      color: isRoute ? Colors.white : const Color(0xFF64748B),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'ROUTE TRANSFER',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: isRoute ? FontWeight.w700 : FontWeight.w600,
                        letterSpacing: 0.5,
                        color: isRoute ? Colors.white : const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // EXECUTIVE Tab
          Expanded(
            child: InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: () {
                _searchController.clear();
                provider.selectTransferMainOption('EXECUTIVE');
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                decoration: BoxDecoration(
                  color: !isRoute ? blue3F9D : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: !isRoute
                      ? [
                          BoxShadow(
                            color: blue3F9D.withValues(alpha: 0.3),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.person_rounded,
                      size: 18,
                      color: !isRoute ? Colors.white : const Color(0xFF64748B),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'EXECUTIVE TRANSFER',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: !isRoute ? FontWeight.w700 : FontWeight.w600,
                        letterSpacing: 0.5,
                        color: !isRoute ? Colors.white : const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- 2. Contextual Search Field ---
  Widget _buildSearchSection(CashierProvider provider) {
    final isRoute = provider.selectedTransferMainOption == 'ROUTE';

    if (isRoute) {
      return _buildRouteSearchField(provider);
    } else {
      return _buildExecutiveSearchField(provider);
    }
  }

  Widget _buildRouteSearchField(CashierProvider provider) {
    final isSelected = provider.selectedTransferRoute != null &&
        provider.selectedTransferRoute!.isNotEmpty;

    return isSelected
        ? Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF0F7FF), // Soft blue tint
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFBFDBFE)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: blue3F9D,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.alt_route_rounded, size: 16, color: Colors.white),
                      const SizedBox(width: 6),
                      Text(
                        'Route ${provider.selectedTransferRoute}',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Text(
                  '${provider.getStaffForSelectedRoute().length} staff members assigned',
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF334155),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                // OutlinedButton.icon(
                //   onPressed: () {
                //     _searchController.clear();
                //     provider.selectTransferRoute(null);
                //   },
                //   icon: const Icon(Icons.change_circle_outlined, size: 16, color: Color(0xFF64748B)),
                //   label: const Text('Change', style: TextStyle(fontSize: 12, color: Color(0xFF334155))),
                //   style: OutlinedButton.styleFrom(
                //     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                //     minimumSize: Size.zero,
                //     side: const BorderSide(color: Color(0xFFCBD5E1)),
                //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                //   ),
                // ),
              ],
            ),
          )
        : Autocomplete<String>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              final query = textEditingValue.text.trim().toLowerCase();
              if (query.isEmpty) {
                return provider.transferAvailableRoutes;
              }
              return provider.transferAvailableRoutes.where((route) {
                return route.toLowerCase().contains(query) ||
                    'route $route'.toLowerCase().contains(query);
              });
            },
            displayStringForOption: (String route) => 'Route $route',
            onSelected: (String route) {
              provider.selectTransferRoute(route);
            },
            fieldViewBuilder: (context, controller, focusNode, onEditingComplete) {
              return TextField(
                controller: controller,
                focusNode: focusNode,
                decoration: InputDecoration(
                  hintText: 'Search or Select Route (e.g. 101, 102...)',
                  hintStyle: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF94A3B8),
                    fontWeight: FontWeight.w500,
                  ),
                  prefixIcon: const Icon(Icons.search_rounded, color: blue3F9D),
                  suffixIcon: controller.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, size: 18, color: Color(0xFF94A3B8)),
                          onPressed: () => controller.clear(),
                        )
                      : null,
                  filled: true,
                  fillColor: const Color(0xFFF8FAFC),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: blue3F9D, width: 1.5),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                ),
              );
            },
            optionsViewBuilder: (context, onSelected, options) {
              return Align(
                alignment: Alignment.topLeft,
                child: Material(
                  elevation: 8,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    width: 450,
                    constraints: const BoxConstraints(maxHeight: 280),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      itemCount: options.length,
                      separatorBuilder: (_, __) => const Divider(height: 1, color: Color(0xFFF1F5F9)),
                      itemBuilder: (context, index) {
                        final route = options.elementAt(index);
                        return ListTile(
                          dense: true,
                          leading: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF0F7FF),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Icon(Icons.alt_route_rounded, color: blue3F9D, size: 18),
                          ),
                          title: Text(
                            'Route $route',
                            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                          ),
                          onTap: () => onSelected(route),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          );
  }

  Widget _buildExecutiveSearchField(CashierProvider provider) {
    final isSelected = provider.selectedTransferExecutive != null;

    return isSelected
        ? Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF0F7FF),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFBFDBFE)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: blue3F9D,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.person_rounded, size: 16, color: Colors.white),
                      const SizedBox(width: 6),
                      Text(
                        provider.selectedTransferExecutive!.staffName,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Text(
                  provider.selectedTransferExecutive!.staffPhoneNumber,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF334155),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                // OutlinedButton.icon(
                //   onPressed: () {
                //     _searchController.clear();
                //     provider.selectTransferExecutive(null);
                //   },
                //   icon: const Icon(Icons.change_circle_outlined, size: 16, color: Color(0xFF64748B)),
                //   label: const Text('Change', style: TextStyle(fontSize: 12, color: Color(0xFF334155))),
                //   style: OutlinedButton.styleFrom(
                //     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                //     minimumSize: Size.zero,
                //     side: const BorderSide(color: Color(0xFFCBD5E1)),
                //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                //   ),
                // ),
              ],
            ),
          )
        : Autocomplete<StaffModel>(
            optionsBuilder: (TextEditingValue textEditingValue) {
              final query = textEditingValue.text.trim().toLowerCase();
              if (query.isEmpty) {
                return provider.salesExecutiveList;
              }
              return provider.salesExecutiveList.where((staff) {
                return staff.staffName.toLowerCase().contains(query) ||
                    staff.staffPhoneNumber.contains(query);
              });
            },
            displayStringForOption: (StaffModel staff) => staff.staffName,
            onSelected: (StaffModel staff) {
              provider.selectTransferExecutive(staff);
            },
            fieldViewBuilder: (context, controller, focusNode, onEditingComplete) {
              return TextField(
                controller: controller,
                focusNode: focusNode,
                decoration: InputDecoration(
                  hintText: 'Search Executive by Name or Phone...',
                  hintStyle: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF94A3B8),
                    fontWeight: FontWeight.w500,
                  ),
                  prefixIcon: const Icon(Icons.person_search_rounded, color: blue3F9D),
                  suffixIcon: controller.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, size: 18, color: Color(0xFF94A3B8)),
                          onPressed: () => controller.clear(),
                        )
                      : null,
                  filled: true,
                  fillColor: const Color(0xFFF8FAFC),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: blue3F9D, width: 1.5),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                ),
              );
            },
            optionsViewBuilder: (context, onSelected, options) {
              return Align(
                alignment: Alignment.topLeft,
                child: Material(
                  elevation: 8,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    width: 480,
                    constraints: const BoxConstraints(maxHeight: 280),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      itemCount: options.length,
                      separatorBuilder: (_, __) => const Divider(height: 1, color: Color(0xFFF1F5F9)),
                      itemBuilder: (context, index) {
                        final staff = options.elementAt(index);
                        return ListTile(
                          dense: true,
                          leading: const CircleAvatar(
                            radius: 16,
                            backgroundColor: Color(0xFFF0F7FF),
                            child: Icon(Icons.person, size: 18, color: blue3F9D),
                          ),
                          title: Text(
                            staff.staffName,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                          ),
                          subtitle: Text(
                            '${staff.staffJobRole} • ${staff.staffPhoneNumber}',
                            style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                          ),
                          onTap: () => onSelected(staff),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          );
  }

  // --- 3. Staff Cards Result Grid / Row ---
  Widget _buildStaffCardsSection(
    CashierProvider provider,
    List<StaffModel> targetStaffList,
  ) {
    final isRoute = provider.selectedTransferMainOption == 'ROUTE';

    if (isRoute && provider.selectedTransferRoute == null) {
      return _buildEmptyHelperState(
        icon: Icons.alt_route_rounded,
        title: 'Select a Route to Begin',
        subtitle: 'Search and pick a route from the selector above to display assigned salesmen and drivers.',
      );
    }

    if (!isRoute && provider.selectedTransferExecutive == null) {
      return _buildEmptyHelperState(
        icon: Icons.person_search_rounded,
        title: 'Select an Executive to Begin',
        subtitle: 'Search an executive by name or phone to enter coupon transfer numbers.',
      );
    }

    if (targetStaffList.isEmpty) {
      return _buildEmptyHelperState(
        icon: Icons.info_outline_rounded,
        title: isRoute
            ? 'No Staff Assigned to Route ${provider.selectedTransferRoute}'
            : 'Executive Record Not Found',
        subtitle: 'Ensure active salesmen or drivers are assigned to this route in Staff Details.',
      );
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: targetStaffList.map((staff) {
          return Padding(
            padding: const EdgeInsets.only(right: 20),
            child: SizedBox(
              width: 420,
              child: _buildSingleStaffCard(provider, staff),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildEmptyHelperState({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Color(0xFFF1F5F9),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 40, color: const Color(0xFF64748B)),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(fontSize: 13, color: Color(0xFF64748B)),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // --- Theme-Aligned Staff Card ---
  Widget _buildSingleStaffCard(CashierProvider provider, StaffModel staff) {
    final isSalesman = staff.staffJobRole.toLowerCase().contains('sales');

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isSalesman ? const Color(0xFFF0F7FF) : const Color(0xFFF8FAFC),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
              border: const Border(bottom: BorderSide(color: Color(0xFFE2E8F0))),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: isSalesman ? blue3F9D : const Color(0xFF475569),
                  child: Icon(
                    isSalesman ? Icons.badge_outlined : Icons.local_shipping_outlined,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                            decoration: BoxDecoration(
                              color: isSalesman
                                  ? blue3F9D.withValues(alpha: 0.12)
                                  : const Color(0xFF475569).withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              staff.staffJobRole.toUpperCase(),
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.8,
                                color: isSalesman ? blue3F9D : const Color(0xFF334155),
                              ),
                            ),
                          ),
                          if (staff.staffRoute != null && staff.staffRoute!.isNotEmpty) ...[
                            const SizedBox(width: 6),
                            Text(
                              '• Route ${staff.staffRoute!.join(", ")}',
                              style: const TextStyle(fontSize: 11, color: Color(0xFF64748B)),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        staff.staffName,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF0F172A),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        staff.staffPhoneNumber,
                        style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Coupon Scanning Sections
          Padding(
            padding: const EdgeInsets.all(16),
            child: provider.couponList.isEmpty
                ? const Padding(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      'No coupons in cashier stock',
                      style: TextStyle(color: Color(0xFF94A3B8), fontSize: 13),
                    ),
                  )
                : Builder(
                    builder: (context) {
                      final scanItems = provider.getStaffCouponScanItems(staff.staffId);
                      final isUnloading = provider.couponTransferType == 'UNLOADING';

                      if (isUnloading &&
                          !provider.staffInHandCouponBooks.containsKey(staff.staffId) &&
                          !provider.isFetchingInHandBooks) {
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          provider.fetchStaffInHandBooks(staff.staffId);
                        });
                      }

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (isUnloading) ...[
                            _buildStaffInHandBooksSection(provider, staff),
                            const SizedBox(height: 14),
                          ],
                          // 1. Multi-Select Selector Header
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF1F5F9),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: const Color(0xFFE2E8F0)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Row(
                                      children: [
                                        Icon(
                                          Icons.confirmation_number_outlined,
                                          size: 16,
                                          color: blue3F9D,
                                        ),
                                        SizedBox(width: 6),
                                        Text(
                                          'Select Coupons:',
                                          style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w800,
                                            color: Color(0xFF334155),
                                            letterSpacing: 0.3,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            provider.selectAllCouponsForStaff(staff.staffId);
                                            setState(() {});
                                          },
                                          child: const Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                            child: Text(
                                              'Select All',
                                              style: TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w700,
                                                color: blue3F9D,
                                              ),
                                            ),
                                          ),
                                        ),
                                        const Text('•', style: TextStyle(color: Color(0xFF94A3B8), fontSize: 10)),
                                        InkWell(
                                          onTap: () {
                                            provider.clearCouponsForStaff(staff.staffId);
                                            setState(() {});
                                          },
                                          child: const Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                            child: Text(
                                              'Clear',
                                              style: TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w600,
                                                color: Color(0xFF64748B),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),

                                // Multi-select quick toggle chips
                                Wrap(
                                  spacing: 6,
                                  runSpacing: 6,
                                  children: provider.couponList.map((coupon) {
                                    final isSelected = provider.isStaffCouponSelected(staff.staffId, coupon.couponId);
                                    final sName = coupon.serialNumber.trim().isNotEmpty
                                        ? coupon.serialNumber.trim().toUpperCase()
                                        : coupon.name.split(' ').first.toUpperCase();
                                    return InkWell(
                                      borderRadius: BorderRadius.circular(8),
                                      onTap: () {
                                        provider.toggleStaffCoupon(staff.staffId, coupon);
                                        setState(() {});
                                      },
                                      child: AnimatedContainer(
                                        duration: const Duration(milliseconds: 150),
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                        decoration: BoxDecoration(
                                          color: isSelected ? blue3F9D : Colors.white,
                                          borderRadius: BorderRadius.circular(8),
                                          border: Border.all(
                                            color: isSelected ? blue3F9D : const Color(0xFFCBD5E1),
                                            width: isSelected ? 1.5 : 1,
                                          ),
                                          boxShadow: isSelected
                                              ? [
                                                  BoxShadow(
                                                    color: blue3F9D.withValues(alpha: 0.25),
                                                    blurRadius: 4,
                                                    offset: const Offset(0, 2),
                                                  )
                                                ]
                                              : null,
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              isSelected ? Icons.check_circle_rounded : Icons.add_circle_outline,
                                              size: 14,
                                              color: isSelected ? Colors.white : const Color(0xFF64748B),
                                            ),
                                            const SizedBox(width: 5),
                                            Text(
                                              coupon.name,
                                              style: TextStyle(
                                                fontSize: 11,
                                                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                                                color: isSelected ? Colors.white : const Color(0xFF1E293B),
                                              ),
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              '($sName)',
                                              style: TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
                                                color: isSelected ? Colors.white70 : const Color(0xFF64748B),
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
                          ),

                          const SizedBox(height: 14),

                          // 2. Scan sections for each selected coupon
                          if (scanItems.isEmpty)
                            Container(
                              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8FAFC),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: const Color(0xFFE2E8F0)),
                              ),
                              child: Column(
                                children: [
                                  Icon(Icons.touch_app_outlined, size: 28, color: Colors.grey.shade400),
                                  const SizedBox(height: 8),
                                  const Text(
                                    'No coupons selected',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF475569),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    'Tap one or more coupon buttons above to start scanning books.',
                                    style: TextStyle(fontSize: 11, color: Color(0xFF94A3B8)),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            )
                          else
                            ...scanItems.asMap().entries.map((entry) {
                              final itemIndex = entry.key;
                              final scanItem = entry.value;
                              return _buildStaffCouponScanSection(
                                provider: provider,
                                staff: staff,
                                scanItem: scanItem,
                                itemIndex: itemIndex,
                              );
                            }),
                        ],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  // --- Dynamic Coupon Barcode Scanning Section for a Selected Coupon ---
  Widget _buildStaffCouponScanSection({
    required CashierProvider provider,
    required StaffModel staff,
    required StaffCouponScanItem scanItem,
    required int itemIndex,
  }) {
    final validCodes = scanItem.getValidBookCodes();
    final coupon = scanItem.selectedCoupon;
    final seriesName = coupon != null
        ? (coupon.serialNumber.trim().isNotEmpty
            ? coupon.serialNumber.trim().toUpperCase()
            : coupon.name.split(' ').first.toUpperCase())
        : '';
    final couponName = coupon?.name ?? 'Coupon';

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: validCodes.isNotEmpty ? const Color(0xFF93C5FD) : const Color(0xFFE2E8F0),
          width: validCodes.isNotEmpty ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 1. Coupon Header with Name, Series, Count & Remove Button
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      couponName,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF0F172A),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 6,
                      runSpacing: 2,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1.5),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE2E8F0),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'Series: $seriesName',
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF334155),
                            ),
                          ),
                        ),
                        if (coupon != null && coupon.leafCount > 0)
                          Text(
                            '• ${coupon.leafCount} Leafs/Book',
                            style: const TextStyle(fontSize: 11, color: Color(0xFF64748B)),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: validCodes.isNotEmpty ? const Color(0xFFDCFCE7) : const Color(0xFFF1F5F9),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: validCodes.isNotEmpty ? const Color(0xFF86EFAC) : const Color(0xFFE2E8F0),
                  ),
                ),
                child: Text(
                  '${validCodes.length} Scanned',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: validCodes.isNotEmpty ? const Color(0xFF15803D) : const Color(0xFF64748B),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              InkWell(
                onTap: () async {
                  final initial = scanItem.controllers
                      .map((c) => c.text.trim())
                      .where((s) => s.isNotEmpty)
                      .toList();
                  final scannedList =
                      await WebCouponCameraScannerDialog.scanContinuous(
                    context,
                    title: 'Continuous Camera Scan (${coupon?.name ?? seriesName})',
                    subtitle: 'Point camera at coupon books one by one',
                    leafCount: coupon?.leafCount ?? 11,
                    keepSeries: true,
                    initialCodes: initial,
                  );
                  if (scannedList != null && context.mounted) {
                    setState(() {
                      while (scanItem.controllers.length < scannedList.length) {
                        scanItem.addField();
                      }
                      for (int i = 0; i < scannedList.length; i++) {
                        scanItem.controllers[i].text = scannedList[i];
                      }
                      if (scanItem.controllers.every((c) => c.text.trim().isNotEmpty)) {
                        scanItem.addField();
                      }
                    });
                  }
                },
                borderRadius: BorderRadius.circular(6),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: blue3F9D.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: blue3F9D.withValues(alpha: 0.3)),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.camera_alt_outlined, size: 14, color: blue3F9D),
                      SizedBox(width: 4),
                      Text(
                        'Camera Scan',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: blue3F9D,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 6),
              IconButton(
                tooltip: 'Remove Coupon',
                icon: const Icon(Icons.close_rounded, color: Color(0xFF94A3B8), size: 18),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onPressed: () {
                  if (coupon != null) {
                    provider.toggleStaffCoupon(staff.staffId, coupon);
                  } else {
                    provider.removeStaffCouponScanItem(staff.staffId, itemIndex);
                  }
                  setState(() {});
                },
              ),
            ],
          ),

          const SizedBox(height: 12),

          // 2. Dynamic Scan TextFields
          ...scanItem.controllers.asMap().entries.map((entry) {
            final fieldIndex = entry.key;
            final controller = entry.value;
            final focusNode = scanItem.focusNodes[fieldIndex];

            void handleNextFieldGeneration() {
              final text = controller.text.trim();
              if (text.isEmpty) return;

              if (fieldIndex == scanItem.controllers.length - 1) {
                setState(() {
                  scanItem.addField();
                });
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (fieldIndex + 1 < scanItem.focusNodes.length) {
                    scanItem.focusNodes[fieldIndex + 1].requestFocus();
                  }
                });
              } else {
                scanItem.focusNodes[fieldIndex + 1].requestFocus();
              }
            }

            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Focus(
                onKeyEvent: (node, event) {
                  if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.tab) {
                    if (controller.text.trim().isNotEmpty) {
                      handleNextFieldGeneration();
                      return KeyEventResult.handled;
                    }
                  }
                  return KeyEventResult.ignored;
                },
                child: Row(
                  children: [
                    Container(
                      width: 28,
                      alignment: Alignment.center,
                      child: Text(
                        '#${fieldIndex + 1}',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF94A3B8),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Container(
                        height: 38,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: controller.text.trim().isNotEmpty
                                ? blue3F9D
                                : const Color(0xFFCBD5E1),
                            width: controller.text.trim().isNotEmpty ? 1.5 : 1,
                          ),
                        ),
                        child: Center(
                          child: TextFormField(
                            controller: controller,
                            focusNode: focusNode,
                            textCapitalization: TextCapitalization.characters,
                            textInputAction: TextInputAction.next,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF0F172A),
                            ),
                            decoration: InputDecoration(
                              isDense: true,
                              hintText: seriesName.isNotEmpty
                                  ? 'Scan or enter book (e.g. $seriesName...)'
                                  : 'Scan coupon book...',
                              hintStyle: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFF94A3B8),
                                fontWeight: FontWeight.normal,
                              ),
                              prefixIcon: const Icon(Icons.qr_code_scanner, size: 16, color: blue3F9D),
                              suffixIcon: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.camera_alt_outlined, size: 16, color: blue3F9D),
                                    tooltip: 'Scan this book with camera',
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                    onPressed: () async {
                                      final scanned = await WebCouponCameraScannerDialog.scanSingle(
                                        context,
                                        title: 'Scan Coupon Book #${fieldIndex + 1}',
                                        subtitle: coupon != null ? coupon.name : 'Align barcode in frame',
                                        leafCount: coupon?.leafCount ?? 11,
                                        keepSeries: true,
                                      );
                                      if (scanned != null && scanned.isNotEmpty && context.mounted) {
                                        controller.text = scanned;
                                        setState(() {});
                                        handleNextFieldGeneration();
                                      }
                                    },
                                  ),
                                  if (controller.text.isNotEmpty) ...[
                                    const SizedBox(width: 4),
                                    IconButton(
                                      icon: const Icon(Icons.clear, size: 16, color: Color(0xFF94A3B8)),
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(),
                                      onPressed: () {
                                        setState(() {
                                          if (scanItem.controllers.length > 1) {
                                            scanItem.removeField(fieldIndex);
                                          } else {
                                            controller.clear();
                                          }
                                        });
                                      },
                                    ),
                                  ],
                                  const SizedBox(width: 6),
                                ],
                              ),
                              border: InputBorder.none,
                              contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                            ),
                            onChanged: (_) => setState(() {}),
                            onFieldSubmitted: (_) => handleNextFieldGeneration(),
                          ),
                        ),
                      ),
                    ),
                    if (scanItem.controllers.length > 1) ...[
                      const SizedBox(width: 4),
                      IconButton(
                        icon: const Icon(Icons.remove_circle_outline, size: 18, color: Color(0xFF94A3B8)),
                        tooltip: 'Remove Field',
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        onPressed: () {
                          setState(() {
                            scanItem.removeField(fieldIndex);
                          });
                        },
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),

          // 3. Quick Action Button: Add another field manually
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () {
                setState(() {
                  scanItem.addField();
                });
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  scanItem.focusNodes.last.requestFocus();
                });
              },
              icon: const Icon(Icons.add, size: 15, color: blue3F9D),
              label: const Text(
                'Add Next Book Field',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: blue3F9D),
              ),
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- 3B. Staff In-Hand Books Section (for Unloading) ---
  Widget _buildStaffInHandBooksSection(CashierProvider provider, StaffModel staff) {
    final inHandBooks = provider.staffInHandCouponBooks[staff.staffId] ?? [];
    final pendingCount = inHandBooks.where((b) => b['pendingTransferId'] != null).length;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7ED), // Warm soft orange background
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFDBA74)), // Soft orange border
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(Icons.inventory_2_outlined, size: 15, color: Colors.deepOrange),
                  const SizedBox(width: 6),
                  Text(
                    pendingCount > 0
                        ? 'In-Hand Books (${inHandBooks.length}) • $pendingCount Pending'
                        : 'In-Hand Books (${inHandBooks.length})',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF9A3412),
                    ),
                  ),
                ],
              ),
              if (inHandBooks.any((b) => b['pendingTransferId'] == null))
                InkWell(
                  onTap: () => _stageAllInHandBooksForReturn(provider, staff, inHandBooks),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.deepOrange.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: Colors.deepOrange.withValues(alpha: 0.3)),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.playlist_add_check_rounded, size: 13, color: Colors.deepOrange),
                        SizedBox(width: 4),
                        Text(
                          'Return All',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Colors.deepOrange,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          if (provider.isFetchingInHandBooks && inHandBooks.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(8.0),
                child: SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.deepOrange),
                ),
              ),
            )
          else if (inHandBooks.isEmpty)
            const Text(
              'No active books held by this staff member in inventory.',
              style: TextStyle(fontSize: 11, color: Color(0xFF94A3B8)),
            )
          else
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: inHandBooks.map((b) {
                final bId = b['bookId'].toString();
                final isPending = b['pendingTransferId'] != null;
                return Tooltip(
                  message: isPending
                      ? '$bId is pending approval by staff'
                      : 'Tap to add $bId to return list',
                  child: InkWell(
                    borderRadius: BorderRadius.circular(6),
                    onTap: isPending
                        ? () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Book $bId is currently pending approval by ${staff.staffName}.'),
                                backgroundColor: Colors.orange.shade800,
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          }
                        : () => _addSingleBookToStaffScanItem(provider, staff, b),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: isPending ? const Color(0xFFF1F5F9) : Colors.white,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: isPending ? const Color(0xFFCBD5E1) : const Color(0xFFFDBA74),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: (isPending ? Colors.grey : Colors.orange).withValues(alpha: 0.08),
                            blurRadius: 2,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isPending ? Icons.hourglass_top_rounded : Icons.add_circle_outline,
                            size: 12,
                            color: isPending ? const Color(0xFF64748B) : Colors.deepOrange,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            bId,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: isPending ? const Color(0xFF64748B) : const Color(0xFFC2410C),
                            ),
                          ),
                          if (isPending) ...[
                            const SizedBox(width: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE2E8F0),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                'Pending',
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF475569),
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
        ],
      ),
    );
  }

  void _addSingleBookToStaffScanItem(
    CashierProvider provider,
    StaffModel staff,
    Map<String, dynamic> bookData,
  ) {
    final bookId = (bookData['bookId'] ?? '').toString().trim().toUpperCase();
    if (bookId.isEmpty) return;

    if (bookData['pendingTransferId'] != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Book $bookId is already pending approval by ${staff.staffName}!'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    final couponId = (bookData['couponId'] ?? '').toString();
    final seriesName = (bookData['seriesName'] ?? '').toString().trim().toUpperCase();

    // Match coupon from provider.couponList by exact couponId first
    CouponModel? matchingCoupon;
    if (couponId.isNotEmpty) {
      for (var c in provider.couponList) {
        if (c.couponId == couponId) {
          matchingCoupon = c;
          break;
        }
      }
    }
    if (matchingCoupon == null && seriesName.isNotEmpty) {
      for (var c in provider.couponList) {
        final s = c.serialNumber.trim().toUpperCase();
        if (s == seriesName) {
          matchingCoupon = c;
          break;
        }
      }
    }

    if (matchingCoupon == null && provider.couponList.isNotEmpty) {
      matchingCoupon = provider.couponList.first;
    }

    if (matchingCoupon == null) return;

    if (!provider.isStaffCouponSelected(staff.staffId, matchingCoupon.couponId)) {
      provider.toggleStaffCoupon(staff.staffId, matchingCoupon);
    }

    final scanItems = provider.getStaffCouponScanItems(staff.staffId);
    StaffCouponScanItem? targetItem;
    for (var item in scanItems) {
      if (item.selectedCoupon?.couponId == matchingCoupon.couponId) {
        targetItem = item;
        break;
      }
    }

    if (targetItem == null) return;

    if (targetItem.controllers.any((c) => c.text.trim().toUpperCase() == bookId)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Book $bookId is already in return list!'),
          backgroundColor: Colors.orange,
          duration: const Duration(seconds: 1),
        ),
      );
      return;
    }

    TextEditingController? emptyCtrl;
    for (var c in targetItem.controllers) {
      if (c.text.trim().isEmpty) {
        emptyCtrl = c;
        break;
      }
    }

    if (emptyCtrl != null) {
      emptyCtrl.text = bookId;
    } else {
      targetItem.addField();
      targetItem.controllers.last.text = bookId;
    }

    if (targetItem.controllers.every((c) => c.text.trim().isNotEmpty)) {
      targetItem.addField();
    }

    setState(() {});
  }

  void _stageAllInHandBooksForReturn(
    CashierProvider provider,
    StaffModel staff,
    List<Map<String, dynamic>> inHandBooks,
  ) {
    for (var b in inHandBooks) {
      if (b['pendingTransferId'] == null) {
        _addSingleBookToStaffScanItem(provider, staff, b);
      }
    }
  }

  // --- 4. Bottom Sticky Submit Bar ---
  Widget _buildBottomSubmitBar(
    CashierProvider provider,
    List<StaffModel> targetStaffList,
  ) {
    if (isSerializedTransfer) {
      final isUnloading = provider.couponTransferType == 'UNLOADING';
      int grandTotalBooks = 0;
      for (var s in targetStaffList) {
        for (var item in provider.getStaffCouponScanItems(s.staffId)) {
          grandTotalBooks += item.getValidBookCodes().length;
        }
      }

      final buttonColor = isUnloading ? Colors.deepOrange : blue3F9D;

      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          border: const Border(top: BorderSide(color: Color(0xFFE2E8F0))),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1400),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: provider.isSubmittingCouponTransfer
                    ? null
                    : () => provider.submitMultiStaffCouponTransfer(
                          context,
                          widget.cashierId,
                          targetStaffList,
                        ),
                icon: provider.isSubmittingCouponTransfer
                    ? const SizedBox.shrink()
                    : Icon(
                        isUnloading ? Icons.download_rounded : Icons.send_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                label: provider.isSubmittingCouponTransfer
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2.5,
                        ),
                      )
                    : Text(
                        grandTotalBooks > 0
                            ? (isUnloading
                                ? 'SUBMIT UNLOADING ($grandTotalBooks BOOKS)'
                                : 'SUBMIT TRANSFER ($grandTotalBooks BOOKS)')
                            : (isUnloading ? 'SUBMIT UNLOADING' : 'SUBMIT TRANSFER'),
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                          color: Colors.white,
                        ),
                      ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 2,
                ),
              ),
            ),
          ),
        ),
      );
    } else {
      // Quantity Mode Submit Bar
      final isUnloading = provider.couponTransferType == 'UNLOADING';
      int totalQty = 0;
      for (var c in provider.loadingCouponControllers.values) {
        totalQty += int.tryParse(c.text.trim()) ?? 0;
      }
      for (var c in provider.unloadingCouponControllers.values) {
        totalQty += int.tryParse(c.text.trim()) ?? 0;
      }

      final buttonColor = isUnloading ? Colors.deepOrange : blue3F9D;
      final isProcessing = provider.isValidatingCouponStock || provider.isSubmittingCouponTransfer;

      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          border: const Border(top: BorderSide(color: Color(0xFFE2E8F0))),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1400),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: isProcessing ? null : () => _handleSubmit(provider),
                icon: isProcessing
                    ? const SizedBox.shrink()
                    : Icon(
                        isUnloading ? Icons.download_rounded : Icons.send_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                label: isProcessing
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2.5,
                        ),
                      )
                    : Text(
                        totalQty > 0
                            ? (isUnloading
                                ? 'SUBMIT UNLOADING ($totalQty QTY)'
                                : 'SUBMIT TRANSFER ($totalQty QTY)')
                            : (isUnloading ? 'SUBMIT UNLOADING' : 'SUBMIT TRANSFER'),
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                          color: Colors.white,
                        ),
                      ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 2,
                ),
              ),
            ),
          ),
        ),
      );
    }
  }

  // --- 5. Transfer Mode Selector (Serialized vs Bulk Quantity) ---
  Widget _buildTransferModeSelector() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5F9),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          /*
          // Serialized option: Unlocked & fully interactive
          Expanded(
            child: InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () {
                if (!isSerializedTransfer) {
                  setState(() {
                    isSerializedTransfer = true;
                  });
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isSerializedTransfer ? blue3F9D : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: isSerializedTransfer
                      ? [
                          BoxShadow(
                            color: blue3F9D.withValues(alpha: 0.25),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.qr_code_scanner,
                      size: 18,
                      color: isSerializedTransfer ? Colors.white : const Color(0xFF64748B),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Book Scan / Serialized',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: isSerializedTransfer ? Colors.white : const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          */
          // Bulk Quantity option: Active by default
          Expanded(
            child: InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () {
                if (isSerializedTransfer) {
                  setState(() {
                    isSerializedTransfer = false;
                  });
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: !isSerializedTransfer ? blue3F9D : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: !isSerializedTransfer
                      ? [
                          BoxShadow(
                            color: blue3F9D.withValues(alpha: 0.25),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.format_list_numbered_rounded,
                      size: 18,
                      color: !isSerializedTransfer ? Colors.white : const Color(0xFF64748B),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Quantity Transfer (Bulk)',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: !isSerializedTransfer ? Colors.white : const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- 6. Staff Role Type Tabs for Bulk Quantity Transfer ---
  Widget _buildStaffTypeTabs(CashierProvider provider) {
    return Row(
      children: [
        Expanded(
          child: _buildStaffTypeTab('Sales Man', provider),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildStaffTypeTab('Driver', provider),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildStaffTypeTab('Sales Executive', provider),
        ),
      ],
    );
  }

  Widget _buildStaffTypeTab(String type, CashierProvider provider) {
    final bool isSelected = provider.selectedStaffType == type;
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () {
        provider.selectStaffType(type);
        provider.clearSelectedStaff();
        setState(() {});
      },
      child: Container(
        height: 38,
        decoration: BoxDecoration(
          color: isSelected ? blue3F9D : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? blue3F9D : const Color(0xFFCBD5E1),
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: blue3F9D.withValues(alpha: 0.2),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Center(
          child: Text(
            type,
            style: TextStyle(
              color: isSelected ? Colors.white : const Color(0xFF334155),
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  // --- 7. Staff Search Dropdown with In-Hand Coupons for Bulk Quantity Transfer ---
  Widget _buildStaffDropdown(CashierProvider provider) {
    if (provider.isFetchingStaff) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(12),
          child: CircularProgressIndicator(color: blue3F9D, strokeWidth: 2),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Select ${provider.selectedStaffType}',
          style: const TextStyle(fontSize: 13, color: Color(0xFF64748B), fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),

        provider.selectedStaff != null
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F7FF),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFBFDBFE)),
                    ),
                    child: Row(
                      children: [
                        const CircleAvatar(
                          backgroundColor: blue3F9D,
                          radius: 18,
                          child: Icon(Icons.person, color: Colors.white, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                provider.selectedStaff!.staffName,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF0F172A)),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${provider.selectedStaff!.staffJobRole} • ${provider.selectedStaff!.staffPhoneNumber}',
                                style: const TextStyle(color: Color(0xFF64748B), fontSize: 12),
                              ),
                              if (provider.selectedStaff!.staffRoute != null && provider.selectedStaff!.staffRoute!.isNotEmpty)
                                Text(
                                  'Route: ${provider.selectedStaff!.staffRoute!.join(", ")}',
                                  style: const TextStyle(color: Color(0xFF64748B), fontSize: 12),
                                ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close_rounded, color: Colors.redAccent),
                          tooltip: 'Unselect staff',
                          onPressed: () {
                            provider.clearSelectedStaff();
                            provider.selectedStaffCoupons.clear();
                            setState(() {});
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // In-Hand Coupons Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(Icons.inventory_2_outlined, size: 16, color: blue3F9D),
                            SizedBox(width: 6),
                            Text(
                              'Current In-Hand Coupons',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: blue3F9D,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),

                        provider.isFetchingStaffCoupons
                            ? const Padding(
                                padding: EdgeInsets.all(8),
                                child: Center(child: CircularProgressIndicator(strokeWidth: 2, color: blue3F9D)),
                              )
                            : provider.selectedStaffCoupons.isEmpty
                                ? const Text('No coupons currently held', style: TextStyle(color: Color(0xFF94A3B8), fontSize: 12))
                                : Wrap(
                                    spacing: 8,
                                    runSpacing: 6,
                                    children: provider.selectedStaffCoupons.map((coupon) {
                                      return Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(8),
                                          border: Border.all(color: const Color(0xFFCBD5E1)),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              '${coupon['name']}: ',
                                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF334155)),
                                            ),
                                            Text(
                                              '${coupon['stock']}',
                                              style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xFF15803D),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                  ),
                      ],
                    ),
                  ),
                ],
              )
            : Autocomplete<StaffModel>(
                key: ValueKey(provider.selectedStaffType),
                optionsBuilder: (TextEditingValue textEditingValue) {
                  List<StaffModel> currentList = [];

                  if (provider.selectedStaffType == 'Sales Man') {
                    currentList = provider.salesManList;
                  } else if (provider.selectedStaffType == 'Driver') {
                    currentList = provider.driverList;
                  } else {
                    currentList = provider.salesExecutiveList;
                  }

                  if (textEditingValue.text.isEmpty) {
                    return currentList;
                  }
                  return currentList.where((staff) {
                    return staff.staffName
                            .toLowerCase()
                            .contains(textEditingValue.text.toLowerCase()) ||
                        staff.staffPhoneNumber
                            .toLowerCase()
                            .contains(textEditingValue.text.toLowerCase());
                  });
                },
                displayStringForOption: (StaffModel staff) => '${staff.staffName} (${staff.staffPhoneNumber})',
                onSelected: (StaffModel staff) {
                  provider.selectedStaff = staff;
                  provider.fetchSelectedStaffCoupons(staff.staffId);
                  setState(() {});
                },
                fieldViewBuilder: (context, controller, focusNode, onEditingComplete) {
                  return TextField(
                    controller: controller,
                    focusNode: focusNode,
                    decoration: InputDecoration(
                      hintText: 'Search ${provider.selectedStaffType} by name or phone...',
                      hintStyle: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13),
                      filled: true,
                      fillColor: const Color(0xFFF8FAFC),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: const BorderSide(color: blue3F9D, width: 1.5),
                      ),
                      prefixIcon: const Icon(Icons.search, color: Color(0xFF64748B), size: 20),
                    ),
                  );
                },
                optionsViewBuilder: (context, onSelected, options) {
                  return Align(
                    alignment: Alignment.topLeft,
                    child: Material(
                      elevation: 6,
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: 500,
                        constraints: const BoxConstraints(maxHeight: 260),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: ListView.builder(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          itemCount: options.length,
                          itemBuilder: (context, index) {
                            final staff = options.elementAt(index);
                            return ListTile(
                              dense: true,
                              title: Text(staff.staffName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                              subtitle: Text('${staff.staffJobRole} • ${staff.staffPhoneNumber}', style: const TextStyle(fontSize: 11, color: Color(0xFF64748B))),
                              onTap: () => onSelected(staff),
                            );
                          },
                        ),
                      ),
                    ),
                  );
                },
              ),
      ],
    );
  }

  // --- 8. Bulk Quantity Input List (Loading & Unloading) ---
  Widget _buildQuantityCouponSections(CashierProvider provider) {
    if (provider.couponList.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: const Center(
          child: Text(
            'No coupons available in stock',
            style: TextStyle(color: Color(0xFF64748B), fontSize: 14),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 1. Loading Section
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFDCFCE7),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.arrow_upward_rounded, color: Color(0xFF16A34A), size: 18),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'Loading (Transfer to Staff)',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: provider.couponList.length,
                itemBuilder: (context, index) {
                  final coupon = provider.couponList[index];
                  final ctrl = provider.loadingCouponControllers.putIfAbsent(
                    coupon.couponId,
                    () => TextEditingController(),
                  );

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: ProductsWidget(
                      controller: ctrl,
                      iconData: Icons.arrow_upward_outlined,
                      productColor: greenFFBA,
                      backgroundColor: Colors.white,
                      quantityBoxColor: whiteF7F7,
                      bottleText: coupon.name,
                      packageImagePath: 'assets/icons/package-received.png',
                      productId: coupon.couponId,
                      onSubmitted: (_) =>
                          provider.handleCouponEnterKey(fieldIndex: index),
                      onChanged: (value) {
                        if (provider.unloadingCouponControllers.values
                            .any((c) => c.text.trim().isNotEmpty)) {
                          ctrl.clear();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Clear Unloading section first!'),
                              backgroundColor: Colors.orange,
                            ),
                          );
                          return;
                        }
                        provider.couponTransferType = 'LOADING';
                        if (value.isNotEmpty && value.trim().isNotEmpty) {
                          provider.checkCouponStockRealTime(
                            coupon.couponId,
                            coupon.name,
                            value,
                            context,
                            widget.cashierId,
                          );
                        }
                        setState(() {});
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // 2. Unloading Section
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFEDD5),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(Icons.arrow_downward_rounded, color: Colors.deepOrange, size: 18),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'Unloading (Return from Staff)',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: provider.couponList.length,
                itemBuilder: (context, index) {
                  final coupon = provider.couponList[index];
                  final ctrl = provider.unloadingCouponControllers.putIfAbsent(
                    coupon.couponId,
                    () => TextEditingController(),
                  );

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: ProductsWidget(
                      controller: ctrl,
                      iconData: Icons.arrow_downward_outlined,
                      productColor: redD0CA,
                      backgroundColor: Colors.white,
                      quantityBoxColor: whiteF7F7,
                      bottleText: coupon.name,
                      packageImagePath: 'assets/icons/package-received.png',
                      productId: coupon.couponId,
                      onSubmitted: (_) =>
                          provider.handleCouponEnterKey(fieldIndex: index),
                      onChanged: (value) {
                        if (provider.loadingCouponControllers.values
                            .any((c) => c.text.trim().isNotEmpty)) {
                          ctrl.clear();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Clear Loading section first!'),
                              backgroundColor: Colors.orange,
                            ),
                          );
                          return;
                        }
                        provider.couponTransferType = 'UNLOADING';
                        if (value.isNotEmpty && value.trim().isNotEmpty) {
                          provider.checkCouponStockRealTime(
                            coupon.couponId,
                            coupon.name,
                            value,
                            context,
                            widget.cashierId,
                          );
                        }
                        setState(() {});
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  // --- 9. Quantity Transfer Submission & Preview Dialog ---
  void _handleSubmit(CashierProvider provider) async {
    if (provider.selectedStaff == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please select a ${provider.selectedStaffType}'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    bool hasCoupon = false;
    for (var c in provider.loadingCouponControllers.values) {
      if (c.text.trim().isNotEmpty) {
        hasCoupon = true;
        break;
      }
    }
    if (!hasCoupon) {
      for (var c in provider.unloadingCouponControllers.values) {
        if (c.text.trim().isNotEmpty) {
          hasCoupon = true;
          break;
        }
      }
    }
    if (!hasCoupon) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter at least one coupon quantity'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    bool isValid = await provider.validateCouponStockBeforeSubmit(context, widget.cashierId);
    if (!isValid) return;
    if (mounted) {
      _showPreviewDialog(provider);
    }
  }

  void _showPreviewDialog(CashierProvider provider) {
    List<Map<String, dynamic>> transferItems = [];

    for (var coupon in provider.couponList) {
      int loadingQty = int.tryParse(
              provider.loadingCouponControllers[coupon.couponId]?.text.trim() ?? '') ??
          0;
      int unloadingQty = int.tryParse(
              provider.unloadingCouponControllers[coupon.couponId]?.text.trim() ?? '') ??
          0;

      if (loadingQty > 0) {
        transferItems.add({
          'name': coupon.name,
          'quantity': loadingQty,
          'type': 'LOADING',
          'serialNumber': coupon.serialNumber,
          'leafCount': coupon.leafCount,
        });
      }
      if (unloadingQty > 0) {
        transferItems.add({
          'name': coupon.name,
          'quantity': unloadingQty,
          'type': 'UNLOADING',
          'serialNumber': coupon.serialNumber,
          'leafCount': coupon.leafCount,
        });
      }
    }
    final selectedInHand = provider.selectedStaffCoupons.where((coupon) {
      final couponName = (coupon['name'] ?? '').toString().trim().toLowerCase();
      return transferItems.any((item) =>
          item['name'].toString().trim().toLowerCase() == couponName);
    }).toList();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: SingleChildScrollView(
            child: Container(
              width: 550,
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.85,
              ),
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Transfer Preview',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0F172A),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const Divider(),
                  const SizedBox(height: 15),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: blue3F9D.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: blue3F9D.withValues(alpha: 0.2)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'TRANSFER TO',
                          style: TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.bold, letterSpacing: 1),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          provider.selectedStaff!.staffName,
                          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: Color(0xFF0F172A)),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "${provider.selectedStaff!.staffJobRole} • ${provider.selectedStaff!.staffPhoneNumber}",
                          style: const TextStyle(fontSize: 13, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),
                  const Text(
                    'Current In-Hand Coupons',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: Color(0xFF0F172A)),
                  ),
                  const SizedBox(height: 10),

                  Container(
                    width: double.infinity,
                    constraints: const BoxConstraints(maxHeight: 120),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: selectedInHand.isEmpty
                        ? const Center(child: Padding(
                            padding: EdgeInsets.all(12),
                            child: Text('No matching in-hand coupons', style: TextStyle(color: Colors.grey)),
                          ))
                        : SingleChildScrollView(
                            child: Column(
                              children: selectedInHand.map((coupon) {
                                final String couponName = (coupon['name'] ?? '').toString().trim();
                                return Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                  decoration: const BoxDecoration(
                                    border: Border(bottom: BorderSide(color: Color(0xFFE2E8F0))),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          couponName,
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.bold,
                                            color: blue3F9D,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFDCFCE7),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Text(
                                          '${coupon['stock'] ?? 0}',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF15803D),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Selected Items',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: Color(0xFF0F172A)),
                  ),
                  const SizedBox(height: 10),

                  Flexible(
                    child: SingleChildScrollView(
                      child: Column(
                        children: transferItems.map((item) {
                          final isLoad = item['type'] == 'LOADING';
                          return Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: const Color(0xFFE2E8F0)),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF1F5F9),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Image.asset(
                                    'assets/coupen_Img.png',
                                    fit: BoxFit.contain,
                                    errorBuilder: (_, __, ___) => const Icon(Icons.confirmation_number_outlined),
                                  ),
                                ),
                                const SizedBox(width: 12),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item['name'],
                                        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
                                      ),
                                      const SizedBox(height: 2),
                                      Row(
                                        children: [
                                          Text(
                                            'Type: ${item['type']}',
                                            style: TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w600,
                                              color: isLoad ? const Color(0xFF16A34A) : Colors.deepOrange,
                                            ),
                                          ),
                                          if (item['serialNumber'] != null && item['serialNumber'].toString().isNotEmpty) ...[
                                            const SizedBox(width: 8),
                                            Text(
                                              '• Series: ${item['serialNumber']}',
                                              style: const TextStyle(fontSize: 11, color: Colors.grey),
                                            ),
                                          ],
                                        ],
                                      ),
                                    ],
                                  ),
                                ),

                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: isLoad ? const Color(0xFFDCFCE7) : const Color(0xFFFFEDD5),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    "${item['quantity']}",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                      color: isLoad ? const Color(0xFF15803D) : Colors.deepOrange,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextButton(
                          onPressed: () => Navigator.pop(context),
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          child: const Text('Edit Selection', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w600)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            print("sdfsdfsdfsdfsdfdsf");
                            Navigator.pop(context);
                            provider.submitCouponTransfer(context, widget.cashierId);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: blue3F9D,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            elevation: 0,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                          child: const Text(
                            'Confirm & Transfer',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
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
  }
}
