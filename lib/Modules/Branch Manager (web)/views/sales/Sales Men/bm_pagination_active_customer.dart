import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';


class PaginationForActiveCustomerBmVIew extends StatelessWidget {
  const PaginationForActiveCustomerBmVIew({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, val, child) {
        // If no customers found, hide pagination
        if (val.customerDocCount == 0) {
          return const SizedBox.shrink();
        }

        int totalPages = (val.customerDocCount / val.customerPageSize).ceil();
        int currentPage = val.customerCurrentPageIndex;

        return Container(
          height: MediaQuery.of(context).size.height / 12,
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.02,
          ),
          decoration: const BoxDecoration(color: Colors.white),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ◀ Previous button
              IconButton(
                icon: const Icon(Icons.arrow_back_ios_rounded, size: 16),
                onPressed: currentPage > 0 && !val.isLoading
                    ? () async {
                  await val.fetchCustomersAtPageBranchWise(
                    currentPage - 1,
                    context,
                    'BRANCH_MANAGER',
                  );
                }
                    : null,
              ),

              const SizedBox(width: 8),

              // 📄 Page Numbers
              Row(
                children: _buildPagination(
                  currentPage + 1,
                  totalPages,
                  val,
                  context,
                ),
              ),

              const SizedBox(width: 8),

              // ▶ Next button
              IconButton(
                icon: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                onPressed:
                (currentPage < totalPages - 1) && !val.isLoading
                    ? () async {
                  await val.fetchCustomersAtPageBranchWise(
                    currentPage + 1,
                    context,
                    'BRANCH_MANAGER',
                  );
                }
                    : null,
              ),

              // ⏳ Optional loader
              if (val.isLoading)
                const Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  // Build pagination page buttons
  List<Widget> _buildPagination(
      int currentPage,
      int totalPages,
      CustomerCareWebMainProvider val,
      BuildContext context,
      ) {
    List<Widget> widgets = [];

    int visiblePages = 5;
    int startPage = 1;
    int endPage = totalPages;

    if (totalPages > visiblePages) {
      if (currentPage <= 3) {
        startPage = 1;
        endPage = visiblePages;
      } else if (currentPage >= totalPages - 2) {
        startPage = totalPages - 4;
        endPage = totalPages;
      } else {
        startPage = currentPage - 2;
        endPage = currentPage + 2;
      }
    }

    if (startPage > 1) {
      widgets.add(_pageNumber(1, currentPage, val, context, totalPages));
      if (startPage > 2) widgets.add(_dots());
    }

    for (int i = startPage; i <= endPage; i++) {
      widgets.add(_pageNumber(i, currentPage, val, context, totalPages));
    }

    if (endPage < totalPages) {
      if (endPage < totalPages - 1) widgets.add(_dots());
      widgets.add(_pageNumber(totalPages, currentPage, val, context, totalPages));
    }

    return widgets;
  }

  Widget _pageNumber(
      int page,
      int currentPage,
      CustomerCareWebMainProvider val,
      BuildContext context,
      int totalPages,
      ) {
    return GestureDetector(
      onTap: () async {
        if (page - 1 != val.customerCurrentPageIndex && !val.isLoading) {
          await val.fetchCustomersAtPageBranchWise(
            page - 1,
            context,
            'BRANCH_MANAGER',
          );
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        child: Text(
          page.toString(),
          style: TextStyle(
            fontWeight:
            page == currentPage ? FontWeight.bold : FontWeight.normal,
            color: page == currentPage
                ? const Color(0xffEE2724)
                : Colors.black,
            fontSize: 14,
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
class PaginationForActiveCustomerGMVIew extends StatelessWidget {
  const PaginationForActiveCustomerGMVIew({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, val, child) {
        // If no customers found, hide pagination
        if (val.customerDocCount == 0) {
          return const SizedBox.shrink();
        }

        int totalPages = (val.customerDocCount / val.customerPageSize).ceil();
        int currentPage = val.customerCurrentPageIndex;

        return Container(
          height: MediaQuery.of(context).size.height / 12,
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.02,
          ),
          decoration: const BoxDecoration(color: Colors.white),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ◀ Previous button
              IconButton(
                icon: const Icon(Icons.arrow_back_ios_rounded, size: 16),
                onPressed: currentPage > 0 && !val.isLoading
                    ? () async {
                  await val.fetchCustomersAtPageBranchWiseGM(
                    currentPage - 1,
                    context,
                    'BRANCH_MANAGER',
                  );
                }
                    : null,
              ),

              const SizedBox(width: 8),

              // 📄 Page Numbers
              Row(
                children: _buildPagination(
                  currentPage + 1,
                  totalPages,
                  val,
                  context,
                ),
              ),

              const SizedBox(width: 8),

              // ▶ Next button
              IconButton(
                icon: const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                onPressed:
                (currentPage < totalPages - 1) && !val.isLoading
                    ? () async {
                  await val.fetchCustomersAtPageBranchWiseGM(
                    currentPage + 1,
                    context,
                    'BRANCH_MANAGER',
                  );
                }
                    : null,
              ),

              // ⏳ Optional loader
              if (val.isLoading)
                const Padding(
                  padding: EdgeInsets.only(left: 10),
                  child: SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  // Build pagination page buttons
  List<Widget> _buildPagination(
      int currentPage,
      int totalPages,
      CustomerCareWebMainProvider val,
      BuildContext context,
      ) {
    List<Widget> widgets = [];

    int visiblePages = 5;
    int startPage = 1;
    int endPage = totalPages;

    if (totalPages > visiblePages) {
      if (currentPage <= 3) {
        startPage = 1;
        endPage = visiblePages;
      } else if (currentPage >= totalPages - 2) {
        startPage = totalPages - 4;
        endPage = totalPages;
      } else {
        startPage = currentPage - 2;
        endPage = currentPage + 2;
      }
    }

    if (startPage > 1) {
      widgets.add(_pageNumber(1, currentPage, val, context, totalPages));
      if (startPage > 2) widgets.add(_dots());
    }

    for (int i = startPage; i <= endPage; i++) {
      widgets.add(_pageNumber(i, currentPage, val, context, totalPages));
    }

    if (endPage < totalPages) {
      if (endPage < totalPages - 1) widgets.add(_dots());
      widgets.add(_pageNumber(totalPages, currentPage, val, context, totalPages));
    }

    return widgets;
  }

  Widget _pageNumber(
      int page,
      int currentPage,
      CustomerCareWebMainProvider val,
      BuildContext context,
      int totalPages,
      ) {
    return GestureDetector(
      onTap: () async {
        if (page - 1 != val.customerCurrentPageIndex && !val.isLoading) {
          await val.fetchCustomersAtPageBranchWiseGM(
            page - 1,
            context,
            'BRANCH_MANAGER',
          );
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        child: Text(
          page.toString(),
          style: TextStyle(
            fontWeight:
            page == currentPage ? FontWeight.bold : FontWeight.normal,
            color: page == currentPage
                ? const Color(0xffEE2724)
                : Colors.black,
            fontSize: 14,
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
