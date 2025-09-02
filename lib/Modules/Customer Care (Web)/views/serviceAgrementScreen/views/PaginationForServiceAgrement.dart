import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../Providers/ServiceAgrementProvider.dart';

class PaginationForServiceAgreemenetTaskWidget extends StatelessWidget {
  final String callType;

  PaginationForServiceAgreemenetTaskWidget({required this.callType, super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ServiceAgreementProvider>(
      builder: (context, val, child) {
        return FutureBuilder<void>(
          future: _fetchCountIfNeeded(val, callType, context),
          builder: (context, snapshot) {
            
            int totalPages = (val.pendingTaskDocCount / val.pendingTaskPageSize).ceil();
            int currentPage = val.pendingTaskCurrentPageIndex;

            return Container(
              height: MediaQuery.of(context).size.height / 12,
              padding: EdgeInsets.only(left: MediaQuery.of(context).size.height / 97),
              decoration: const BoxDecoration(color: Colors.white),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: currentPage > 1
                        ? () {
                      print("Previous");
                      val.fetchPreviousActivity();
                    }
                        : null,
                    child: const Icon(Icons.arrow_back_ios_rounded, size: 15),
                  ),
                  const SizedBox(width: 20),
                  Row(
                    children: buildPagination(currentPage, totalPages, val),
                  ),
                  const SizedBox(width: 20),
                  InkWell(
                    onTap: currentPage < totalPages
                        ? () {
                      print("Next");
                      val.fetchNextActivity(callType);
                    }
                        : null,
                    child: const Icon(Icons.arrow_forward_ios_outlined, size: 15),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _fetchCountIfNeeded(ServiceAgreementProvider val, String callType, BuildContext context) async {
    if (val.pendingTaskDocCount == 0 || val.isAgreementFilterBool) {
      await val.fetchCountOfTotalAgreements(callType);
      val.pendingTaskDocCount = val.totalAgreementsCount; // Sync the counts
      print("Updated pendingTaskDocCount to: ${val.pendingTaskDocCount}");
    }
  }

  List<Widget> buildPagination(int currentPage, int totalPages, ServiceAgreementProvider servicePro) {
    List<Widget> widgets = [];

    int visiblePages = 5;
    int startPage = 1;
    int endPage = totalPages;

    if (totalPages <= visiblePages) {
      startPage = 1;
      endPage = totalPages;
    } else {
      if (currentPage <= 3) {
        startPage = 1;
        endPage = 5;
      } else if (currentPage >= totalPages - 2) {
        startPage = totalPages - 4;
        endPage = totalPages;
      } else {
        startPage = currentPage - 2;
        endPage = currentPage + 2;
      }
    }

    if (startPage > 1) {
      widgets.add(_pageNumber(1, currentPage, servicePro));
      if (startPage > 2) {
        widgets.add(_dots());
      }
    }

    for (int i = startPage; i <= endPage; i++) {
      widgets.add(_pageNumber(i, currentPage, servicePro));
    }

    if (endPage < totalPages) {
      if (endPage < totalPages - 1) {
        widgets.add(_dots());
      }
      widgets.add(_pageNumber(totalPages, currentPage, servicePro));
    }

    return widgets;
  }

  Widget _pageNumber(int page, int currentPage, ServiceAgreementProvider servicePro) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: InkWell(
        onTap: page >= 1 && page <= (servicePro.pendingTaskDocCount / servicePro.pendingTaskPageSize).ceil()
            ? () {
          print("Page tapped: $page");
          servicePro.fetchActivityAtPage(page, callType);
        }
            : null,
        child: Text(
          page.toString(),
          style: TextStyle(
            fontWeight: page == currentPage ? FontWeight.bold : FontWeight.normal,
            color: page == currentPage ? const Color(0xffEE2724) : Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _dots() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.0),
      child: Text("..."),
    );
  }
}