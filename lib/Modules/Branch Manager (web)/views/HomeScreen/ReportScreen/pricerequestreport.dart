// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Modules/Branch%20Manager%20(web)/Models/WaterPriceRequestModel.dart';

// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
// import 'package:riviere/Modules/Branch%20Manager%20(web)/Providers/branch_manager_provider.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

// class PriceRequestReportBM extends StatelessWidget {
//   const PriceRequestReportBM({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final sidebarProvider =
//         Provider.of<DashboardScreenProviderForAdmin>(context);

//     // ✅ Auto-fetch once on open
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       print('DEBUG UI: PostFrameCallback triggered');

//       final provider =
//           Provider.of<BranchManagerProvider>(context, listen: false);

//       print(
//           'DEBUG UI: isLoadingPriceRequests is ${provider.isLoadingPriceRequests}');
//       print(
//           'DEBUG UI: priceReqRouteList length is ${provider.priceReqRouteList.length}');

//       // Always fetch routes if not loaded yet
//       if (provider.priceReqRouteList.isEmpty) {
//         print('DEBUG UI: Calling fetchBMRoutes');
//         provider.fetchBMRoutes();
//       }

//       // Fetch report data only if not already loading
//       if (!provider.isLoadingPriceRequests) {
//         print('DEBUG UI: Calling fetchPriceRequestReport');
//         provider.fetchPriceRequestReport();
//       } else {
//         print('DEBUG UI: Fetch blocked because isLoadingPriceRequests is TRUE');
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
//             child: Consumer<BranchManagerProvider>(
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
//               child: Consumer<BranchManagerProvider>(
//                 builder: (context, provider, _) {
//                   if (provider.isLoadingPriceRequests) {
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
//                     child: provider.priceRequestType == 'WATER_PRICE'
//                         ? _WaterPriceTable(list: provider.waterPriceRequestList)
//                         : _PetBottleTable(list: provider.petBottleRequestList),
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
//             text: 'Price Request Report',
//             fontSize: 22,
//             fontweight: wt500,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildFiltersRow(
//       BuildContext context, BranchManagerProvider provider) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Row(
//         children: [
//           // ✅ Type toggle
//           _TypeToggle(
//             selected: provider.priceRequestType,
//             onChanged: (val) {
//               provider.setPriceRequestType(val);
//               provider.fetchPriceRequestReport();
//             },
//           ),
//           const SizedBox(width: 12),

//           // From date
//           Expanded(
//             child: _buildDateButton(
//               context: context,
//               label: provider.priceReqFromDate != null
//                   ? DateFormat('dd-MM-yyyy').format(provider.priceReqFromDate!)
//                   : 'From Date',
//               onTap: () => provider.selectPriceReqFromDate(context),
//             ),
//           ),
//           const SizedBox(width: 10),

//           // To date
//           Expanded(
//             child: _buildDateButton(
//               context: context,
//               label: provider.priceReqToDate != null
//                   ? DateFormat('dd-MM-yyyy').format(provider.priceReqToDate!)
//                   : 'To Date',
//               onTap: () => provider.selectPriceReqToDate(context),
//             ),
//           ),
//           const SizedBox(width: 12),

//           // ✅ Route dropdown only (BM's routes)
//           Expanded(
//             child: Consumer<BranchManagerProvider>(
//               // Ensure you use a Consumer here
//               builder: (context, provider, child) {
//                 return _buildSimpleDropdown(
//                   hint: 'Select Route',
//                   // Ensure the initial value is null or exists in the options
//                   value: provider.priceReqRoute,
//                   // We add 'All' manually.
//                   // provider.priceReqRouteList must be a List<String>
//                   options: ['All', ...provider.priceReqRouteList],
//                   onChanged: (val) {
//                     provider.setPriceReqRoute(val);
//                   },
//                 );
//               },
//             ),
//           ),
//           const SizedBox(width: 12),

//           // Search button
//           InkWell(
//             onTap: provider.fetchPriceRequestReport,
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

