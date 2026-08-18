// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
// import 'package:riviere/Modules/Branch%20Manager%20(web)/Providers/branch_manager_provider.dart';
// import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

// class FOCReportGM extends StatelessWidget {
//   const FOCReportGM({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final sidebarProvider =
//         Provider.of<DashboardScreenProviderForAdmin>(context);

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final provider = Provider.of<GeneralProvider>(context, listen: false);

//       if (provider.gmRegionList.isEmpty) {
//         provider.fetchGMRegions();
//       }

//       if (!provider.isLoadingGMPriceRequests) {
//         provider.fetchGMPriceRequestReport();
//       }
//     });

//     return Scaffold(
//       backgroundColor: const Color(0xFFF4F4F4),
//       body: Column(
//         children: [
//           Container(
//             decoration: const BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(12),
//                 topRight: Radius.circular(12),
//               ),
//             ),
//             child: Consumer<GeneralProvider>(
//               builder: (context, provider, _) {
//                 return Column(
//                   crossAxisAlignment: CrossAxisAlignment.stretch,
//                   children: [
//                     _buildTitleBar(context, sidebarProvider),
//                     sizedBoxHT10,
//                     _buildFiltersRow(context, provider),
//                     sizedBoxHT10,
//                     _buildStatusTabs(context, provider),
//                     sizedBoxHT10,
//                   ],
//                 );
//               },
//             ),
//           ),
//           Expanded(
//             child: SingleChildScrollView(
//               child: Consumer<GeneralProvider>(
//                 builder: (context, provider, _) {
//                   if (provider.isLoadingGMFOCReport) {
//                     return const Padding(
//                       padding: EdgeInsets.all(48),
//                       child: Center(
//                         child:
//                             CircularProgressIndicator(color: Color(0xFF3F9DFF)),
//                       ),
//                     );
//                   }
//                   return Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 16),
//                     child: provider.gmFocRequestType == 'FOC'
//                         ? _FOCTable(list: provider.gmFocRequestList)
//                         : provider.gmFocRequestType == 'MARKETING_FOC'
//                             ? _MarketingFOCTable(
//                                 list: provider.gmMarketingFOCList)
//                             : _PetBottleFOCTable(
//                                 list: provider.gmPetBottleFOCList),
//                   );
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildTitleBar(
//       BuildContext context, DashboardScreenProviderForAdmin sidebarProvider) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
//       decoration: BoxDecoration(
//         color: whiteFFFF,
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.1),
//             spreadRadius: 1,
//             blurRadius: 2,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           if (!sidebarProvider.isReportSidebarVisible)
//             Container(
//               height: 40,
//               width: 40,
//               decoration: BoxDecoration(
//                 color: whiteF4F5,
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               child: Center(
//                 child: InkWell(
//                   onTap: sidebarProvider.toggleReportSidebarVisibility,
//                   child: Image.asset(
//                     'assets/web/arrow-right-double.png',
//                     scale: 4,
//                   ),
//                 ),
//               ),
//             ),
//           const SizedBox(width: 16),
//           Text_Widget(
//             text: 'FOC Request Report',
//             fontSize: 22,
//             fontweight: wt500,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildFiltersRow(BuildContext context, GeneralProvider provider) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Row(
//         children: [
//           _TypeToggle(
//             selected: provider.gmFocRequestType,
//             onChanged: (val) {
//               provider.setGMFocRequestType(val);
//               provider.fetchGMFOCReport();
//             },
//           ),
//           const SizedBox(width: 12),

//           // ✅ Region dropdown
//           Expanded(
//             child: Consumer<GeneralProvider>(
//               builder: (context, provider, child) {
//                 return _buildSimpleDropdown(
//                   hint: 'Select Region',
//                   value: provider.gmFocReqRegion,
//                   options: ['All', ...provider.gmRegionList],
//                   onChanged: (val) {
//                     provider.setGMFocReqRegion(val);
//                     provider.fetchGMRoutes(region: val);
//                   },
//                 );
//               },
//             ),
//           ),
//           const SizedBox(width: 12),

//           Expanded(
//             child: _buildDateButton(
//               context: context,
//               label: provider.gmFocReqFromDate != null
//                   ? DateFormat('dd-MM-yyyy').format(provider.gmFocReqFromDate!)
//                   : 'From Date',
//               onTap: () async {
//                 final picked = await showDatePicker(
//                   context: context,
//                   initialDate: provider.gmFocReqFromDate ?? DateTime.now(),
//                   firstDate: DateTime(2020),
//                   lastDate: DateTime(2030),
//                 );
//                 if (picked != null) provider.setGMFocReqFromDate(picked);
//               },
//             ),
//           ),
//           const SizedBox(width: 10),

//           Expanded(
//             child: _buildDateButton(
//               context: context,
//               label: provider.gmFocReqToDate != null
//                   ? DateFormat('dd-MM-yyyy').format(provider.gmFocReqToDate!)
//                   : 'To Date',
//               onTap: () async {
//                 final picked = await showDatePicker(
//                   context: context,
//                   initialDate: provider.gmFocReqToDate ?? DateTime.now(),
//                   firstDate: DateTime(2020),
//                   lastDate: DateTime(2030),
//                 );
//                 if (picked != null) provider.setGMFocReqToDate(picked);
//               },
//             ),
//           ),
//           const SizedBox(width: 12),

//           // Route dropdown
//           Expanded(
//             child: Consumer<GeneralProvider>(
//               builder: (context, provider, child) {
//                 return _buildSimpleDropdown(
//                   hint: 'Select Route',
//                   value: provider.gmFocReqRoute,
//                   options: ['All', ...provider.gmFocReqRouteList],
//                   onChanged: (val) {
//                     provider.setGMFocReqRoute(val);
//                   },
//                 );
//               },
//             ),
//           ),
//           const SizedBox(width: 12),

//           InkWell(
//             onTap: provider.fetchGMFOCReport,
//             child: Container(
//               padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
//               decoration: BoxDecoration(
//                 color: blue3F9D,
//                 borderRadius: BorderRadius.circular(27),
//               ),
//               child: const Row(
//                 children: [
//                   Icon(Icons.search, color: Colors.white),
//                   SizedBox(width: 4),
//                   Text('Search',
//                       style: TextStyle(
//                           color: Colors.white, fontWeight: FontWeight.w500)),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(width: 10),

//           InkWell(
//             onTap: () {
//               provider.clearGMFocFilters();
//               provider.fetchGMRoutes();
//               provider.fetchGMFOCReport();
//             },
//             child: Container(
//               height: 46,
//               width: 46,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 border: Border.all(color: grey),
//               ),
//               child: const Center(
//                 child: Icon(Icons.replay, size: 26, color: black0000),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildDateButton({
//     required BuildContext context,
//     required String label,
//     required VoidCallback onTap,
//   }) {
//     return InkWell(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(30),
//           border: Border.all(color: Colors.grey),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.grey.withOpacity(0.4),
//               spreadRadius: 1,
//               blurRadius: 2,
//             ),
//           ],
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(Icons.calendar_month, color: grey5454, size: 20),
//             const SizedBox(width: 5),
//             Flexible(
//               child: Text(
//                 label,
//                 style: const TextStyle(fontSize: 13),
//                 overflow: TextOverflow.ellipsis,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildSimpleDropdown({
//     required String value,
//     required List<String> options,
//     required ValueChanged<String> onChanged,
//     String hint = '',
//   }) {
//     final safeValue = options.contains(value) ? value : options.first;
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10),
//       decoration: BoxDecoration(
//         color: whiteFFFF,
//         borderRadius: BorderRadius.circular(26),
//         border: Border.all(color: grey9B9B),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.4),
//             spreadRadius: 1,
//             blurRadius: 2,
//             offset: const Offset(0, 1),
//           ),
//         ],
//       ),
//       child: DropdownButton<String>(
//         value: safeValue,
//         isExpanded: true,
//         underline: const SizedBox(),
//         style: const TextStyle(color: Colors.black, fontSize: 13),
//         icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
//         items: options
//             .map((o) => DropdownMenuItem(value: o, child: Text(o)))
//             .toList(),
//         onChanged: (v) {
//           if (v != null) onChanged(v);
//         },
//       ),
//     );
//   }

