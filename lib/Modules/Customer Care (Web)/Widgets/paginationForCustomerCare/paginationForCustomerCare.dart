import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Controllers/CustomerCareWebMainProvider.dart';

class PaginationWidget extends StatelessWidget {
  final String callType;

  const PaginationWidget({
    Key? key,
    required this.callType,
  }) : super(key: key);

  /// ✅ Function to map readable type to API type
  String _mapCallType(String type) {
    if (type == "All") {
      return "ALL";
    }
    else if (type == "Phone Orders") {
      return "PHONEORDER";
    } else if (type == "Tickets Raised") {
      return "TICKET";
    } else if (type == "Location Shifted") {
      return "SHIFT_LOCATION";
    } else if (type == "Return Product") {
      return "PRODUCT RETURN";
    } else if (type == "Service Request") {
      return "SERVICE_REQUEST";
    } else if (type == "New Customer") {
      return "NEW_CUSTOMER";
    } else if (type == "New Connection") {
      return "NEW_CONNECTION";
    } else if (type == "Other") {
      return "OTHERCALL";
    } else if (type == "On Vacation") {
      return "MARK VACATION";
    }
    return type;
  }

  @override
  Widget build(BuildContext context) {
    final double height = MediaQuery.of(context).size.height;
    final String mappedType = _mapCallType(callType);

    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, val, child) {
        int totalPages = (val.activityDocCount / val.activityPageSize).ceil();

    print(val.activityPageSize);
    print(val.activityDocCount );
    print("val.activityDocCount val.activityDocCount ");
        int currentPage = val.activityCurrentPageIndex + 1;

        List<Widget> pageNumbers = [];

        if (totalPages <= 5) {
          for (int i = 1; i <= totalPages; i++) {
            pageNumbers.add(_buildPageNumber(context, i, currentPage, val, mappedType));
          }
        } else {
          pageNumbers.add(_buildPageNumber(context, 1, currentPage, val, mappedType));

          if (currentPage > 3) {
            pageNumbers.add(_buildEllipsis());
          }

          int startPage = math.max(2, currentPage - 1);
          int endPage = math.min(totalPages - 1, currentPage + 1);

          for (int i = startPage; i <= endPage; i++) {
            pageNumbers.add(_buildPageNumber(context, i, currentPage, val, mappedType));
          }

          if (currentPage < totalPages - 2) {
            pageNumbers.add(_buildEllipsis());
          }

          pageNumbers.add(_buildPageNumber(context, totalPages, currentPage, val, mappedType));
        }

        return Container(
          padding: EdgeInsets.only(left: height / 97),
          decoration: const BoxDecoration(color: Colors.white),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Back
                InkWell(
                  onTap: () {
                    if (currentPage > 1) {
                      val.fetchActivityAtPage(currentPage - 2, mappedType);
                    }
                  },
                  child: Icon(
                    Icons.arrow_back_ios_rounded,
                    size: 15,
                    color: currentPage > 1 ? Colors.black : Colors.grey,
                  ),
                ),

                const SizedBox(width: 20),

                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: pageNumbers,
                ),

                const SizedBox(width: 20),

                // Forward
                InkWell(
                  onTap: val.isFetching || currentPage >= totalPages
                      ? null
                      : () {
                    val.fetchActivityAtPage(currentPage , mappedType);
                  },
                  child: Icon(
                    Icons.arrow_forward_ios_outlined,
                    size: 15,
                    color: currentPage < totalPages ? Colors.black : Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPageNumber(BuildContext context, int pageNum, int currentPage,
      CustomerCareWebMainProvider provider, String mappedType) {
    bool isSelected = pageNum == currentPage;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: InkWell(
        onTap: () {
          if (pageNum != currentPage) {
            provider.fetchActivityAtPage(pageNum - 1, mappedType);
          }
        },
        child: Text(
          pageNum.toString(),
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? const Color(0xffEE2724) : Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _buildEllipsis() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.0),
      child: Text("..."),
    );
  }
}