//           // Reset button
//           InkWell(
//             onTap: () {
//               provider.clearPriceRequestFilters();
//               provider.fetchPriceRequestReport();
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

//   Widget _buildStatusTabs(
//       BuildContext context, BranchManagerProvider provider) {
//     // ✅ ALL tab added as first
//     const tabs = ['PENDING', 'APPROVED', 'REJECTED'];
//     return Padding(
//       padding: const EdgeInsets.only(left: 16, bottom: 4, right: 16),
//       child: Row(
//         children: tabs.map((tab) {
//           final isSelected = provider.priceRequestStatus == tab;
//           return Padding(
//             padding: const EdgeInsets.only(right: 8),
//             child: InkWell(
//               onTap: () {
//                 provider.setPriceRequestStatus(tab);
//                 provider.fetchPriceRequestReport();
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
//       case 'ALL':
//         return 'All';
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
//           _tab('WATER_PRICE', 'Water Price'),
//           _tab('PET_BOTTLE', 'Pet Bottle'),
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
// // WATER PRICE TABLE
// // ─────────────────────────────────────────────

// class _WaterPriceTable extends StatelessWidget {
//   final List<WaterPriceRequestModel> list;
//   const _WaterPriceTable({required this.list});

//   @override
//   Widget build(BuildContext context) {
//     if (list.isEmpty) {
//       return const Padding(
//         padding: EdgeInsets.all(48),
//         child: Center(child: Text('No data available')),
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
//             DataColumn(label: _HeaderCell('Date & Time')),
//             DataColumn(label: _HeaderCell('Route')),
//             DataColumn(label: _HeaderCell('Staff Name')),
//             // DataColumn(label: _HeaderCell('Staff Type')),
//             DataColumn(label: _HeaderCell('Customer ID')),
//             DataColumn(label: _HeaderCell('Customer Name')),
//             DataColumn(label: _HeaderCell('Phone')),
//             // DataColumn(label: _HeaderCell('Current Price')),
//             DataColumn(label: _HeaderCell('Requested Price')),
//             DataColumn(label: _HeaderCell('Status')),
//             // DataColumn(label: _HeaderCell('Approved By')),
//             DataColumn(label: _HeaderCell('Remark')),
//           ],
//           rows: List.generate(list.length, (i) {
//             final m = list[i];
//             return DataRow(
//               color: MaterialStateProperty.all(
//                   i.isEven ? Colors.white : const Color(0xFFF5F5F5)),
//               cells: [
//                 DataCell(_DataText('${i + 1}')),
//                 DataCell(_DataText(m.addedByDate != null
//                     ? DateFormat('dd/MM/yyyy hh:mm a').format(m.addedByDate!)
//                     : '—')),
//                 DataCell(_DataText(m.route)),
//                 DataCell(_DataText(m.addedByName)),
//                 // DataCell(_DataText(m.addedByType)),
//                 DataCell(_DataText(m.customerId)),
//                 DataCell(_DataText(m.customerName)),
//                 DataCell(_DataText(m.customerPhone)),
//                 // DataCell(_DataText(m.currentPrice.toStringAsFixed(2))),
//                 DataCell(_DataText(m.requestedPrice.toStringAsFixed(2))),
//                 DataCell(_StatusBadge(status: m.approvalStatus)),
//                 // DataCell(_DataText(m.approvedByName ?? '—')),
//                 DataCell(_DataText(m.remark ?? '—')),
//               ],
//             );
//           }),
//         ),
//       ),
//     );
//   }
// }

// // ─────────────────────────────────────────────
// // PET BOTTLE TABLE
// // ─────────────────────────────────────────────

// class _PetBottleTable extends StatelessWidget {
//   final List<PetBottlePriceRequestModel> list;
//   const _PetBottleTable({required this.list});

