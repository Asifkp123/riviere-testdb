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
import 'package:flutter/services.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Providers/branch_manager_provider.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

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
      if (!provider.isLoadingGMFOCReport) provider.fetchGMFOCReport();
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
                    _buildTitleBar(sidebarProvider),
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

                        // ── Load more indicator ──
                        if (provider.isLoadingMoreGMFOCReport)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: Center(
                              child: CircularProgressIndicator(
                                  color: Color(0xFF3F9DFF)),
                            ),
                          ),

                        if (!provider.hasMoreGMFOCReport && !isEmpty)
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

  Widget _buildTitleBar(DashboardScreenProviderForAdmin sidebarProvider) {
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
            child: _buildSimpleDropdown(
              value: provider.gmFocReqRegion,
              options: ['All', ...provider.gmRegionList],
              onChanged: (val) {
                provider.setGMFocReqRegion(
                    val); // this now resets route + fetches FOC routes
              },
            ),
          ),
          const SizedBox(width: 12),

          // Date Range
          Expanded(
            child: _buildDateButton(
              label: provider.gmFocReqFromDate != null && provider.gmFocReqToDate != null
                  ? "${provider.gmFocReqFromDate!.day.toString().padLeft(2, '0')}/${provider.gmFocReqFromDate!.month.toString().padLeft(2, '0')}/${provider.gmFocReqFromDate!.year} - ${provider.gmFocReqToDate!.day.toString().padLeft(2, '0')}/${provider.gmFocReqToDate!.month.toString().padLeft(2, '0')}/${provider.gmFocReqToDate!.year}"
                  : "Date",
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    bool isManual = false;

                    final startController = TextEditingController(
                      text: provider.gmFocReqFromDate != null
                          ? "${provider.gmFocReqFromDate!.day.toString().padLeft(2, '0')}/${provider.gmFocReqFromDate!.month.toString().padLeft(2, '0')}/${provider.gmFocReqFromDate!.year}"
                          : "",
                    );
                    final endController = TextEditingController(
                      text: provider.gmFocReqToDate != null
                          ? "${provider.gmFocReqToDate!.day.toString().padLeft(2, '0')}/${provider.gmFocReqToDate!.month.toString().padLeft(2, '0')}/${provider.gmFocReqToDate!.year}"
                          : "",
                    );

                    String? startError;
                    String? endError;

                    return StatefulBuilder(
                      builder: (context, setState) {
                        // ✅ Validate date string DD/MM/YYYY
                        DateTime? parseDate(String text) {
                          try {
                            final parts = text.trim().split('/');
                            if (parts.length != 3) return null;
                            final day = int.parse(parts[0]);
                            final month = int.parse(parts[1]);
                            final year = int.parse(parts[2]);
                            if (month < 1 || month > 12) return null;
                            if (day < 1 || day > 31) return null;
                            if (year < 2000 || year > 2100) return null;
                            return DateTime(year, month, day);
                          } catch (_) {
                            return null;
                          }
                        }

                        return AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                isManual ? "Enter Dates" : "Select Date",
                                style: const TextStyle(fontSize: 16),
                              ),
                              IconButton(
                                icon: Icon(
                                  isManual ? Icons.calendar_month : Icons.edit,
                                  color: Colors.blue,
                                ),
                                onPressed: () {
                                  setState(() {
                                    isManual = !isManual;
                                    startError = null;
                                    endError = null;
                                  });
                                },
                              ),
                            ],
                          ),
                          content: SizedBox(
                            height: 300,
                            width: 320,
                            child: isManual
                                ? Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const SizedBox(height: 20),

                                      // ✅ From Date field
                                      TextField(
                                        controller: startController,
                                        keyboardType: TextInputType.number,
                                        inputFormatters: [
                                          FilteringTextInputFormatter.digitsOnly,
                                          LengthLimitingTextInputFormatter(8),
                                          DateInputFormatter(),
                                        ],
                                        decoration: InputDecoration(
                                          labelText: "From Date (DD/MM/YYYY)",
                                          hintText: "01/01/2025",
                                          errorText: startError,
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                        ),
                                        onChanged: (value) {
                                          setState(() => startError = null);
                                        },
                                      ),

                                      const SizedBox(height: 20),

                                      // ✅ To Date field
                                      TextField(
                                        controller: endController,
                                        keyboardType: TextInputType.number,
                                        inputFormatters: [
                                          FilteringTextInputFormatter.digitsOnly,
                                          LengthLimitingTextInputFormatter(8),
                                          DateInputFormatter(),
                                        ],
                                        decoration: InputDecoration(
                                          labelText: "To Date (DD/MM/YYYY)",
                                          hintText: "30/01/2025",
                                          errorText: endError,
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                        ),
                                        onChanged: (value) {
                                          setState(() => endError = null);
                                        },
                                      ),
                                    ],
                                  )
                                : SfDateRangePicker(
                                    selectionMode: DateRangePickerSelectionMode.range,
                                    onSelectionChanged: (args) {
                                      if (args.value is PickerDateRange) {
                                        provider.setGMFocReqDateRange(args);
                                      }
                                    },
                                    initialSelectedRange: PickerDateRange(
                                      provider.gmFocReqFromDate,
                                      provider.gmFocReqToDate,
                                    ),
                                    maxDate: DateTime.now(),
                                  ),
                          ),
                          actions: [
                            // Clear button
                            TextButton(
                              onPressed: () {
                                provider.clearGMFocReqDateRange();
                                Navigator.pop(context);
                              },
                              child: const Text(
                                "Clear",
                                style: TextStyle(color: Colors.red),
                              ),
                            ),

                            // OK button
                            TextButton(
                              onPressed: () {
                                if (isManual) {
                                  final start = parseDate(startController.text);
                                  final end = parseDate(endController.text);

                                  bool hasError = false;

                                  if (start == null) {
                                    setState(() => startError = "Invalid date (DD/MM/YYYY)");
                                    hasError = true;
                                  }
                                  if (end == null) {
                                    setState(() => endError = "Invalid date (DD/MM/YYYY)");
                                    hasError = true;
                                  }
                                  if (!hasError && end!.isBefore(start!)) {
                                    setState(() => endError = "End date must be after start date");
                                    hasError = true;
                                  }
                                  if (!hasError && start!.isAfter(DateTime.now())) {
                                    setState(() => startError = "Start date cannot be future date");
                                    hasError = true;
                                  }

                                  if (hasError) return;

                                  provider.setGMFocReqDateRange(
                                    DateRangePickerSelectionChangedArgs(
                                      PickerDateRange(start!, end!),
                                    ),
                                  );
                                }
                                Navigator.pop(context);
                              },
                              child: const Text(
                                "OK",
                                style: TextStyle(color: Colors.blue),
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
          const SizedBox(width: 12),

          // Route — uses gmFocReqRouteList (now separate from Price Request)
          Expanded(
            child: _buildSimpleDropdown(
              value: provider.gmFocReqRoute,
              options: ['All', ...provider.gmFocReqRouteList],
              onChanged: provider.setGMFocReqRoute,
            ),
          ),
          const SizedBox(width: 12),

          // Search
          InkWell(
            onTap: provider.fetchGMFOCReport,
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
              provider.fetchGMFocRoutes();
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

  Widget _buildDateButton(
      {required String label, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.grey),
          boxShadow: [
            BoxShadow(
                color: Colors.grey.withOpacity(0.4),
                spreadRadius: 1,
                blurRadius: 2),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.calendar_month, color: grey5454, size: 20),
            const SizedBox(width: 5),
            Flexible(
              child: Text(label,
                  style: const TextStyle(fontSize: 13),
                  overflow: TextOverflow.ellipsis),
            ),
          ],
        ),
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
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 44,
          dataRowMaxHeight: double.infinity,
          headingRowColor: MaterialStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),
          columns: const [
            DataColumn(label: _HeaderCell('SL')),
            DataColumn(label: _HeaderCell('Customer')),
            DataColumn(label: _HeaderCell('Phone')),
            DataColumn(label: _HeaderCell('Region')),
            DataColumn(label: _HeaderCell('Route')),
            DataColumn(label: _HeaderCell('Bottles')),
            DataColumn(label: _HeaderCell('Added By')),
            DataColumn(label: _HeaderCell('Date')),
            DataColumn(label: _HeaderCell('Status')),
          ],
          rows: List.generate(list.length, (i) {
            final item = list[i];
            return DataRow(
              color: MaterialStateProperty.all(
                  i.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(_DataText('${i + 1}')),
                DataCell(_DataText(item.customerName ?? '')),
                DataCell(_DataText(item.customerPhone ?? '')),
                DataCell(_DataText(item.region ?? '')),
                DataCell(_DataText(item.routeNumber ?? '')),
                DataCell(_DataText(item.numberOfBottles?.toString() ?? '0')),
                DataCell(_DataText(item.addedByName ?? '')),
                DataCell(_DataText(item.addedDate ?? '')),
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
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 44,
          dataRowMaxHeight: double.infinity,
          headingRowColor: MaterialStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),
          columns: const [
            DataColumn(label: _HeaderCell('SL')),
            DataColumn(label: _HeaderCell('Customer')),
            DataColumn(label: _HeaderCell('Phone')),
            DataColumn(label: _HeaderCell('Region')),
            DataColumn(label: _HeaderCell('Route')),
            DataColumn(label: _HeaderCell('Bottles')),
            DataColumn(label: _HeaderCell('Added By')),
            DataColumn(label: _HeaderCell('Date')),
            DataColumn(label: _HeaderCell('Status')),
          ],
          rows: List.generate(list.length, (i) {
            final item = list[i];
            return DataRow(
              color: MaterialStateProperty.all(
                  i.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(_DataText('${i + 1}')),
                DataCell(_DataText(item.customerName ?? '')),
                DataCell(_DataText(item.customerPhone ?? '')),
                DataCell(_DataText(item.region ?? '')),
                DataCell(_DataText(item.routeNumber ?? '')),
                DataCell(_DataText(item.numberOfBottles?.toString() ?? '0')),
                DataCell(_DataText(item.addedByName ?? '')),
                DataCell(_DataText(item.addedDate ?? '')),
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
    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          dataRowMinHeight: 44,
          dataRowMaxHeight: double.infinity,
          headingRowColor: MaterialStateProperty.all(blueF3FF),
          border: TableBorder.all(color: Colors.white, width: 1.5),
          columns: const [
            DataColumn(label: _HeaderCell('SL')),
            DataColumn(label: _HeaderCell('Customer')),
            DataColumn(label: _HeaderCell('Phone')),
            DataColumn(label: _HeaderCell('Region')),
            DataColumn(label: _HeaderCell('Route')),
            DataColumn(label: _HeaderCell('Product')),
            DataColumn(label: _HeaderCell('FOC Qty')),
            DataColumn(label: _HeaderCell('Added By')),
            DataColumn(label: _HeaderCell('Date')),
            DataColumn(label: _HeaderCell('Status')),
          ],
          rows: List.generate(list.length, (i) {
            final item = list[i];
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
                DataCell(_DataText(item.customerName ?? '')),
                DataCell(_DataText(item.customerPhone ?? '')),
                DataCell(_DataText(item.region ?? '')),
                DataCell(_DataText(item.routeNumber ?? '')),
                DataCell(_DataText(productNames)),
                DataCell(_DataText('$totalFocQty')),
                DataCell(_DataText(item.addedByName ?? '')),
                DataCell(_DataText(item.addedDate ?? '')),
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

class DateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Strip all slashes to get raw digits only
    String digits = newValue.text.replaceAll('/', '');

    // Limit to 8 digits (DDMMYYYY)
    if (digits.length > 8) {
      digits = digits.substring(0, 8);
    }

    // Build formatted string
    final buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i == 2 || i == 4) buffer.write('/');
      buffer.write(digits[i]);
    }

    final formatted = buffer.toString();

    // Keep cursor at the end
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

