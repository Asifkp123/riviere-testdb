import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';

import '../../Head Cashier/views/Corporate Customers/widgets/custom_tabs_for_FM.dart';
import '../Controllers/financeManagerMainProvider.dart';
import '../Controllers/finance_manager_controllers.dart';
import '../model/modelClass.dart';

class FinanceCreditSheet extends StatelessWidget {
  const FinanceCreditSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final value2 = Provider.of<FinanaceManagerMainProvider>(context);
    final fmProvider = Provider.of<FinanceManagerProvider>(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 15),
          child: Row(
            children: [
              // Region Tabs (Removed "All" option)
              Expanded(
                child: Consumer<FinanceManagerProvider>(builder: (context, value, child) {
                  return CustomTabBarForFM(
                    tabs: value2.regionsListForFM
                        .map((region) => region.regionName)
                        .toList(),
                    initialTab: '', // Initial tab matches nothing, starting empty
                    onTabChanged: (selectedTab) {
                      final region = value2.regionsListForFM.firstWhere(
                        (r) => r.regionName == selectedTab,
                        orElse: () => RegionModelForFc('', '', false),
                      );
                      value.selectedRegionName = selectedTab;
                      value.fetchCreditSheetDataFM(region.regionId);
                    },
                  );
                }),
              ),
              const SizedBox(width: 15),
              if (fmProvider.selectedRegionId != null) ...[
                GestureDetector(
                  onTap: fmProvider.isDownloadingExcel
                      ? null
                      : () {
                    fmProvider.downloadCreditSheetAsExcel(context);
                  },
                  child: fmProvider.isDownloadingExcel
                      ? const CircularProgressIndicator(
                    color: Colors.blue,
                  )
                      : Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          offset: const Offset(0, 4),
                          blurRadius: 8,
                          spreadRadius: 0,
                        ),
                      ],
                    ),
                    child: Center(
                        child: Image.asset(
                          "assets/images/vscode-icons_file-type-excel.png",
                          scale: 4,
                        )),
                  ),
                ),
                const SizedBox(width: 15),
                // Date Range Picker Button
                Consumer<FinanceManagerProvider>(builder: (context, value, child) {
                    return Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        InkWell(
                          onTap: () => value.selectDateRange(context),
                          child: Container(
                            padding:
                            const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey[400]!),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.date_range, size: 18, color: black1111),
                                const SizedBox(width: 8),
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      value.fromDate != null && value.toDate != null
                                          ? '${DateFormat('dd/MM/yy').format(value.fromDate!)} - ${DateFormat('dd/MM/yy').format(value.toDate!)}'
                                          : 'Overall History',
                                      style: GoogleFonts.poppins(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                        color: black1111,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (value.fromDate != null && value.toDate != null) ...[
                          const SizedBox(width: 8),
                          IconButton(
                            icon: const Icon(Icons.clear, color: Colors.red),
                            onPressed: () {
                              value.clearCreditSheetFilter();
                            },
                            tooltip: 'Clear Date Filter',
                          ),
                        ],
                      ],
                    );
                  }
                ),
                const SizedBox(width: 15),

                // Refresh Button
                IconButton(
                  icon: const Icon(Icons.refresh, color: black1111),
                  onPressed: () async {
                    if (fmProvider.selectedRegionId != null) {
                      await fmProvider.fetchCreditSheetDataFM(fmProvider.selectedRegionId!);
                    }
                  },
                  tooltip: 'Refresh',
                ),
              ],
            ],
          ),
        ),

        // Expanded Content Section (replaces the old SingleChildScrollView structure)
        Expanded(
          child: fmProvider.selectedRegionId == null
              ? Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 80.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.map_outlined,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Please select a region filter to view credit details',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          )
              : Consumer<FinanceManagerProvider>(
            builder: (context, provider, child) {
              if (provider.isLoadingCreditSheet &&
                  provider.creditSheetList.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const CircularProgressIndicator(),
                      const SizedBox(height: 16),
                      Text(
                        'Loading credit sheet...',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                );
              }
              if (provider.creditSheetList.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.receipt_long_outlined,
                        size: 80,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'No credit data available',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (provider.fromDate != null && provider.toDate != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          'from ${DateFormat('dd/MM/yyyy').format(provider.fromDate!)} to ${DateFormat('dd/MM/yyyy').format(provider.toDate!)}',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              }
              return Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black, width: 2),
                        color: Colors.white,
                      ),
                      child: Column(
                        children: [
                          // Header Row
                          Container(
                            decoration: const BoxDecoration(
                              border: Border(
                                bottom:
                                BorderSide(color: Colors.black, width: 2),
                              ),
                            ),
                            child: Row(
                              children: [
                                _buildHeaderCell('SL\nNO', flex: 1),
                                _buildHeaderCell('ROUTE', flex: 2),
                                _buildHeaderCell('NAME', flex: 5),
                                _buildHeaderCell('AMOUNT', flex: 3),
                              ],
                            ),
                          ),
                          // Data Rows - Scrollable
                          Expanded(
                            child: ListView.builder(
                              itemCount: provider.creditSheetList.length,
                              itemBuilder: (context, index) {
                                final item = provider.creditSheetList[index];
                                return Container(
                                  decoration: BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                        color: Colors.black,
                                        width: index ==
                                            provider.creditSheetList
                                                .length -
                                                1
                                            ? 2
                                            : 1,
                                      ),
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      _buildDataCell(
                                        (index + 1).toString(),
                                        flex: 1,
                                        isNumber: true,
                                      ),
                                      _buildDataCell(
                                        item.routes,
                                        flex: 2,
                                        isNumber: true,
                                      ),
                                      _buildDataCell(
                                        item.staffName.toUpperCase(),
                                        flex: 5,
                                        isName: true,
                                      ),
                                      _buildDataCell(
                                        item.amount > 0
                                            ? 'AED                ${item.amount.toStringAsFixed(2)}'
                                            : 'AED                         -',
                                        flex: 3,
                                        isAmount: true,
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),

                          // Total Row - Floating/Pinned
                          Container(
                            decoration: const BoxDecoration(
                              color: Color(0xFFD9E7F3), // Light blue
                            ),
                            padding: const EdgeInsets.symmetric(
                                vertical: 12, horizontal: 8),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 8,
                                  child: Center(
                                    child: Text(
                                      'Total',
                                      style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 16,
                                        color: Colors.black,
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 3,
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 8),
                                    child: Text(
                                      'AED     ${provider.getTotalCreditAmount().toStringAsFixed(2)}',
                                      style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 16,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Loading overlay
                  if (provider.isLoadingCreditSheet &&
                      provider.creditSheetList.isNotEmpty)
                    Positioned.fill(
                      child: Container(
                        color: Colors.black.withOpacity(0.3),
                        child: const Center(
                          child: Card(
                            child: Padding(
                              padding: EdgeInsets.all(20),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  CircularProgressIndicator(),
                                  SizedBox(height: 12),
                                  Text('Refreshing...'),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildHeaderCell(String text, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: const BoxDecoration(
          border: Border(
            right: BorderSide(color: Colors.black, width: 1),
          ),
        ),
        child: Text(
          text,
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w700,
            fontSize: 14,
            color: Colors.black,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildDataCell(
      String text, {
        int flex = 1,
        bool isNumber = false,
        bool isName = false,
        bool isAmount = false,
      }) {
    return Expanded(
      flex: flex,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: const BoxDecoration(
          border: Border(
            right: BorderSide(color: Colors.black, width: 1),
          ),
        ),
        child: Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 13,
            color: Colors.black,
            fontWeight: isName ? FontWeight.w600 : FontWeight.w400,
            fontStyle: isName ? FontStyle.italic : FontStyle.normal,
          ),
          textAlign: isNumber ? TextAlign.center : TextAlign.left,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