//   @override
//   Widget build(BuildContext context) {
//     if (list.isEmpty) {
//       return const Padding(
//         padding: EdgeInsets.all(48),
//         child: Center(child: Text('No data available')),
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
//             DataColumn(label: _HeaderCell('Date & Time')),
//             DataColumn(label: _HeaderCell('Route')),
//             DataColumn(label: _HeaderCell('Staff Name')),
//             // DataColumn(label: _HeaderCell('Staff Type')),
//             DataColumn(label: _HeaderCell('Customer ID')),
//             DataColumn(label: _HeaderCell('Customer Name')),
//             DataColumn(label: _HeaderCell('Phone')),
//             DataColumn(label: _HeaderCell('Product')),
//             // DataColumn(label: _HeaderCell('Current Price')),
//             DataColumn(label: _HeaderCell('Requested Price')),
//             DataColumn(label: _HeaderCell('Status')),
//             // DataColumn(label: _HeaderCell('Approved By')),
//             DataColumn(label: _HeaderCell('Remark')),
//           ],
//           rows: List.generate(list.length, (i) {
//             final m = list[i];
//             return DataRow(
//               color: MaterialStateProperty.all(
//                   i.isEven ? Colors.white : const Color(0xFFF5F5F5)),
//               cells: [
//                 DataCell(_DataText('${i + 1}')),
//                 DataCell(_DataText(m.addedByDate != null
//                     ? DateFormat('dd/MM/yyyy hh:mm a').format(m.addedByDate!)
//                     : '—')),
//                 DataCell(_DataText(m.route)),
//                 DataCell(_DataText(m.addedByName)),
//                 // DataCell(_DataText(m.addedByType)),
//                 DataCell(_DataText(m.customerId)),
//                 DataCell(_DataText(m.customerName)),
//                 DataCell(_DataText(m.customerPhone)),
//                 DataCell(_DataText(m.productName)),
//                 // DataCell(_DataText(m.currentPrice.toStringAsFixed(2))),
//                 DataCell(_DataText(m.requestedPrice.toStringAsFixed(2))),
//                 DataCell(_StatusBadge(status: m.approvalStatus)),
//                 // DataCell(_DataText(m.approvedByName ?? '—')),
//                 DataCell(_DataText(m.remark ?? '—')),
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
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Models/WaterPriceRequestModel.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Providers/branch_manager_provider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Widgets/calendarWidgets/app_date_button.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';

class PriceRequestReportBM extends StatelessWidget {
  const PriceRequestReportBM({super.key});

