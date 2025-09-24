import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../Providers/ServiceAgrementProvider.dart';
import '../../../../../utils/memory_monitor.dart';

class PaginationForServiceAgreemenetTaskWidget extends StatefulWidget {
  final String callType;
  final String fromWhere;

  PaginationForServiceAgreemenetTaskWidget({required this.callType,required this.fromWhere, super.key});

  @override
  State<PaginationForServiceAgreemenetTaskWidget> createState() =>
      _PaginationForServiceAgreemenetTaskWidgetState();
}

class _PaginationForServiceAgreemenetTaskWidgetState
    extends State<PaginationForServiceAgreemenetTaskWidget> {
  bool _hasInitialized = false;
  String? _lastCallType;

  @override
  void didUpdateWidget(PaginationForServiceAgreemenetTaskWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reset initialization if call type changes
    if (oldWidget.callType != widget.callType) {
      _hasInitialized = false;
      _lastCallType = widget.callType;
    }
  }

  @override
  Widget build(BuildContext context) {
    MemoryMonitor.logWidgetLifecycle(
        'PaginationForServiceAgreemenetTaskWidget', 'build');

    return Consumer<ServiceAgreementProvider>(
      builder: (context, val, child) {
        // Only fetch count once when widget is first built
        if (!_hasInitialized &&
            val.pendingTaskDocCount == 0 &&
            !val.isLoadingFetchpendingTask) {
          _hasInitialized = true;
          MemoryMonitor.logProviderState('ServiceAgreementProvider',
              'Initializing pagination for ${widget.callType}');

          // Use a one-time callback to prevent infinite loops
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted &&
                val.pendingTaskDocCount == 0 &&
                !val.isLoadingFetchpendingTask) {
              val.fetchCountOfTotalAgreements(widget.callType,widget.fromWhere,context).then((_) {
                if (mounted) {
                  ///shib commented
                  // val.pendingTaskDocCount =
                  //     val.totalAgreementsCount; // Sync the counts
                  print(
                      "Updated pendingTaskDocCount to: ${val.pendingTaskDocCount}");
                  MemoryMonitor.logProviderState('ServiceAgreementProvider',
                      'Count updated to ${val.pendingTaskDocCount}');
                }
              });
            }
          });
        }

        // int totalPages =
        //     (val.pendingTaskDocCount / val.pendingTaskPageSize).ceil();
        // int currentPage = val.pendingTaskCurrentPageIndex;
        // int totalPages = val.pendingTaskDocCount > 0
        //     ? (val.pendingTaskDocCount / val.pendingTaskPageSize).ceil().clamp(1, double.infinity).toInt()
        //     : 0;
        //
        // int currentPage = totalPages > 0 ? val.pendingTaskCurrentPageIndex : 0;
        print("val.pendingTaskDocCountvvvvvv ${val.pendingTaskDocCount}   val.pendingTaskPageSize ${val.pendingTaskPageSize}");
        int totalPages = (val.pendingTaskDocCount / val.pendingTaskPageSize).ceil();

        print("totalPagesvvvvvvvvvvv $totalPages");
        print(val.pendingTaskDocCount / val.pendingTaskPageSize);
        // Force at least 1 page if there are items
        if (val.pendingTaskDocCount > 0 && totalPages == 0) {
          totalPages = 1;
        }

        int currentPage = totalPages > 0 ? val.pendingTaskCurrentPageIndex + 1 : 1;



        return Container(
          height: MediaQuery.of(context).size.height / 12,
          padding:
              EdgeInsets.only(left: MediaQuery.of(context).size.height / 97),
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
                        val.fetchNextActivity(widget.callType);
                      }
                    : null,
                child: const Icon(Icons.arrow_forward_ios_outlined, size: 15),
              ),
            ],
          ),
        );
      },
    );
  }

  // List<Widget> buildPagination(
  //     int currentPage, int totalPages, ServiceAgreementProvider servicePro) {
  //   print("hhhjhjhjjhjhhhhhhhhhh $currentPage  totalPages=$totalPages");
  //   List<Widget> widgets = [];
  //
  //   int visiblePages = 5;
  //   int startPage = 1;
  //   int endPage = totalPages;
  //
  //   if (totalPages <= visiblePages) {
  //     startPage = 1;
  //     endPage = totalPages;
  //   } else {
  //     if (currentPage <= 3) {
  //       startPage = 1;
  //       endPage = 5;
  //     } else if (currentPage >= totalPages - 2) {
  //       startPage = totalPages - 4;
  //       endPage = totalPages;
  //     } else {
  //       startPage = currentPage - 2;
  //       endPage = currentPage + 2;
  //     }
  //   }
  //
  //   if (startPage > 1) {
  //     widgets.add(_pageNumber(1, currentPage, servicePro));
  //     if (startPage > 2) {
  //       widgets.add(_dots());
  //     }
  //   }
  //
  //   for (int i = startPage; i <= endPage; i++) {
  //     widgets.add(_pageNumber(i, currentPage, servicePro));
  //   }
  //
  //   if (endPage < totalPages) {
  //     if (endPage < totalPages - 1) {
  //       widgets.add(_dots());
  //     }
  //     widgets.add(_pageNumber(totalPages, currentPage, servicePro));
  //   }
  //
  //   return widgets;
  // }

  List<Widget> buildPagination(
      int currentPage, int totalPages, ServiceAgreementProvider servicePro) {

    // print("hhhjhjhjjhjhhhhhhhhhh $currentPage  totalPages=$totalPages   servicePro.pendingTaskDocCount ${servicePro.pendingTaskDocCount}");
    List<Widget> widgets = [];

    // If no pages but count > 0, still show page 1
    if (totalPages == 0 && servicePro.pendingTaskDocCount > 0) {
      totalPages = 1;
    }

    if (totalPages == 0) {
      // No items at all → no pagination
      return [const Text("No pages")];
    }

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


  Widget _pageNumber(
      int page, int currentPage, ServiceAgreementProvider servicePro) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: InkWell(
        onTap: page >= 1 &&
                page <=
                    (servicePro.pendingTaskDocCount /
                            servicePro.pendingTaskPageSize)
                        .ceil()
            ? () {
                print("Page tapped: $page");
                // Convert 1-based page number to 0-based index
                servicePro.fetchActivityAtPage(page - 1, widget.callType);
              }
            : null,
        child: Text(
          page.toString(),
          style: TextStyle(
            fontWeight:
                page == currentPage ? FontWeight.bold : FontWeight.normal,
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
