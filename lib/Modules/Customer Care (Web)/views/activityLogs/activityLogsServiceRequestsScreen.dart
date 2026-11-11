import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/myColors.dart';
import '../../Controllers/activityLogsProvider.dart';
import 'widgets/activityLogPaginationWidget.dart';
import 'widgets/activityLogTaskCard.dart';

class ActivitylogsServiceRequestsScreen extends StatelessWidget {
  const ActivitylogsServiceRequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: whiteF4F4,
        body: Consumer<ActivityLogsProvider>(
          builder: (context, provider, child) {
            if (provider.isLoadingFetchactivityLogs) {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                      color: Colors.blue,
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Loading Activities...',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              );
            }

            if (provider.activityLogsList.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.inbox_outlined, size: 64, color: Colors.grey),
                    const SizedBox(height: 16),
                    Text(
                      'No records found',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              );
            }

            return Column(
              children: [
                const SizedBox(height: 8),
                Expanded(
                  child: ListView.builder(
                    itemCount: provider.activityLogsList.length,
                    itemBuilder: (context, index) {
                      final task = provider.activityLogsList[index];
                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        padding: const EdgeInsets.all(16),
                        margin: const EdgeInsets.only(
                            bottom: 8, left: 16, right: 16, top: 8),
                        child: ActivityLogTaskCard(task: task),
                      );
                    },
                  ),
                ),
                // Pagination
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.0),
                  child: ActivityLogPaginationWidget(callType: "SERVICE_REQUEST"),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
