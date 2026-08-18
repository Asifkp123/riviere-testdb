// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Modules/Branch%20Manager%20(web)/Models/WaterPriceRequestModel.dart';

// import 'package:riviere/Constants/SizedBox.dart';
// import 'package:riviere/Constants/fontWeights.dart';
// import 'package:riviere/Constants/myColors.dart';
// import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
// import 'package:riviere/Modules/Branch%20Manager%20(web)/Providers/branch_manager_provider.dart';
// import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
// import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

// class PriceRequestReportGM extends StatelessWidget {
//   const PriceRequestReportGM({super.key});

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
//                   if (provider.isLoadingGMPriceRequests) {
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
//                     child: provider.gmPriceRequestType == 'WATER_PRICE'
//                         ? _WaterPriceTable(
//                             list: provider.gmWaterPriceRequestList)
//                         : _PetBottleTable(
//                             list: provider.gmPetBottleRequestList),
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

//   Widget _buildFiltersRow(BuildContext context, provider) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Row(
//         children: [
//           _TypeToggle(
//             selected: provider.gmPriceRequestType,
//             onChanged: (val) {
//               provider.setGMPriceRequestType(val);
//               provider.fetchGMPriceRequestReport();
//             },
//           ),
//           const SizedBox(width: 12),

//           // ✅ Region dropdown
//           Expanded(
//             child: Consumer<GeneralProvider>(
//               builder: (context, provider, child) {
//                 return _buildSimpleDropdown(
//                   hint: 'Select Region',
//                   value: provider.gmPriceReqRegion,
//                   options: ['All', ...provider.gmRegionList],
//                   onChanged: (val) {
//                     provider.setGMPriceReqRegion(val);
//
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
//               label: provider.gmPriceReqFromDate != null
//                   ? DateFormat('dd-MM-yyyy')
//                       .format(provider.gmPriceReqFromDate!)
//                   : 'From Date',
//               onTap: () => provider.selectGMPriceReqFromDate(context),
//             ),
//           ),
//           const SizedBox(width: 10),

//           Expanded(
//             child: _buildDateButton(
//               context: context,
//               label: provider.gmPriceReqToDate != null
//                   ? DateFormat('dd-MM-yyyy').format(provider.gmPriceReqToDate!)
//                   : 'To Date',
//               onTap: () => provider.selectGMPriceReqToDate(context),
//             ),
//           ),
//           const SizedBox(width: 12),

//           // Route dropdown
//           Expanded(
//             child: Consumer<GeneralProvider>(
//               builder: (context, provider, child) {
//                 return _buildSimpleDropdown(
//                   hint: 'Select Route',
//                   value: provider.gmPriceReqRoute,
//                   options: ['All', ...provider.gmPriceReqRouteList],
//                   onChanged: (val) {
//                     provider.setGMPriceReqRoute(val);
//                   },
//                 );
//               },
//             ),
//           ),
//           const SizedBox(width: 12),

//           InkWell(
//             onTap: provider.fetchGMPriceRequestReport,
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
//               provider.clearGMPriceRequestFilters();
//               provider.fetchGMRoutes();
//               provider.fetchGMPriceRequestReport();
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
//           final isSelected = provider.gmPriceRequestStatus == tab;
//           return Padding(
//             padding: const EdgeInsets.only(right: 8),
//             child: InkWell(
//               onTap: () {
//                 provider.setGMPriceRequestStatus(tab);
//                 provider.fetchGMPriceRequestReport();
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
//             DataColumn(label: _HeaderCell('Region')),
//             DataColumn(label: _HeaderCell('Route')),
//             DataColumn(label: _HeaderCell('Staff Name')),
//             DataColumn(label: _HeaderCell('Customer ID')),
//             DataColumn(label: _HeaderCell('Customer Name')),
//             DataColumn(label: _HeaderCell('Phone')),
//             DataColumn(label: _HeaderCell('Requested Price')),
//             DataColumn(label: _HeaderCell('Status')),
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
//                 DataCell(_DataText(m.region)),
//                 DataCell(_DataText(m.route)),
//                 DataCell(_DataText(m.addedByName)),
//                 DataCell(_DataText(m.customerId)),
//                 DataCell(_DataText(m.customerName)),
//                 DataCell(_DataText(m.customerPhone)),
//                 DataCell(_DataText(m.requestedPrice.toStringAsFixed(2))),
//                 DataCell(_StatusBadge(status: m.approvalStatus)),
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
//             DataColumn(label: _HeaderCell('Region')),
//             DataColumn(label: _HeaderCell('Route')),
//             DataColumn(label: _HeaderCell('Staff Name')),
//             DataColumn(label: _HeaderCell('Customer ID')),
//             DataColumn(label: _HeaderCell('Customer Name')),
//             DataColumn(label: _HeaderCell('Phone')),
//             DataColumn(label: _HeaderCell('Product')),
//             DataColumn(label: _HeaderCell('Requested Price')),
//             DataColumn(label: _HeaderCell('Status')),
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
//                 DataCell(_DataText(m.region)),
//                 DataCell(_DataText(m.route)),
//                 DataCell(_DataText(m.addedByName)),
//                 DataCell(_DataText(m.customerId)),
//                 DataCell(_DataText(m.customerName)),
//                 DataCell(_DataText(m.customerPhone)),
//                 DataCell(_DataText(m.productName)),
//                 DataCell(_DataText(m.requestedPrice.toStringAsFixed(2))),
//                 DataCell(_StatusBadge(status: m.approvalStatus)),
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
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Models/WaterPriceRequestModel.dart';

