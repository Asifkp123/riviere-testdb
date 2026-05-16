// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
//
// import '../../../../Constants/myColors.dart';
// import '../../Controllers/StoreManagerNotificationController.dart';
//
// class StoreManagerNotificationScreen extends StatelessWidget {
//   const StoreManagerNotificationScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Container(
//         decoration: BoxDecoration(
//           border: Border.all(color: greyEBEB),
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Consumer<StoreManagerNotificationProvider>(
//           builder: (context, provider, child) {
//             if (provider.isLoading) {
//               return const Center(child: CircularProgressIndicator());
//             } else if (provider.error != null) {
//               return Center(child: Text('Error: ${provider.error}'));
//             } else if (provider.notifications.isEmpty) {
//               return const Center(child: Text('No notifications found.'));
//             }
//
//             return ListView.builder(
//               itemCount: provider.notifications.length,
//               itemBuilder: (context, index) {
//                 final notification = provider.notifications[index];
//                 return Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Container(
//                     padding: const EdgeInsets.all(8),
//                     width: double.infinity,
//                     decoration: BoxDecoration(
//                       color: whiteF4F4,
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: ListTile(
//                       title: Text(
//                         "${notification['NAME'] ?? ''} Reorder Alert",
//                         style: GoogleFonts.poppins(
//                             fontWeight: FontWeight.bold, fontSize: 16),
//                       ),
//                       subtitle: Text(
//                         '${notification['NAME'] ?? 'No Name'} inventory has reached the minimum reorder threshold. Consider placing a new order to maintain adequate stock levels and avoid potential stock outs.',
//                         style: GoogleFonts.poppins(
//                             fontWeight: FontWeight.w400, fontSize: 14),
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             );
//           },
//         ),
//       ),
//     );
//   }
// }


import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/myColors.dart';
import '../../Controllers/StoreManagerNotificationController.dart';

class StoreManagerNotificationScreen extends StatefulWidget {
  const StoreManagerNotificationScreen({super.key});

  @override
  State<StoreManagerNotificationScreen> createState() =>
      _StoreManagerNotificationScreenState();
}

class _StoreManagerNotificationScreenState
    extends State<StoreManagerNotificationScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      final p = context.read<StoreManagerNotificationProvider>();
      await p.fetchNotifications();
      await p.fetchAdminNotifications();
    });
  }

  String formatDateTime(dynamic timestamp) {
    try {
      DateTime dateTime;
      if (timestamp is Timestamp) {
        dateTime = timestamp.toDate();
      } else if (timestamp is DateTime) {
        dateTime = timestamp;
      } else {
        return '';
      }

      String date = DateFormat('dd/MM/yy').format(dateTime);
      String time = DateFormat('h:mm a').format(dateTime);
      return '$date $time';
    } catch (e) {
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        decoration: BoxDecoration(
          border: Border.all(color: greyEBEB),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Consumer<StoreManagerNotificationProvider>(
          builder: (context, provider, child) {
            if (provider.isLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (provider.error != null) {
              return Center(child: Text('Error: ${provider.error}'));
            } else if (provider.allNotifications.isEmpty) {
              return const Center(child: Text('No notifications found.'));
            }

            return ListView.builder(
              itemCount: provider.allNotifications.length,
              itemBuilder: (context, index) {
                final notification = provider.allNotifications[index];

                if (notification['type'] == 'stock') {

                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: whiteF4F4,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        title: Text(
                          "${notification['NAME'] ?? ''} Reorder Alert",
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        subtitle: Column(
                          children: [
                            Text(
                              '${notification['NAME'] ?? 'No Name'} inventory has reached the minimum reorder threshold. Consider placing a new order to maintain adequate stock levels and avoid potential stock outs.',
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w400, fontSize: 14),
                            ),
                            SizedBox(height: 8),
                            Align(
                              alignment: Alignment.bottomLeft,
                              child: Text(
                                formatDateTime(notification['NOTIFICATION_ADDED_TIME']),
                                style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12,
                                    color: Colors.grey[600]),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                } else {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: whiteF4F4,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        title: Text(
                          notification['NOTIFICATION_TITLE'] ?? 'Admin Notification',
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              notification['NOTIFICATION_DESCRIPTION'] ?? '',
                              style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w400, fontSize: 14),
                            ),
                            SizedBox(height: 8),
                            Align(
                              alignment: Alignment.bottomLeft,
                              child: Text(
                                formatDateTime(notification['NOTIFICATION_ADDED_TIME']),
                                style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12,
                                    color: Colors.grey[600]),
                              ),
                            ),
                          ],
                        ),

                      ),
                    ),
                  );
                }
              },
            );
          },
        ),
      ),
    );
  }
}


class NotificationBadgeStoreManager extends StatelessWidget {
  const NotificationBadgeStoreManager({super.key});
  @override
  Widget build(BuildContext context) {
    return StreamBuilder<int>(
      stream: StoreManagerNotificationProvider()
          .listenNotificationCount()
          .asStream()
          .asyncExpand((s) => s),
      builder: (context, snapshot) {
        final count = snapshot.data ?? 0;
        if (count == 0) return const SizedBox.shrink();
        return Container(
          padding: const EdgeInsets.all(4),
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.red,
          ),

          child: Text(
            "$count",
            style: const TextStyle(color: Colors.white, fontSize: 8),
          ),
        );
      },
    );
  }
}