//   Widget _buildStatusTabs(BuildContext context, GeneralProvider provider) {
//     const tabs = ['PENDING', 'APPROVED', 'REJECTED'];
//     return Padding(
//       padding: const EdgeInsets.only(left: 16, bottom: 4, right: 16),
//       child: Row(
//         children: tabs.map((tab) {
//           final isSelected = provider.gmFocRequestStatus == tab;
//           return Padding(
//             padding: const EdgeInsets.only(right: 8),
//             child: InkWell(
//               onTap: () {
//                 provider.setGMFocRequestStatus(tab);
//                 provider.fetchGMFOCReport();
//               },
//               child: AnimatedContainer(
//                 duration: const Duration(milliseconds: 200),
//                 height: 40,
//                 padding:
//                     const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
//                 decoration: BoxDecoration(
//                   color: isSelected ? const Color(0xFF3F9DE0) : Colors.white,
//                   borderRadius: BorderRadius.circular(16),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.15),
//                       blurRadius: 5,
//                       spreadRadius: -0.25,
//                       offset: const Offset(0, 3),
//                     ),
//                   ],
//                 ),
//                 child: Text(
//                   _tabLabel(tab),
//                   style: TextStyle(
//                     fontSize: 14,
//                     fontWeight: FontWeight.w600,
//                     color: isSelected ? Colors.white : Colors.black,
//                   ),
//                 ),
//               ),
//             ),
//           );
//         }).toList(),
//       ),
//     );
//   }

//   String _tabLabel(String tab) {
//     switch (tab) {
//       case 'PENDING':
//         return 'Pending';
//       case 'APPROVED':
//         return 'Approved';
//       case 'REJECTED':
//         return 'Rejected';
//       default:
//         return tab;
//     }
//   }
// }

// // ─────────────────────────────────────────────
// // TYPE TOGGLE
// // ─────────────────────────────────────────────

// class _TypeToggle extends StatelessWidget {
//   final String selected;
//   final ValueChanged<String> onChanged;
//   const _TypeToggle({required this.selected, required this.onChanged});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: const Color(0xFFF0F0F0),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           _tab('FOC', 'FOC'),
//           _tab('MARKETING_FOC', 'Marketing FOC'),
//           _tab('PET_BOTTLE_FOC', 'Pet Bottle FOC'),
//         ],
//       ),
//     );
//   }