import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/generalcontroller.dart';
import 'package:riviere/Widgets/calendarWidgets/app_date_button.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';

class PriceRequestReportGM extends StatefulWidget {
  const PriceRequestReportGM({super.key});

  @override
  State<PriceRequestReportGM> createState() => _PriceRequestReportGMState();
}

class _PriceRequestReportGMState extends State<PriceRequestReportGM> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<GeneralProvider>(context, listen: false);
      if (provider.gmRegionList.isEmpty) provider.fetchGMRegions();
      provider.clearGMPriceRequestFilters();
    });
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 300) {
      final provider = Provider.of<GeneralProvider>(context, listen: false);
      provider.fetchMoreGMPriceRequestReport();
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
    final sidebarProvider = Provider.of<DashboardScreenProviderForAdmin>(context);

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
                if (provider.isLoadingGMPriceRequests) {
                  return const Center(
                    child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
                  );
                }

                if (!provider.isGMPriceRequestFetched) {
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

                final isEmpty = provider.gmPriceRequestType == 'WATER_PRICE'
                    ? provider.gmWaterPriceRequestList.isEmpty
                    : provider.gmPetBottleRequestList.isEmpty;

                if (isEmpty) {
                  return const Center(
                    child: Text('No data available',
                        style: TextStyle(fontSize: 16, color: Colors.grey)),
                  );
                }

                return SingleChildScrollView(
                  controller: _scrollController,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        provider.gmPriceRequestType == 'WATER_PRICE'
                            ? _WaterPriceTable(list: provider.gmWaterPriceRequestList)
                            : _PetBottleTable(list: provider.gmPetBottleRequestList),

                        // ── Load more indicator ──
                        if (provider.isLoadingMoreGMPriceRequests)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: Center(
                              child: CircularProgressIndicator(color: Color(0xFF3F9DFF)),
                            ),
                          ),

                        if (!provider.hasMoreGMPriceRequests &&
                            !isEmpty)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: Center(
                              child: Text('All records loaded',
                                  style: TextStyle(color: Colors.grey, fontSize: 13)),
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
            text: 'Price Request Report',
            fontSize: 22,
            fontweight: wt500,
          ),
          const Spacer(),
          Consumer<GeneralProvider>(
            builder: (context, provider, _) {
              if (provider.isDownloadingGMPriceExcel) {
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
                  provider.downloadGMPriceRequestReportAsExcel(context);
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
            selected: provider.gmPriceRequestType,
            onChanged: (val) {
              provider.setGMPriceRequestType(val);
            },
          ),
          const SizedBox(width: 12),

          // Region
          Expanded(
            flex: 1,
            child: _buildSimpleDropdown(
              value: provider.gmPriceReqRegion,
              options: ['Region', ...provider.gmRegionList],
              onChanged: (val) {
                provider.setGMPriceReqRegion(val);
                provider.fetchSharedGMRoutes(region: val);
              },
            ),
          ),
          const SizedBox(width: 12),

          // Date Range
          Expanded(
            flex: 1,
            child: AppDateButton(
              fromDate: provider.gmPriceReqFromDate,
              toDate: provider.gmPriceReqToDate,
              onDateRangeSelected: (start, end) {
                if (start == null && end == null) {
                  provider.clearGMPriceReqDateRange();
                } else if (start != null) {
                  provider.setGMPriceReqDateRange(
                    DateRangePickerSelectionChangedArgs(
                      PickerDateRange(start, end ?? start),
                    ),
                  );
                }
              },
              onClear: () {
                provider.clearGMPriceReqDateRange();
              },
            ),
          ),
          const SizedBox(width: 12),

          // Route
          Expanded(
            flex: 1,
            child: Consumer<GeneralProvider>(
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
                  key: ValueKey(p.gmPriceReqRegion),
                  showTitle: false,
                  onChanged: (v) {
                    if (v.isNotEmpty) {
                      p.setGMPriceReqRoute(v);
                    } else {
                      p.setGMPriceReqRoute('Route');
                    }
                  },
                  title: "",
                  hintText: "Routes",
                  hintTextSize: 14,
                  hintTextColor: black1111,
                  options: ['Route', ...p.gmPriceReqRouteList],
                  onSelected: (String? selection) {
                    if (selection != null) {
                      p.setGMPriceReqRoute(selection);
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

          // Search
          InkWell(
            onTap: () {
              if (!provider.hasGMPriceRequestFilterSelected) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Please select at least one filter before searching.'),
                    duration: Duration(seconds: 2),
                  ),
                );
                return;
              }
              provider.fetchGMPriceRequestReport();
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
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),

          // Reset
          InkWell(
            onTap: () {
              provider.clearGMPriceRequestFilters();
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
          BoxShadow(color: Colors.grey.withOpacity(0.4), spreadRadius: 1, blurRadius: 2,
              offset: const Offset(0, 1)),
        ],
      ),
      child: DropdownButton<String>(
        value: safeValue,
        isExpanded: true,
        underline: const SizedBox(),
        style: const TextStyle(color: Colors.black, fontSize: 13),
        icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
        items: options.map((o) => DropdownMenuItem(value: o, child: Text(o))).toList(),
        onChanged: (v) { if (v != null) onChanged(v); },
      ),
    );
  }

  Widget _buildStatusTabs(GeneralProvider provider) {
    const tabs = ['PENDING', 'APPROVED', 'REJECTED'];
    return Padding(
      padding: const EdgeInsets.only(left: 16, bottom: 4, right: 16),
      child: Row(
        children: tabs.map((tab) {
          final isSelected = provider.gmPriceRequestStatus == tab;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: InkWell(
              onTap: () {
                provider.setGMPriceRequestStatus(tab);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 40,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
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
      case 'PENDING': return 'Pending';
      case 'APPROVED': return 'Approved';
      case 'REJECTED': return 'Rejected';
      default: return tab;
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
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(12)),
      child: Text(
        status[0].toUpperCase() + status.substring(1).toLowerCase(),
        style: TextStyle(color: fg, fontWeight: FontWeight.w600, fontSize: 12),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// WATER PRICE TABLE
// ─────────────────────────────────────────────

class _WaterPriceTable extends StatelessWidget {
  final List<WaterPriceRequestModel> list;
  const _WaterPriceTable({required this.list});

  @override
  Widget build(BuildContext context) {
    final status = context.watch<GeneralProvider>().gmPriceRequestStatus;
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
            const DataColumn(label: _HeaderCell('Date & Time')),
            const DataColumn(label: _HeaderCell('Region')),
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
                DataCell(_DataText(m.region)),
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

// ─────────────────────────────────────────────
// PET BOTTLE TABLE
// ─────────────────────────────────────────────

class _PetBottleTable extends StatelessWidget {
  final List<PetBottlePriceRequestModel> list;
  const _PetBottleTable({required this.list});

  @override
  Widget build(BuildContext context) {
    final status = context.watch<GeneralProvider>().gmPriceRequestStatus;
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
            const DataColumn(label: _HeaderCell('Date & Time')),
            const DataColumn(label: _HeaderCell('Region')),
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
                DataCell(_DataText(m.region)),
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

// ─────────────────────────────────────────────
// SHARED CELL WIDGETS
// ─────────────────────────────────────────────

class _HeaderCell extends StatelessWidget {
  final String text;
  const _HeaderCell(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: const TextStyle(color: black1111, fontSize: 14, fontWeight: FontWeight.w600));
  }
}

class _DataText extends StatelessWidget {
  final String text;
  const _DataText(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: const TextStyle(color: Color(0xFF545454), fontSize: 14, fontWeight: FontWeight.w600));
  }
}