  @override
  Widget build(BuildContext context) {
    final sidebarProvider =
        Provider.of<DashboardScreenProviderForAdmin>(context);

    // Auto-fetch routes on open, but do not auto-fetch report until Search is clicked
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider =
          Provider.of<BranchManagerProvider>(context, listen: false);
      if (provider.priceReqRouteList.isEmpty) provider.fetchBMRoutes();
      provider.clearPriceRequestFilters();
    });

    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Column(
        children: [
          // ── Fixed header + filters ────────────────────────
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Consumer<BranchManagerProvider>(
              builder: (context, provider, _) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildTitleBar(context, sidebarProvider, provider),
                  sizedBoxHT10,
                  _buildFiltersRow(context, provider),
                  sizedBoxHT10,
                  _buildStatusTabs(context, provider),
                  sizedBoxHT10,
                ],
              ),
            ),
          ),

          // ── Scrollable table ──────────────────────────────
          Expanded(
            child: Consumer<BranchManagerProvider>(
              builder: (context, provider, _) {
                if (provider.isLoadingPriceRequests) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(48),
                      child:
                          CircularProgressIndicator(color: Color(0xFF3F9DFF)),
                    ),
                  );
                }

                if (!provider.isPriceRequestFetched) {
                  return const Padding(
                    padding: EdgeInsets.all(32.0),
                    child: Center(
                      child: Text(
                        'Apply filters and click Search to load report data.',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: grey5454,
                        ),
                      ),
                    ),
                  );
                }

                final int count = provider.priceRequestType == 'WATER_PRICE'
                    ? provider.waterPriceRequestList.length
                    : provider.petBottleRequestList.length;

                if (count == 0) {
                  return Center(
                    child: Text(
                      'No ${provider.priceRequestType == 'WATER_PRICE' ? 'Water Price' : 'Pet Bottle'} requests found',
                      style: const TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  );
                }

                return NotificationListener<ScrollNotification>(
                  onNotification: (scrollInfo) {
                    // Trigger load-more when near bottom
                    if (scrollInfo.metrics.pixels >=
                        scrollInfo.metrics.maxScrollExtent - 200) {
                      if (provider.hasMorePriceRequests &&
                          !provider.isFetchingMorePriceRequests) {
                        provider.fetchMorePriceRequests();
                      }
                    }
                    return false;
                  },
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: provider.priceRequestType == 'WATER_PRICE'
                              ? _WaterPriceTable(
                                  list: provider.waterPriceRequestList)
                              : _PetBottleTable(
                                  list: provider.petBottleRequestList),
                        ),

                        // Load-more spinner
                        if (provider.isFetchingMorePriceRequests)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: CircularProgressIndicator(
                                color: Color(0xFF3F9DFF)),
                          ),

                        // End of list
                        if (!provider.hasMorePriceRequests && count > 0)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: Text(
                              'All records loaded',
                              style:
                                  TextStyle(color: Colors.grey, fontSize: 13),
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

  // ─── TITLE BAR ───────────────────────────────────────────

  Widget _buildTitleBar(
      BuildContext context, DashboardScreenProviderForAdmin sidebarProvider, BranchManagerProvider provider) {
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
                  child: Image.asset(
                    'assets/web/arrow-right-double.png',
                    scale: 4,
                  ),
                ),
              ),
            ),
          const SizedBox(width: 16),
          Text_Widget(
            text: 'Price Request Report',
            fontSize: 22,
            fontweight: wt500,
          ),
          const Spacer(),
          InkWell(
            onTap: provider.isDownloadingPriceExcel
                ? null
                : () {
                    provider.downloadExcelPriceReport(context);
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
                  if (provider.isDownloadingPriceExcel) ...[
                    const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Color(0xff238D3E),
                      ),
                    ),
                    sizedBoxWT5,
                    Text_Widget(
                      text: provider.priceExcelProgress > 0
                          ? "Downloading ${provider.priceExcelProgress.toStringAsFixed(0)}%"
                          : "Downloading...",
                      fontSize: 14,
                      fontweight: wt600,
                      color: const Color(0xff238D3E),
                    ),
                  ] else ...[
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
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }

  // ─── FILTERS ROW ─────────────────────────────────────────

  Widget _buildFiltersRow(
      BuildContext context, BranchManagerProvider provider) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // Type toggle
          _TypeToggle(
            selected: provider.priceRequestType,
            onChanged: (val) {
              provider.setPriceRequestType(val);
            },
          ),
          const SizedBox(width: 12),

          // Date Range
          Expanded(
            flex: 1,
            child: AppDateButton(
              fromDate: provider.priceReqFromDate,
              toDate: provider.priceReqToDate,
              onDateRangeSelected: (start, end) {
                if (start == null && end == null) {
                  provider.setPriceReqFromDate(null);
                  provider.setPriceReqToDate(null);
                } else {
                  provider.setPriceReqFromDate(start);
                  provider.setPriceReqToDate(end ?? start);
                }
              },
              onClear: () {
                provider.setPriceReqFromDate(null);
                provider.setPriceReqToDate(null);
              },
            ),
          ),
          const SizedBox(width: 12),

          // Route dropdown
          Expanded(
            flex: 1,
            child: Consumer<BranchManagerProvider>(
              builder: (context, p, _) => Container(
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
                  showTitle: false,
                  onChanged: (v) {
                    if (v.isNotEmpty) {
                      p.setPriceReqRoute(v);
                    } else {
                      p.setPriceReqRoute('Route');
                    }
                  },
                  title: "",
                  hintText: "Routes",
                  hintTextSize: 14,
                  hintTextColor: black1111,
                  options: ['Route', ...p.priceReqRouteList],
                  onSelected: (String? selection) {
                    if (selection != null) {
                      p.setPriceReqRoute(selection);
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
          ),
          const SizedBox(width: 12),

          // Search button
          InkWell(
            onTap: provider.fetchPriceRequestReport,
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

          // Reset button
          InkWell(
            onTap: () {
              provider.clearPriceRequestFilters();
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

  Widget _buildDateButton({
    required BuildContext context,
    required String label,
    required VoidCallback onTap,
  }) {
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
              blurRadius: 2,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.calendar_month, color: grey5454, size: 20),
            const SizedBox(width: 5),
            Flexible(
              child: Text(
                label,
                style: const TextStyle(fontSize: 13),
                overflow: TextOverflow.ellipsis,
              ),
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
    String hint = '',
  }) {
    final safeValue = options.contains(value) ? value : options.first;
    return Container(
      height: 46,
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
      ),
    ],
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: safeValue,
          isExpanded: true,
          isDense: true,
          style: const TextStyle(color: Colors.black, fontSize: 13),
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
          items: options
              .map((o) => DropdownMenuItem(value: o, child: Text(o)))
              .toList(),
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
        ),
      ),
    );
  }

  // ─── STATUS TABS ─────────────────────────────────────────

  Widget _buildStatusTabs(
      BuildContext context, BranchManagerProvider provider) {
    const tabs = ['PENDING', 'APPROVED', 'REJECTED'];
    return Padding(
      padding: const EdgeInsets.only(left: 16, bottom: 4, right: 16),
      child: Row(
        children: tabs.map((tab) {
          final isSelected = provider.priceRequestStatus == tab;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: InkWell(
              onTap: () {
                provider.setPriceRequestStatus(tab);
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

// ─── TYPE TOGGLE ─────────────────────────────────────────────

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
          _tab('WATER_PRICE', 'Water Price'),
          _tab('PET_BOTTLE', 'Pet Bottle'),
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

// ─── STATUS BADGE ────────────────────────────────────────────

class _StatusBadge extends StatelessWidget {
  final String status;
  const _StatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    Color bg, fg;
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
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status[0].toUpperCase() + status.substring(1).toLowerCase(),
        style: TextStyle(color: fg, fontWeight: FontWeight.w600, fontSize: 12),
      ),
    );
  }
}

// ─── WATER PRICE TABLE ───────────────────────────────────────

class _WaterPriceTable extends StatelessWidget {
  final List<WaterPriceRequestModel> list;
  const _WaterPriceTable({required this.list});

  @override
  Widget build(BuildContext context) {
    final status = context.watch<BranchManagerProvider>().priceRequestStatus;
    final isApproved = status == 'APPROVED';
    final isRejected = status == 'REJECTED';
    final isPending = !isApproved && !isRejected;
    if (list.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(48),
        child: Center(child: Text('No data available')),
      );
    }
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
            const DataColumn(label: _HeaderCell('Date & Time')),
            const DataColumn(label: _HeaderCell('Route')),
            const DataColumn(label: _HeaderCell('Staff Name')),
            const DataColumn(label: _HeaderCell('Customer ID')),
            const DataColumn(label: _HeaderCell('Customer Name')),
            const DataColumn(label: _HeaderCell('Phone')),
            const DataColumn(label: _HeaderCell('Requested Price')),
            if (isApproved) const DataColumn(label: _HeaderCell('Approved Price')),
            if (!isPending) DataColumn(label: _HeaderCell(isRejected ? 'Rejected Staff Name' : 'Approved Staff Name')),
            if (!isPending) DataColumn(label: _HeaderCell(isRejected ? 'Rejected Date & Time' : 'Approved Date & Time')),
            const DataColumn(label: _HeaderCell('Status')),
          ],
          rows: List.generate(list.length, (i) {
            final m = list[i];
            return DataRow(
              color: MaterialStateProperty.all(
                  i.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(_DataText('${i + 1}')),
                DataCell(_DataText(m.addedByDate != null
                    ? DateFormat('dd/MM/yyyy hh:mm a').format(m.addedByDate!)
                    : '—')),
                DataCell(_DataText(m.route)),
                DataCell(_DataText(m.addedByName)),
                DataCell(_DataText(m.displayCustomerId)),
                DataCell(_DataText(m.customerName)),
                DataCell(_DataText(m.customerPhone)),
                DataCell(_DataText(m.requestedPrice.toStringAsFixed(2))),
                if (isApproved)
                  DataCell(_DataText(m.approvedPrice.toStringAsFixed(2))),
                if (!isPending)
                  DataCell(_DataText(m.approvedByName.isEmpty ? '—' : m.approvedByName)),
                if (!isPending)
                  DataCell(_DataText(m.approvedDate != null
                      ? DateFormat('dd/MM/yyyy hh:mm a').format(m.approvedDate!)
                      : '—')),
                DataCell(_StatusBadge(status: m.approvalStatus)),
              ],
            );
          }),
        ),
      ),
    );
  }
}

// ─── PET BOTTLE TABLE ────────────────────────────────────────

class _PetBottleTable extends StatelessWidget {
  final List<PetBottlePriceRequestModel> list;
  const _PetBottleTable({required this.list});

  @override
  Widget build(BuildContext context) {
    final status = context.watch<BranchManagerProvider>().priceRequestStatus;
    final isApproved = status == 'APPROVED';
    final isRejected = status == 'REJECTED';
    final isPending = !isApproved && !isRejected;
    if (list.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(48),
        child: Center(child: Text('No data available')),
      );
    }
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
            const DataColumn(label: _HeaderCell('Date & Time')),
            const DataColumn(label: _HeaderCell('Route')),
            const DataColumn(label: _HeaderCell('Staff Name')),
            const DataColumn(label: _HeaderCell('Customer ID')),
            const DataColumn(label: _HeaderCell('Customer Name')),
            const DataColumn(label: _HeaderCell('Phone')),
            const DataColumn(label: _HeaderCell('Product')),
            const DataColumn(label: _HeaderCell('Requested Price')),
            if (isApproved) const DataColumn(label: _HeaderCell('Approved Price')),
            if (!isPending) DataColumn(label: _HeaderCell(isRejected ? 'Rejected Staff Name' : 'Approved Staff Name')),
            if (!isPending) DataColumn(label: _HeaderCell(isRejected ? 'Rejected Date & Time' : 'Approved Date & Time')),
            const DataColumn(label: _HeaderCell('Status')),
          ],
          rows: List.generate(list.length, (i) {
            final m = list[i];
            return DataRow(
              color: MaterialStateProperty.all(
                  i.isEven ? Colors.white : const Color(0xFFF5F5F5)),
              cells: [
                DataCell(_DataText('${i + 1}')),
                DataCell(_DataText(m.addedByDate != null
                    ? DateFormat('dd/MM/yyyy hh:mm a').format(m.addedByDate!)
                    : '—')),
                DataCell(_DataText(m.route)),
                DataCell(_DataText(m.addedByName)),
                DataCell(_DataText(m.displayCustomerId)),
                DataCell(_DataText(m.customerName)),
                DataCell(_DataText(m.customerPhone)),
                DataCell(_DataText(m.productName)),
                DataCell(_DataText(m.requestedPrice.toStringAsFixed(2))),
                if (isApproved)
                  DataCell(_DataText(m.approvedPrice.toStringAsFixed(2))),
                if (!isPending)
                  DataCell(_DataText(m.approvedByName.isEmpty ? '—' : m.approvedByName)),
                if (!isPending)
                  DataCell(_DataText(m.approvedDate != null
                      ? DateFormat('dd/MM/yyyy hh:mm a').format(m.approvedDate!)
                      : '—')),
                DataCell(_StatusBadge(status: m.approvalStatus)),
              ],
            );
          }),
        ),
      ),
    );
  }
}

// ─── SHARED CELL WIDGETS ─────────────────────────────────────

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
