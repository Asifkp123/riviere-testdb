import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/Admin(web)/widgets/admin_filter_widget.dart';
import '../controllers/databaseFuctionsController.dart';
import 'DeleteReportPage.dart';

class SalesClearancePage extends StatelessWidget {
  const SalesClearancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DatabaseFunctionProviders(),
      child: const _SalesClearanceBody(),
    );
  }
}

class _SalesClearanceBody extends StatefulWidget {
  const _SalesClearanceBody();

  @override
  State<_SalesClearanceBody> createState() => _SalesClearanceBodyState();
}

class _SalesClearanceBodyState extends State<_SalesClearanceBody> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  AdminFilterModel? appliedFilters;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DatabaseFunctionProviders>().fetchInitial();
    });

    _scrollController.addListener(() {
      final provider = context.read<DatabaseFunctionProviders>();
      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 300 &&
          provider.hasMore &&
          !provider.isFetchingMore) {
        provider.fetchMore();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  bool _hasActiveFilters(DatabaseFunctionProviders provider) {
    return (appliedFilters != null && appliedFilters!.hasAnyFilter) ||
        (provider.selectedRegion != null &&
            provider.selectedRegion!.isNotEmpty &&
            provider.selectedRegion != 'All') ||
        (provider.selectedRoute != null &&
            provider.selectedRoute!.isNotEmpty &&
            provider.selectedRoute != 'Route' &&
            provider.selectedRoute != 'All');
  }

  void _onRefresh(DatabaseFunctionProviders provider) {
    setState(() {
      appliedFilters = null;
    });
    _searchController.clear();
    provider.clearFilters();
  }

  Future<void> _openFilterDialog(
    BuildContext context,
    DatabaseFunctionProviders provider,
  ) async {
    final adminPro = Provider.of<AdminProvider>(context, listen: false);

    if (adminPro.allRegionsList.isEmpty) {
      await adminPro.fetchAllRegions();
    }
    if (adminPro.regionsList.isEmpty) {
      await adminPro.fetchRegions();
    }
    if (adminPro.routeDetailsList.isEmpty &&
        adminPro.adminViewRoutesList.isEmpty) {
      await adminPro.getRouteDetails();
    }

    if (!mounted) return;

    final regions = [
      'All',
      ...{
        ...adminPro.allRegionsList.map((e) => e.regionName),
        ...adminPro.regionsList.map((e) => e.regionName),
      }.where((e) => e.isNotEmpty && e != 'All'),
    ];

    final currentSelectedRegion = appliedFilters?.region;
    final initialRoutes = (currentSelectedRegion != null &&
            currentSelectedRegion.isNotEmpty &&
            currentSelectedRegion != 'All')
        ? [
            'All',
            ...adminPro.getRoutesByRegion(context, currentSelectedRegion),
          ]
        : ['All'];

    final result = await showDialog<AdminFilterModel>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.5),
      builder: (context) {
        return AdminFilterWidget(
          title: 'Filters',
          initialFilter: appliedFilters ??
              AdminFilterModel(
                region: (provider.selectedRegion == null ||
                        provider.selectedRegion == 'All')
                    ? null
                    : provider.selectedRegion,
                route: (provider.selectedRoute == null ||
                        provider.selectedRoute == 'All' ||
                        provider.selectedRoute == 'Route')
                    ? null
                    : provider.selectedRoute,
              ),
          showDate: false,
          showRegion: true,
          showRoute: true,
          showStaffType: false,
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
          routes: initialRoutes,
          onGetRoutesByRegion: (region) {
            if (region == null || region.isEmpty || region == 'All') {
              return ['All'];
            }
            return [
              'All',
              ...adminPro.getRoutesByRegion(context, region),
            ];
          },
        );
      },
    );

    if (result != null) {
      if (!mounted) return;
      setState(() {
        appliedFilters = result.hasAnyFilter ? result : null;
      });

      final selectedRegName = (result.region != null && result.region != 'All')
          ? result.region!
          : null;
      final selectedRoute = (result.route != null &&
              result.route != 'All' &&
              result.route != 'Route')
          ? result.route!
          : null;

      String? selectedRegionId;
      if (selectedRegName != null) {
        final match =
            adminPro.allRegionsList.where((e) => e.regionName == selectedRegName);
        if (match.isNotEmpty) {
          selectedRegionId = match.first.regionID;
        } else {
          final match2 =
              adminPro.regionsList.where((e) => e.regionName == selectedRegName);
          if (match2.isNotEmpty) {
            selectedRegionId = match2.first.regionId;
          }
        }
      }

      await provider.applyRegionAndRouteFilter(
        region: selectedRegName,
        regionId: selectedRegionId,
        route: selectedRoute,
      );
    }
  }

  Future<void> _handleDelete(BuildContext context, SaleItem item) async {
    final confirm = await showDeleteConfirmDialog(context, item.customerName);
    if (confirm != true) return;
    if (!context.mounted) return;
    await context.read<DatabaseFunctionProviders>().deleteSale(context, item);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 20,
        title: const Text(
          'Sales Clearance',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A1A2E),
          ),
        ),
        actions: [
          Consumer<DatabaseFunctionProviders>(
            builder: (context, provider, _) => IconButton(
              icon: provider.isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.refresh_rounded,
                      color: Color(0xFF1A1A2E)),
              onPressed: provider.isLoading
                  ? null
                  : () => _onRefresh(context.read<DatabaseFunctionProviders>()),
            ),
          ),
          const SizedBox(width: 8),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: const Color(0xFFEEEEEE), height: 1),
        ),
      ),
      body: Consumer<DatabaseFunctionProviders>(
        builder: (context, provider, _) {
          return Column(
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: TextField(
                            controller: _searchController,
                            onChanged: (val) => provider.search(val),
                            style: const TextStyle(
                                fontSize: 14, color: Color(0xFF1A1A2E)),
                            decoration: InputDecoration(
                              hintText:
                                  'Search by name, Route, phone or bill ID...',
                              hintStyle: const TextStyle(
                                  color: Color(0xFFAAAAAA), fontSize: 14),
                              prefixIcon: const Icon(Icons.search_rounded,
                                  color: Color(0xFF9E9E9E), size: 20),
                              suffixIcon: _searchController.text.isNotEmpty
                                  ? IconButton(
                                      icon: const Icon(Icons.close_rounded,
                                          color: Color(0xFF9E9E9E), size: 20),
                                      onPressed: () {
                                        _searchController.clear();
                                        provider.search('');
                                        setState(() {});
                                      },
                                    )
                                  : null,
                              filled: true,
                              fillColor: const Color(0xFFF5F5F5),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                    color: Color(0xFF3F51B5), width: 1.5),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 16),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        ReportFilterButton(
                          onTap: () => _openFilterDialog(context, provider),
                          hasActiveFilters: _hasActiveFilters(provider),
                        ),
                        const SizedBox(width: 12),
                        InkWell(
                          onTap: () {
                            provider.resetReport();
                            callNext(const DeleteReportPage(), context);
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            height: 48,
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF5F5F5),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: const Color(0xFFE0E0E0)),
                            ),
                            alignment: Alignment.center,
                            child: const Text(
                              'Delete Report',
                              style: TextStyle(
                                color: Color(0xFFEF5350),
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    AdminAppliedFiltersWidget(appliedFilters: appliedFilters),
                  ],
                ),
              ),

              if (provider.isSearching)
                const LinearProgressIndicator(
                  minHeight: 2,
                  color: Color(0xFF3F51B5),
                  backgroundColor: Color(0xFFE8EAF6),
                ),

              Expanded(
                child: provider.isLoading
                    ? const Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFF3F51B5),
                  ),
                )
                    : provider.sales.isEmpty
                    ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.receipt_long_outlined,
                          size: 60,
                          color: Colors.grey.shade300),
                      const SizedBox(height: 16),
                      const Text(
                        'No sales found for today',
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFFAAAAAA),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                )
                    : ListView.builder(
                  controller: _scrollController,

                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.only(
                      top: 8, bottom: 24, left: 16, right: 16),
                  itemCount: provider.sales.length +
                      (provider.isFetchingMore ? 1 : 0),
                  itemBuilder: (ctx, index) {
                    if (index == provider.sales.length) {
                      return const Padding(
                        padding: EdgeInsets.all(20),
                        child: Center(
                          child: CircularProgressIndicator(
                            color: Color(0xFF3F51B5),
                            strokeWidth: 2,
                          ),
                        ),
                      );
                    }
                    final item = provider.sales[index];
                    return SaleListItem(
                      item: item,
                      onDelete: () =>
                          _handleDelete(context, item),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ── Delete Confirm Dialog ─────────────────────────────────────────────────
Future<bool?> showDeleteConfirmDialog(
    BuildContext context, String customerName) {
  return showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: const Row(
        children: [
          Icon(Icons.warning_amber_rounded, color: Color(0xFFC62828), size: 24),
          SizedBox(width: 8),
          Text('Delete Sale?',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A2E))),
        ],
      ),
      content: RichText(
        text: TextSpan(
          style: const TextStyle(fontSize: 14, color: Color(0xFF555555)),
          children: [
            const TextSpan(text: 'Are you sure you want to delete sale of\n'),
            TextSpan(
              text: '"$customerName"',
              style: const TextStyle(
                  fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E)),
            ),
            const TextSpan(text: '?\n\nThis action cannot be undone.'),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: const Text('Cancel',
              style: TextStyle(color: Color(0xFF757575), fontSize: 14)),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFC62828),
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            padding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          ),
          onPressed: () => Navigator.pop(ctx, true),
          child: const Text('Delete',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600)),
        ),
      ],
    ),
  );
}