//   Widget _tab(String value, String label) {
//     final isSelected = selected == value;
//     return InkWell(
//       onTap: () => onChanged(value),
//       borderRadius: BorderRadius.circular(20),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 200),
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//         decoration: BoxDecoration(
//           color: isSelected ? const Color(0xFF3F9DE0) : Colors.transparent,
//           borderRadius: BorderRadius.circular(20),
//         ),
//         child: Text(
//           label,
//           style: TextStyle(
//             color: isSelected ? Colors.white : Colors.black54,
//             fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
//             fontSize: 13,
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────
// // STATUS BADGE
// // ─────────────────────────────────────────────

// class _StatusBadge extends StatelessWidget {
//   final String status;
//   const _StatusBadge({required this.status});

//   @override
//   Widget build(BuildContext context) {
//     Color bg;
//     Color fg;
//     switch (status.toUpperCase()) {
//       case 'APPROVED':
//         bg = const Color(0xFFE6F4EA);
//         fg = const Color(0xFF2E7D32);
//         break;
//       case 'REJECTED':
//         bg = const Color(0xFFFDECEC);
//         fg = const Color(0xFFC62828);
//         break;
//       default:
//         bg = const Color(0xFFFFF8E1);
//         fg = const Color(0xFFF57F17);
//     }
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//       decoration: BoxDecoration(
//         color: bg,
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Text(
//         status[0].toUpperCase() + status.substring(1).toLowerCase(),
//         style: TextStyle(color: fg, fontWeight: FontWeight.w600, fontSize: 12),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────
// // FOC TABLE
// // ─────────────────────────────────────────────

// class _FOCTable extends StatelessWidget {
//   final List<dynamic> list;
//   const _FOCTable({required this.list});

//   @override
//   Widget build(BuildContext context) {
//     if (list.isEmpty) {
//       return const Padding(
//         padding: EdgeInsets.all(48),
//         child: Center(
//           child: Text('No FOC requests found',
//               style: TextStyle(fontSize: 16, color: Colors.grey)),
//         ),
//       );
//     }
//     return SizedBox(
//       width: double.infinity,
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: DataTable(
//           dataRowMinHeight: 44,
//           dataRowMaxHeight: double.infinity,
//           headingRowColor: MaterialStateProperty.all(blueF3FF),
//           border: TableBorder.all(color: Colors.white, width: 1.5),
//           columns: const [
//             DataColumn(label: _HeaderCell('SL')),
//             DataColumn(label: _HeaderCell('Customer')),
//             DataColumn(label: _HeaderCell('Phone')),
//             DataColumn(label: _HeaderCell('Region')),
//             DataColumn(label: _HeaderCell('Route')),
//             DataColumn(label: _HeaderCell('Bottles')),
//             DataColumn(label: _HeaderCell('Added By')),
//             DataColumn(label: _HeaderCell('Date')),
//             DataColumn(label: _HeaderCell('Status')),
//           ],
//           rows: List.generate(list.length, (i) {
//             final item = list[i];
//             return DataRow(
//               color: MaterialStateProperty.all(
//                   i.isEven ? Colors.white : const Color(0xFFF5F5F5)),
//               cells: [
//                 DataCell(_DataText('${i + 1}')),
//                 DataCell(_DataText(item.customerName ?? '')),
//                 DataCell(_DataText(item.customerPhone ?? '')),
//                 DataCell(_DataText(item.region)),
//                 DataCell(_DataText(item.routeNumber ?? '')),
//                 DataCell(_DataText(item.numberOfBottles?.toString() ?? '0')),
//                 DataCell(_DataText(item.addedByName ?? '')),
//                 DataCell(_DataText(item.addedDate ?? '')),
//                 DataCell(_StatusBadge(status: item.status ?? 'PENDING')),
//               ],
//             );
//           }),
//         ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────
// // MARKETING FOC TABLE
// // ─────────────────────────────────────────────

// class _MarketingFOCTable extends StatelessWidget {
//   final List<dynamic> list;
//   const _MarketingFOCTable({required this.list});

//   @override
//   Widget build(BuildContext context) {
//     if (list.isEmpty) {
//       return const Padding(
//         padding: EdgeInsets.all(48),
//         child: Center(
//           child: Text('No Marketing FOC requests found',
//               style: TextStyle(fontSize: 16, color: Colors.grey)),
//         ),
//       );
//     }
//     return SizedBox(
//       width: double.infinity,
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: DataTable(
//           dataRowMinHeight: 44,
//           dataRowMaxHeight: double.infinity,
//           headingRowColor: MaterialStateProperty.all(blueF3FF),
//           border: TableBorder.all(color: Colors.white, width: 1.5),
//           columns: const [
//             DataColumn(label: _HeaderCell('SL')),
//             DataColumn(label: _HeaderCell('Customer')),
//             DataColumn(label: _HeaderCell('Phone')),
//             DataColumn(label: _HeaderCell('Region')),
//             DataColumn(label: _HeaderCell('Route')),
//             DataColumn(label: _HeaderCell('Bottles')),
//             DataColumn(label: _HeaderCell('Added By')),
//             DataColumn(label: _HeaderCell('Date')),
//             DataColumn(label: _HeaderCell('Status')),
//           ],
//           rows: List.generate(list.length, (i) {
//             final item = list[i];
//             return DataRow(
//               color: MaterialStateProperty.all(
//                   i.isEven ? Colors.white : const Color(0xFFF5F5F5)),
//               cells: [
//                 DataCell(_DataText('${i + 1}')),
//                 DataCell(_DataText(item.customerName ?? '')),
//                 DataCell(_DataText(item.customerPhone ?? '')),
//                 DataCell(_DataText(item.region)),
//                 DataCell(_DataText(item.routeNumber ?? '')),
//                 DataCell(_DataText(item.numberOfBottles?.toString() ?? '0')),
//                 DataCell(_DataText(item.addedByName ?? '')),
//                 DataCell(_DataText(item.addedDate ?? '')),
//                 DataCell(_StatusBadge(status: item.status ?? 'PENDING')),
//               ],
//             );
//           }),
//         ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────
// // PET BOTTLE FOC TABLE
// // ─────────────────────────────────────────────

// class _PetBottleFOCTable extends StatelessWidget {
//   final List<dynamic> list;
//   const _PetBottleFOCTable({required this.list});

//   @override
//   Widget build(BuildContext context) {
//     if (list.isEmpty) {
//       return const Padding(
//         padding: EdgeInsets.all(48),
//         child: Center(
//           child: Text('No Pet Bottle FOC requests found',
//               style: TextStyle(fontSize: 16, color: Colors.grey)),
//         ),
//       );
//     }
//     return SizedBox(
//       width: double.infinity,
//       child: SingleChildScrollView(
//         scrollDirection: Axis.horizontal,
//         child: DataTable(
//           dataRowMinHeight: 44,
//           dataRowMaxHeight: double.infinity,
//           headingRowColor: MaterialStateProperty.all(blueF3FF),
//           border: TableBorder.all(color: Colors.white, width: 1.5),
//           columns: const [
//             DataColumn(label: _HeaderCell('SL')),
//             DataColumn(label: _HeaderCell('Customer')),
//             DataColumn(label: _HeaderCell('Phone')),
//             DataColumn(label: _HeaderCell('Region')),
//             DataColumn(label: _HeaderCell('Route')),
//             DataColumn(label: _HeaderCell('Product')),
//             DataColumn(label: _HeaderCell('FOC Qty')),
//             DataColumn(label: _HeaderCell('Added By')),
//             DataColumn(label: _HeaderCell('Date')),
//             DataColumn(label: _HeaderCell('Status')),
//           ],
//           rows: List.generate(list.length, (i) {
//             final item = list[i];
//             final products = item.petBottleProducts as Map<String, dynamic>?;
//             final productNames = products?.values
//                     .map((p) => (p as Map<String, dynamic>?)?['NAME'] ?? '')
//                     .where((n) => n.toString().isNotEmpty)
//                     .join(', ') ??
//                 '';
//             final totalFocQty = products?.values.fold<int>(
//                   0,
//                   (sum, p) =>
//                       sum +
//                       ((p as Map<String, dynamic>?)?['FOC_QUANTITY'] as int? ??
//                           0),
//                 ) ??
//                 0;
//             return DataRow(
//               color: MaterialStateProperty.all(
//                   i.isEven ? Colors.white : const Color(0xFFF5F5F5)),
//               cells: [
//                 DataCell(_DataText('${i + 1}')),
//                 DataCell(_DataText(item.customerName ?? '')),
//                 DataCell(_DataText(item.customerPhone ?? '')),
//                 DataCell(_DataText(item.region)),
//                 DataCell(_DataText(item.routeNumber ?? '')),
//                 DataCell(_DataText(productNames)),
//                 DataCell(_DataText('$totalFocQty')),
//                 DataCell(_DataText(item.addedByName ?? '')),
//                 DataCell(_DataText(item.addedDate ?? '')),
//                 DataCell(_StatusBadge(status: item.status ?? 'PENDING')),
//               ],
//             );
//           }),
//         ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────
// // SHARED CELL WIDGETS
// // ─────────────────────────────────────────────

// class _HeaderCell extends StatelessWidget {
//   final String text;
//   const _HeaderCell(this.text);

//   @override
//   Widget build(BuildContext context) {
//     return Text(text,
//         style: const TextStyle(
//             color: black1111, fontSize: 14, fontWeight: FontWeight.w600));
//   }
// }

// class _DataText extends StatelessWidget {
//   final String text;
//   const _DataText(this.text);

//   @override
//   Widget build(BuildContext context) {
//     return Text(text,
//         style: const TextStyle(
//             color: Color(0xFF545454),
//             fontSize: 14,
//             fontWeight: FontWeight.w600));
//   }
// }

import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
import 'package:riviere/Widgets/calendarWidgets/app_date_button.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';

class FOCReportGM extends StatefulWidget {
  const FOCReportGM({super.key});

  @override
  State<FOCReportGM> createState() => _FOCReportGMState();
}

class _FOCReportGMState extends State<FOCReportGM> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<GeneralProvider>(context, listen: false);
      if (provider.gmRegionList.isEmpty) provider.fetchGMRegions();
      provider.clearGMFocFilters();
    });
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 300) {
      final provider = Provider.of<GeneralProvider>(context, listen: false);
      provider.fetchMoreGMFOCReport();
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Column(
        children: [
          // ── Fixed header + filters ──
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Consumer<GeneralProvider>(
              builder: (context, provider, _) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildTitleBar(context, sidebarProvider),
                    sizedBoxHT10,
                    _buildFiltersRow(provider),
                    sizedBoxHT10,
                    _buildStatusTabs(provider),
                    sizedBoxHT10,
                  ],
                );
              },
            ),
          ),

          // ── Scrollable table body ──
          Expanded(
            child: Consumer<GeneralProvider>(
              builder: (context, provider, _) {
                if (provider.isLoadingGMFOCReport) {
                  return const Center(
                    child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
                  );
                }

                if (!provider.hasGMFocFilterSelected) {
                  return const Padding(
                    padding: EdgeInsets.all(32.0),
                    child: Center(
                      child: Text(
                        'Please select a region to load report data.',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: grey5454,
                        ),
                      ),
                    ),
                  );
                }

                if (!provider.isGMFocReportFetched) {
                  return const Padding(
                    padding: EdgeInsets.all(32.0),
                    child: Center(
                      child: Text(
                        'Click Search to load report data.',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: grey5454,
                        ),
                      ),
                    ),
                  );
                }

                final isEmpty = switch (provider.gmFocRequestType) {
                  'FOC' => provider.gmFocRequestList.isEmpty,
                  'MARKETING_FOC' => provider.gmMarketingFOCList.isEmpty,
                  _ => provider.gmPetBottleFOCList.isEmpty,
                };

                if (isEmpty) {
                  return Center(
                    child: Text(
                      'No ${_typeLabel(provider.gmFocRequestType)} requests found',
                      style: const TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  );
                }

                return SingleChildScrollView(
                  controller: _scrollController,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        switch (provider.gmFocRequestType) {
                          'FOC' => _FOCTable(list: provider.gmFocRequestList),
                          'MARKETING_FOC' => _MarketingFOCTable(
                              list: provider.gmMarketingFOCList),
                          _ => _PetBottleFOCTable(
                              list: provider.gmPetBottleFOCList),
                        },

                        // ── Load more indicator & button option ──
                        if (provider.isLoadingMoreGMFOCReport)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: Center(
                              child: CircularProgressIndicator(
                                  color: Color(0xFF3F9DFF)),
                            ),
                          )
                        else if (provider.hasMoreGMFOCReport && !isEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            child: Center(
                              child: OutlinedButton.icon(
                                onPressed: provider.fetchMoreGMFOCReport,
                                icon: const Icon(Icons.expand_more, size: 18),
                                label: const Text('Load More'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: const Color(0xFF3F9DFF),
                                  side: const BorderSide(
                                      color: Color(0xFF3F9DFF)),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 10),
                                ),
                              ),
                            ),
                          )
                        else if (!provider.hasMoreGMFOCReport && !isEmpty)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: Center(
                              child: Text('All records loaded',
                                  style: TextStyle(
                                      color: Colors.grey, fontSize: 13)),
                            ),
                          ),

                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _typeLabel(String type) {
    switch (type) {
      case 'FOC':
        return 'FOC';
      case 'MARKETING_FOC':
        return 'Marketing FOC';
      case 'PET_BOTTLE_FOC':
        return 'Pet Bottle FOC';
      default:
        return type;
    }
  }

  Widget _buildTitleBar(
      BuildContext context, DashboardScreenProviderForAdmin sidebarProvider) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          if (!sidebarProvider.isReportSidebarVisible)
            Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                color: whiteF4F5,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: InkWell(
                  onTap: sidebarProvider.toggleReportSidebarVisibility,
                  child: Image.asset('assets/web/arrow-right-double.png', scale: 4),
                ),
              ),
            ),
          const SizedBox(width: 16),
          Text_Widget(
            text: 'FOC Request Report',
            fontSize: 22,
            fontweight: wt500,
          ),
          const Spacer(),
          Consumer<GeneralProvider>(
            builder: (context, provider, _) {
              if (provider.isDownloadingGMFocExcel) {
                return const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Color(0xff238D3E),
                    ),
                  ),
                );
              }
              return InkWell(
                onTap: () {
                  provider.downloadGMFOCReportAsExcel(context);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xff238D3E)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        "assets/web/images/excel icon.png",
                        height: 20,
                        width: 20,
                        color: const Color(0xff238D3E),
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.download,
                            color: Color(0xff238D3E),
                            size: 20,
                          );
                        },
                      ),
                      sizedBoxWT5,
                      Text_Widget(
                        text: "Download Excel",
                        fontSize: 14,
                        fontweight: wt600,
                        color: const Color(0xff238D3E),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }

  Widget _buildFiltersRow(GeneralProvider provider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          _TypeToggle(
            selected: provider.gmFocRequestType,
            onChanged: (val) {
              provider.setGMFocRequestType(val);
            },
          ),
          const SizedBox(width: 12),

          // Region — uses gmFocReqRegion, triggers fetchGMFocRoutes
          Expanded(
            flex: 1,
            child: _buildSimpleDropdown(
              value: provider.gmFocReqRegion,
              options: ['Region', ...provider.gmRegionList],
              onChanged: (val) {
                provider.setGMFocReqRegion(
                    val); // this now resets route + fetches FOC routes
              },
            ),
          ),
          const SizedBox(width: 12),

          // Date Range
          Expanded(
            flex: 1,
            child: AppDateButton(
              fromDate: provider.gmFocReqFromDate,
              toDate: provider.gmFocReqToDate,
              onDateRangeSelected: (start, end) {
                if (start == null && end == null) {
                  provider.clearGMFocReqDateRange();
                } else if (start != null) {
                  provider.setGMFocReqDateRange(
                    DateRangePickerSelectionChangedArgs(
                      PickerDateRange(start, end ?? start),
                    ),
                  );
                }
              },
              onClear: () {
                provider.clearGMFocReqDateRange();
              },
            ),
          ),
          const SizedBox(width: 12),

          // Route — uses gmFocReqRouteList (now separate from Price Request)
          Expanded(
            flex: 1,
            child: Consumer<GeneralProvider>(
              builder: (context, p, _) {
                final isRegionSelected = p.hasGMFocFilterSelected;
                return AbsorbPointer(
                  absorbing: !isRegionSelected,
                  child: Opacity(
                    opacity: isRegionSelected ? 1.0 : 0.5,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.grey.withOpacity(0.4),
                              spreadRadius: 1,
                              blurRadius: 2,
                              offset: const Offset(0, 1)),
                        ],
                      ),
                      child: CustomAutocomplete(
                        key: ValueKey(p.gmFocReqRegion),
                        showTitle: false,
                        onChanged: (v) {
                          if (v.isNotEmpty) {
                            p.setGMFocReqRoute(v);
                          } else {
                            p.setGMFocReqRoute('Route');
                          }
                        },
                        title: "",
                        hintText: "Routes",
                        hintTextSize: 14,
                        hintTextColor: black1111,
                        options: ['Route', ...p.gmFocReqRouteList],
                        onSelected: (String? selection) {
                          if (selection != null) {
                            p.setGMFocReqRoute(selection);
                          }
                        },
                        borderRadius: 30,
                        borderColor: grey9B9B,
                        showShadow: false,
                        titleStyle: const TextStyle(
                          color: black1111,
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(width: 12),

          // Search
          InkWell(
            onTap: () {
              if (!provider.hasGMFocFilterSelected) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Please select a region before searching.'),
                    duration: Duration(seconds: 2),
                  ),
                );
                return;
              }
              provider.fetchGMFOCReport();
            },
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
              decoration: BoxDecoration(
                color: blue3F9D,
                borderRadius: BorderRadius.circular(27),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search, color: Colors.white),
                  SizedBox(width: 4),
                  Text('Search',
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w500)),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),

          // Reset
          InkWell(
            onTap: () {
              provider.clearGMFocFilters();
              provider.fetchSharedGMRoutes();
            },
            child: Container(
              height: 46,
              width: 46,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: grey),
              ),
              child: const Center(
                child: Icon(Icons.replay, size: 26, color: black0000),
              ),
            ),
          ),
        ],
      ),
    );
  }



  Widget _buildSimpleDropdown({
    required String value,
    required List<String> options,
    required ValueChanged<String> onChanged,
  }) {
    final safeValue = options.contains(value) ? value : options.first;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: grey9B9B),
        boxShadow: [
          BoxShadow(
              color: Colors.grey.withOpacity(0.4),
              spreadRadius: 1,
              blurRadius: 2,
              offset: const Offset(0, 1)),
        ],
      ),
      child: DropdownButton<String>(
        value: safeValue,
        isExpanded: true,
        underline: const SizedBox(),
        style: const TextStyle(color: Colors.black, fontSize: 13),
        icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
        items: options
            .map((o) => DropdownMenuItem(value: o, child: Text(o)))
            .toList(),
        onChanged: (v) {
          if (v != null) onChanged(v);
        },
      ),
    );
  }

  Widget _buildStatusTabs(GeneralProvider provider) {
    const tabs = ['PENDING', 'APPROVED', 'REJECTED'];
    return Padding(
      padding: const EdgeInsets.only(left: 16, bottom: 4, right: 16),
      child: Row(
        children: tabs.map((tab) {
          final isSelected = provider.gmFocRequestStatus == tab;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: InkWell(
              onTap: () {
                provider.setGMFocRequestStatus(tab);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 40,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF3F9DE0) : Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 5,
                      spreadRadius: -0.25,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Text(
                  _tabLabel(tab),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  String _tabLabel(String tab) {
    switch (tab) {
      case 'PENDING':
        return 'Pending';
      case 'APPROVED':
        return 'Approved';
      case 'REJECTED':
        return 'Rejected';
      default:
        return tab;
    }
  }
}

// ─────────────────────────────────────────────
// TYPE TOGGLE
// ─────────────────────────────────────────────

class _TypeToggle extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onChanged;
  const _TypeToggle({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF0F0F0),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _tab('FOC', 'FOC'),
          _tab('MARKETING_FOC', 'Marketing FOC'),
          _tab('PET_BOTTLE_FOC', 'Pet Bottle FOC'),
        ],
      ),
    );
  }

  Widget _tab(String value, String label) {
    final isSelected = selected == value;
    return InkWell(
      onTap: () => onChanged(value),
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF3F9DE0) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black54,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// STATUS BADGE
// ─────────────────────────────────────────────

class _StatusBadge extends StatelessWidget {
  final String status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color fg;
    switch (status.toUpperCase()) {
      case 'APPROVED':
        bg = const Color(0xFFE6F4EA);
        fg = const Color(0xFF2E7D32);
        break;
      case 'REJECTED':
        bg = const Color(0xFFFDECEC);
        fg = const Color(0xFFC62828);
        break;
      default:
        bg = const Color(0xFFFFF8E1);
        fg = const Color(0xFFF57F17);
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration:
          BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
      child: Text(
        status[0].toUpperCase() + status.substring(1).toLowerCase(),
        style: TextStyle(color: fg, fontWeight: FontWeight.w600, fontSize: 12),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// FOC TABLE
// ─────────────────────────────────────────────

class _FOCTable extends StatelessWidget {
  final List<dynamic> list;
  const _FOCTable({required this.list});

  @override
  Widget build(BuildContext context) {
    final status = context.watch<GeneralProvider>().gmFocRequestStatus;
    final isApproved = status == 'APPROVED';
    final isRejected = status == 'REJECTED';
    final isPending = !isApproved && !isRejected;
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 44,
          dataRowMaxHeight: double.infinity,
          headingRowColor: MaterialStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),
          columns: [
            const DataColumn(label: _HeaderCell('SL')),
            const DataColumn(label: _HeaderCell('Customer ID')),
            const DataColumn(label: _HeaderCell('Customer')),
            const DataColumn(label: _HeaderCell('Phone')),
            const DataColumn(label: _HeaderCell('Region')),
            const DataColumn(label: _HeaderCell('Route')),
            const DataColumn(label: _HeaderCell('Bottles')),
            const DataColumn(label: _HeaderCell('Added By')),
            const DataColumn(label: _HeaderCell('Date')),
            if (isApproved) const DataColumn(label: _HeaderCell('Approved Price')),
            if (!isPending) DataColumn(label: _HeaderCell(isRejected ? 'Rejected Staff Name' : 'Approved Staff Name')),
            if (!isPending) DataColumn(label: _HeaderCell(isRejected ? 'Rejected Date & Time' : 'Approved Date & Time')),
            const DataColumn(label: _HeaderCell('Status')),
          ],
          rows: List.generate(list.length, (i) {
            final item = list[i];
            final itemStatus = (item.status ?? 'PENDING').toString().toUpperCase();
            return DataRow(
              color: MaterialStateProperty.all(
                  i.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(_DataText('${i + 1}')),
                DataCell(_DataText(item.displayCustomerId)),
                DataCell(_DataText(item.customerName ?? '')),
                DataCell(_DataText(item.customerPhone ?? '')),
                DataCell(_DataText(item.region ?? '')),
                DataCell(_DataText(item.routeNumber ?? '')),
                DataCell(_DataText(item.numberOfBottles?.toString() ?? '0')),
                DataCell(_DataText(item.addedByName ?? '')),
                DataCell(_DataText(item.addedDate ?? '')),
                if (isApproved)
                  DataCell(_DataText(itemStatus == 'APPROVED'
                      ? (item.approvedPrice != null && item.approvedPrice.toString().isNotEmpty ? item.approvedPrice.toString() : '0.00')
                      : '—')),
                if (!isPending)
                  DataCell(_DataText(item.approvedByName ?? '—')),
                if (!isPending)
                  DataCell(_DataText(item.approvedDate ?? '—')),
                DataCell(_StatusBadge(status: item.status ?? 'PENDING')),
              ],
            );
          }),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// MARKETING FOC TABLE
// ─────────────────────────────────────────────

class _MarketingFOCTable extends StatelessWidget {
  final List<dynamic> list;
  const _MarketingFOCTable({required this.list});

  @override
  Widget build(BuildContext context) {
    final status = context.watch<GeneralProvider>().gmFocRequestStatus;
    final isApproved = status == 'APPROVED';
    final isRejected = status == 'REJECTED';
    final isPending = !isApproved && !isRejected;
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 44,
          dataRowMaxHeight: double.infinity,
          headingRowColor: MaterialStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),
          columns: [
            const DataColumn(label: _HeaderCell('SL')),
            const DataColumn(label: _HeaderCell('Customer ID')),
            const DataColumn(label: _HeaderCell('Customer')),
            const DataColumn(label: _HeaderCell('Phone')),
            const DataColumn(label: _HeaderCell('Region')),
            const DataColumn(label: _HeaderCell('Route')),
            const DataColumn(label: _HeaderCell('Bottles')),
            const DataColumn(label: _HeaderCell('Added By')),
            const DataColumn(label: _HeaderCell('Date')),
            if (isApproved) const DataColumn(label: _HeaderCell('Approved Price')),
            if (!isPending) DataColumn(label: _HeaderCell(isRejected ? 'Rejected Staff Name' : 'Approved Staff Name')),
            if (!isPending) DataColumn(label: _HeaderCell(isRejected ? 'Rejected Date & Time' : 'Approved Date & Time')),
            const DataColumn(label: _HeaderCell('Status')),
          ],
          rows: List.generate(list.length, (i) {
            final item = list[i];
            final itemStatus = (item.status ?? 'PENDING').toString().toUpperCase();
            return DataRow(
              color: MaterialStateProperty.all(
                  i.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(_DataText('${i + 1}')),
                DataCell(_DataText(item.displayCustomerId)),
                DataCell(_DataText(item.customerName ?? '')),
                DataCell(_DataText(item.customerPhone ?? '')),
                DataCell(_DataText(item.region ?? '')),
                DataCell(_DataText(item.routeNumber ?? '')),
                DataCell(_DataText(item.numberOfBottles?.toString() ?? '0')),
                DataCell(_DataText(item.addedByName ?? '')),
                DataCell(_DataText(item.addedDate ?? '')),
                if (isApproved)
                  DataCell(_DataText(itemStatus == 'APPROVED'
                      ? (item.approvedPrice != null && item.approvedPrice.toString().isNotEmpty ? item.approvedPrice.toString() : '0.00')
                      : '—')),
                if (!isPending)
                  DataCell(_DataText(item.approvedByName ?? '—')),
                if (!isPending)
                  DataCell(_DataText(item.approvedDate ?? '—')),
                DataCell(_StatusBadge(status: item.status ?? 'PENDING')),
              ],
            );
          }),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// PET BOTTLE FOC TABLE
// ─────────────────────────────────────────────

class _PetBottleFOCTable extends StatelessWidget {
  final List<dynamic> list;
  const _PetBottleFOCTable({required this.list});

  @override
  Widget build(BuildContext context) {
    final status = context.watch<GeneralProvider>().gmFocRequestStatus;
    final isApproved = status == 'APPROVED';
    final isRejected = status == 'REJECTED';
    final isPending = !isApproved && !isRejected;
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 44,
          dataRowMaxHeight: double.infinity,
          headingRowColor: MaterialStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),
          columns: [
            const DataColumn(label: _HeaderCell('SL')),
            const DataColumn(label: _HeaderCell('Customer ID')),
            const DataColumn(label: _HeaderCell('Customer')),
            const DataColumn(label: _HeaderCell('Phone')),
            const DataColumn(label: _HeaderCell('Region')),
            const DataColumn(label: _HeaderCell('Route')),
            const DataColumn(label: _HeaderCell('Product')),
            const DataColumn(label: _HeaderCell('FOC Qty')),
            const DataColumn(label: _HeaderCell('Added By')),
            const DataColumn(label: _HeaderCell('Date')),
            if (isApproved) const DataColumn(label: _HeaderCell('Approved Price')),
            if (!isPending) DataColumn(label: _HeaderCell(isRejected ? 'Rejected Staff Name' : 'Approved Staff Name')),
            if (!isPending) DataColumn(label: _HeaderCell(isRejected ? 'Rejected Date & Time' : 'Approved Date & Time')),
            const DataColumn(label: _HeaderCell('Status')),
          ],
          rows: List.generate(list.length, (i) {
            final item = list[i];
            final itemStatus = (item.status ?? 'PENDING').toString().toUpperCase();
            final products = item.petBottleProducts as Map<String, dynamic>?;
            final productNames = products?.values
                    .map((p) => (p as Map<String, dynamic>?)?['NAME'] ?? '')
                    .where((n) => n.toString().isNotEmpty)
                    .join(', ') ??
                '';
            final totalFocQty = products?.values.fold<int>(
                  0,
                  (sum, p) =>
                      sum +
                      ((p as Map<String, dynamic>?)?['FOC_QUANTITY'] as int? ??
                          0),
                ) ??
                0;
            return DataRow(
              color: MaterialStateProperty.all(
                  i.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(_DataText('${i + 1}')),
                DataCell(_DataText(item.displayCustomerId)),
                DataCell(_DataText(item.customerName ?? '')),
                DataCell(_DataText(item.customerPhone ?? '')),
                DataCell(_DataText(item.region ?? '')),
                DataCell(_DataText(item.routeNumber ?? '')),
                DataCell(_DataText(productNames)),
                DataCell(_DataText('$totalFocQty')),
                DataCell(_DataText(item.addedByName ?? '')),
                DataCell(_DataText(item.addedDate ?? '')),
                if (isApproved)
                  DataCell(_DataText(itemStatus == 'APPROVED'
                      ? (item.approvedPrice != null && item.approvedPrice.toString().isNotEmpty ? item.approvedPrice.toString() : '0.00')
                      : '—')),
                if (!isPending)
                  DataCell(_DataText(item.approvedByName ?? '—')),
                if (!isPending)
                  DataCell(_DataText(item.approvedDate ?? '—')),
                DataCell(_StatusBadge(status: item.status ?? 'PENDING')),
              ],
            );
          }),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// SHARED CELL WIDGETS
// ─────────────────────────────────────────────

class _HeaderCell extends StatelessWidget {
  final String text;
  const _HeaderCell(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: const TextStyle(
            color: black1111, fontSize: 14, fontWeight: FontWeight.w600));
  }
}

class _DataText extends StatelessWidget {
  final String text;
  const _DataText(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: const TextStyle(
            color: Color(0xFF545454),
            fontSize: 14,
            fontWeight: FontWeight.w600));
  }
}



