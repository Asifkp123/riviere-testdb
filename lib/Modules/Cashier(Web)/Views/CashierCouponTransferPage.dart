import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Cashier(Web)/models/staff.dart';
import 'package:riviere/Modules/store manager (Web)/modal/couponModel.dart';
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

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<CashierProvider>(context, listen: false);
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
                              // 1. Primary Tabs: ROUTE | EXECUTIVE
                              _buildTopOptionSelector(provider),

                              const SizedBox(height: 18),

                              // 2. Contextual Search Bar
                              _buildSearchSection(provider),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // 3. Staff Cards Section
                        if (provider.isFetchingStaff || provider.isFetchingCoupons)
                          const Center(
                            child: Padding(
                              padding: EdgeInsets.all(48),
                              child: CircularProgressIndicator(color: blue3F9D),
                            ),
                          )
                        else
                          _buildStaffCardsSection(provider, targetStaffList),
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
                      child: const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircularProgressIndicator(color: blue3F9D, strokeWidth: 3),
                          SizedBox(height: 18),
                          Text(
                            'Processing Coupon Transfer...',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF0F172A),
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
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

  // --- 1. Top Option Selector (Theme: Riviere Blue & Clean Slate) ---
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
                OutlinedButton.icon(
                  onPressed: () {
                    _searchController.clear();
                    provider.selectTransferRoute(null);
                  },
                  icon: const Icon(Icons.change_circle_outlined, size: 16, color: Color(0xFF64748B)),
                  label: const Text('Change', style: TextStyle(fontSize: 12, color: Color(0xFF334155))),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    minimumSize: Size.zero,
                    side: const BorderSide(color: Color(0xFFCBD5E1)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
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
                OutlinedButton.icon(
                  onPressed: () {
                    _searchController.clear();
                    provider.selectTransferExecutive(null);
                  },
                  icon: const Icon(Icons.change_circle_outlined, size: 16, color: Color(0xFF64748B)),
                  label: const Text('Change', style: TextStyle(fontSize: 12, color: Color(0xFF334155))),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    minimumSize: Size.zero,
                    side: const BorderSide(color: Color(0xFFCBD5E1)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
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
              width: 390,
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

          // Coupon items list
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: provider.couponList.isEmpty
                  ? [
                      const Padding(
                        padding: EdgeInsets.all(20),
                        child: Text(
                          'No coupons in cashier stock',
                          style: TextStyle(color: Color(0xFF94A3B8), fontSize: 13),
                        ),
                      )
                    ]
                  : provider.couponList.asMap().entries.map((entry) {
                      final index = entry.key;
                      final coupon = entry.value;
                      return _buildCouponInputRow(provider, staff, coupon, index);
                    }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  // --- Optimized Coupon Input Row with Clean Themed Inputs ---
  Widget _buildCouponInputRow(
    CashierProvider provider,
    StaffModel staff,
    CouponModel coupon,
    int index,
  ) {
    final startCtrl =
        provider.getStaffCouponStartController(staff.staffId, coupon.couponId);
    final endCtrl =
        provider.getStaffCouponEndController(staff.staffId, coupon.couponId);

    final startVal = int.tryParse(startCtrl.text.trim());
    final endVal = int.tryParse(endCtrl.text.trim());
    final isValidRange = startVal != null &&
        endVal != null &&
        startVal > 0 &&
        endVal >= startVal;
    final totalBooks = isValidRange ? (endVal - startVal + 1) : 0;

    final seriesName = coupon.serialNumber.trim().isNotEmpty
        ? coupon.serialNumber.trim().toUpperCase()
        : coupon.name.split(' ').first.toUpperCase();

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isValidRange ? const Color(0xFF86EFAC) : const Color(0xFFE2E8F0),
          width: isValidRange ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Coupon Name & Series
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  coupon.name,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF0F172A),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFE2E8F0),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'Series: $seriesName',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF334155),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Inputs Row: [ Start ] — [ End ]
          Row(
            children: [
              // Start Input
              Expanded(
                child: _buildThemedRangeInput(
                  controller: startCtrl,
                  label: 'Start Book #',
                  hint: 'e.g. 200',
                  onChanged: (_) => setState(() {}),
                ),
              ),

              // Separator Dash
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Container(
                  width: 16,
                  height: 2,
                  color: const Color(0xFF94A3B8),
                ),
              ),

              // End Input
              Expanded(
                child: _buildThemedRangeInput(
                  controller: endCtrl,
                  label: 'End Book #',
                  hint: 'e.g. 500',
                  onChanged: (_) => setState(() {}),
                ),
              ),
            ],
          ),

          // Live Calculation Badge
          if (isValidRange) ...[
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFDCFCE7), // Soft green success tint
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFF86EFAC)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.check_circle, size: 14, color: Color(0xFF15803D)),
                  const SizedBox(width: 6),
                  Text(
                    'Transferring $totalBooks Books ($seriesName$startVal ➔ $seriesName$endVal)',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF15803D),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildThemedRangeInput({
    required TextEditingController controller,
    required String label,
    required String hint,
    required ValueChanged<String> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF64748B)),
        ),
        const SizedBox(height: 4),
        Container(
          height: 40,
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
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0F172A),
              ),
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF94A3B8),
                  fontWeight: FontWeight.normal,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                isDense: true,
              ),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  // --- 4. Bottom Sticky Submit Bar ---
  Widget _buildBottomSubmitBar(
    CashierProvider provider,
    List<StaffModel> targetStaffList,
  ) {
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
                  : const Icon(Icons.send_rounded, color: Colors.white, size: 18),
              label: provider.isSubmittingCouponTransfer
                  ? const SizedBox(
                      height: 22,
                      width: 22,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2.5,
                      ),
                    )
                  : const Text(
                      'SUBMIT TRANSFER',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                        color: Colors.white,
                      ),
                    ),
              style: ElevatedButton.styleFrom(
                backgroundColor: blue3F9D,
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