// ── Sale List Item ────────────────────────────────────────────────────────
class SaleListItem extends StatelessWidget {
  final SaleItem item;
  final VoidCallback onDelete;

  const SaleListItem({
    super.key,
    required this.item,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final bool isAgreement = item.agreementType.isNotEmpty;
    final String formattedDate =
    DateFormat('dd MMM yyyy  hh:mm a').format(item.addedByDate);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFE8EAF6),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 8, 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Left color indicator ──────────────────────────
            Container(
              width: 4,
              height: 90,
              decoration: BoxDecoration(
                color: const Color(0xFF3F51B5),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(width: 12),

            // ── Info ─
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name + Badge
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.customerName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Color(0xFF1A1A2E),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      // if (isAgreement)
                      //   Container(
                      //     margin: const EdgeInsets.only(left: 8),
                      //     padding: const EdgeInsets.symmetric(
                      //         horizontal: 8, vertical: 3),
                      //     decoration: BoxDecoration(
                      //       color: const Color(0xFFFFF3E0),
                      //       borderRadius: BorderRadius.circular(6),
                      //       border: Border.all(
                      //           color: const Color(0xFFFF9800), width: 1),
                      //     ),
                      //     child: Text(
                      //       item.agreementType,
                      //       style: const TextStyle(
                      //         fontSize: 11,
                      //         color: Color(0xFFE65100),
                      //         fontWeight: FontWeight.w700,
                      //         letterSpacing: 0.3,
                      //       ),
                      //     ),
                      //   ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Phone
                  _infoRow(
                    icon: Icons.phone_rounded,
                    iconColor: const Color(0xFF43A047),
                    text: item.customerPhone,
                    textColor: const Color(0xFF2E7D32),
                    bold: true,
                  ),
                  const SizedBox(height: 5),

                  // Date
                  _infoRow(
                    icon: Icons.access_time_rounded,
                    iconColor: const Color(0xFF9E9E9E),
                    text: formattedDate,
                    textColor: const Color(0xFF757575),
                  ),
                  const SizedBox(height: 5),

                  // Route + Region
                  Row(
                    children: [
                      const Icon(Icons.alt_route_rounded,
                          size: 14, color: Color(0xFF5C6BC0)),
                      const SizedBox(width: 5),
                      Text(
                        'Route ${item.routeNumber}',
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF3F51B5),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Icon(Icons.location_on_rounded,
                          size: 14, color: Color(0xFFEF5350)),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          item.regionName,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF555555),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),

                  // Salesman
                  _infoRow(
                    icon: Icons.person_rounded,
                    iconColor: const Color(0xFF8E24AA),
                    text: item.addedByName,
                    textColor: const Color(0xFF6A1B9A),
                  ),
                ],
              ),
            ),

            // ── Delete Button ─────────────────────────────────
            Column(
              children: [
                const SizedBox(height: 4),
                IconButton(
                  icon: const Icon(Icons.delete_rounded,
                      color: Color(0xFFEF5350), size: 22),
                  onPressed: onDelete,
                  tooltip: 'Delete Sale',
                  style: IconButton.styleFrom(
                    backgroundColor: const Color(0xFFFFEBEE),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                    padding: const EdgeInsets.all(8),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow({
    required IconData icon,
    required Color iconColor,
    required String text,
    required Color textColor,
    bool bold = false,
  }) {
    return Row(
      children: [
        Icon(icon, size: 14, color: iconColor),
        const SizedBox(width: 5),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 13,
              color: textColor,
              fontWeight: bold ? FontWeight.w600 : FontWeight.normal,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
