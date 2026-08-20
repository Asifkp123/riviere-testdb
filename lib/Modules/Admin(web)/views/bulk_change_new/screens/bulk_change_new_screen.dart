import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Constants/report_section_widgets.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';

import '../providers/bulk_customer_change_provider.dart';
import '../widgets/bulk_change_new_widgets.dart';
import 'change_new_screen.dart';


class BulkChangeNewScreen extends StatelessWidget {
  const BulkChangeNewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<BulkCustomerChangeNewProvider, AdminProvider>(
      builder: (context, newProvider, adminProvider, _) {

        newProvider.initLandingScreen(adminProvider);

        final regions = [
          'All',
          ...adminProvider.allRegionsList
              .map((e) => e.regionName.toString())
              .toSet(),
        ];

        return Container(
          decoration: BoxDecoration(
            color: clFFFFFF,
            boxShadow: [
              BoxShadow(
                color: const Color(0xff0C0C0D).withValues(alpha: 0.05),
                spreadRadius: -4,
                blurRadius: 4,
                offset: const Offset(0, 4),
              ),
              BoxShadow(
                color: const Color(0xff0C0C0D).withValues(alpha: 0.10),
                spreadRadius: -8,
                blurRadius: 16,
                offset: const Offset(0, 16),
              ),
            ],
          ),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildHeader(context),
                  sizedBoxHT10,
                  buildFilterRow(regions, newProvider, adminProvider),
                  sizedBoxHT10,
                  Expanded(
                    child: Container(
                      color: clFFFFFF,
                      padding: const EdgeInsets.all(8),
                      child: buildList(newProvider),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Bulk Change",
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.w500,
            ),
          ),
          ElevatedButton(
            onPressed: () {
              context.read<BulkCustomerChangeNewProvider>().clearAllFilters();
              callNext(const ChangeNewScreen(), context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: blue3F9D,
              foregroundColor: blue3F9D,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(42),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 29, vertical: 14),
            ),
            child: Text(
              "Change",
              style: GoogleFonts.poppins(
                fontSize: 19,
                fontWeight: FontWeight.w500,
                color: clFFFFFF,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildFilterRow(
    List<String> regions,
    BulkCustomerChangeNewProvider newProvider,
    AdminProvider adminProvider,
  ) {
    return Container(
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
      decoration: BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: cl000000.withValues(alpha: 0.10),
            spreadRadius: 0,
            blurRadius: 15,
            offset: const Offset(1, 4),
          ),
        ],
      ),
      child: Wrap(
        spacing: 14,
        runSpacing: 10,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          ...regions.map((region) {
            final isSelected = newProvider.selectedRegionFilter == region;
            return ChoiceChip(
              showCheckmark: false,
              padding: const EdgeInsets.all(10),
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    region,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: isSelected
                          ? clFFFFFF
                          : (region == "All" ? black1111 : grey5454),
                    ),
                  ),
                  if (isSelected) const SizedBox(width: 5),
                  if (isSelected)
                    Container(
                      decoration: BoxDecoration(
                        color: clFFFFFF.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 1,
                      ),
                      child: Text(
                        newProvider.totalHistoryCount.toString(),
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          color: clFFFFFF,
                        ),
                      ),
                    ),
                ],
              ),
              selected: isSelected,
              onSelected: (_) {
                newProvider.fetchHistory(region);
              },
              selectedColor: const Color(0xff2C3F9D),
              backgroundColor: clFFFFFF,
              elevation: 4,
              shadowColor: const Color(0xff0C0C0D).withValues(alpha: 0.15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
                side: BorderSide(
                  width: 1,
                  color: isSelected ? const Color(0xff2C3F9D) : grey9B9B,
                ),
              ),
            );
          }),
          if (adminProvider.allRegionsList.isEmpty)
            const Padding(
              padding: EdgeInsets.only(left: 8.0),
              child: SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Color(0xff2C3F9D),
                ),
              ),
            ),
          SizedBox(
            width: 50,
            height: 50,
            child: ExcelDownloadButton(
              isLoading: newProvider.isDownloadingExcel,
              onTap: () => newProvider.downloadReportExcel(adminProvider),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildList(BulkCustomerChangeNewProvider newProvider) {
    if (newProvider.isLoadingHistory) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xff2C3F9D)),
      );
    }

    final filteredList = newProvider.bulkChangeHistoryList;

    if (filteredList.isEmpty) {
      return Center(
        child: Text(
          "No bulk change records found!",
          style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey),
        ),
      );
    }

    final int extraItemCount = newProvider.isLoadingMoreHistory ? 1 : 0;

    return ListView.separated(
      controller: newProvider.historyScrollController,
      itemCount: filteredList.length + extraItemCount,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        if (index < filteredList.length) {
          final item = filteredList[index];
          return BulkChangeHistoryCardNew(
            index: index + 1,
            item: item,
          );
        } else {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Center(
              child: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Color(0xff2C3F9D),
                ),
              ),
            ),
          );
        }
      },
    );
  }
}
