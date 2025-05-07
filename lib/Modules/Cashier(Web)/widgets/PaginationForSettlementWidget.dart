import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../Controllers/cashierSettlementProvider.dart';

class PaginationForSettlementWidget extends StatelessWidget {
  const PaginationForSettlementWidget({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Consumer<CashierSettlementProvider>(
      builder: (context, provider, child) {
        // Calculate the current page based on the number of settlements and page size
        final int pageSize = 10; // Match the page size from the provider
        final int currentPage = (provider.settlements.length / pageSize).ceil();
        final bool hasPreviousPage = currentPage > 1;
        final bool hasNextPage = provider.hasMoreData;

        return Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
          color: Colors.white,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Previous Button
              GestureDetector(
                onTap: hasPreviousPage
                    ? () {
                  // Clear current data and fetch from the beginning
                  provider.fetchSettlements(isRefresh: true);
                }
                    : null,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: hasPreviousPage ? Colors.blue : Colors.grey[300],
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(
                    "Previous",
                    style: GoogleFonts.poppins(
                      color: hasPreviousPage ? Colors.white : Colors.grey[600],
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 20),
              // Current Page Indicator
              Text(
                "Page $currentPage",
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
              const SizedBox(width: 20),
              // Next Button
              GestureDetector(
                onTap: hasNextPage
                    ? () {
                  // Fetch the next page of data
                  provider.fetchSettlements();
                }
                    : null,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: hasNextPage ? Colors.blue : Colors.grey[300],
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(
                    "Next",
                    style: GoogleFonts.poppins(
                      color: hasNextPage ? Colors.white : Colors.grey[600],
                      fontWeight: FontWeight.w500,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}