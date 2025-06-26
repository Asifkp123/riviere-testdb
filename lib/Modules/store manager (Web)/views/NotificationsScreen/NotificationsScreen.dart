import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/myColors.dart';
import '../../Controllers/StoreManagerNotificationController.dart';

class StoreManagerNotificationScreen extends StatelessWidget {
  const StoreManagerNotificationScreen({super.key});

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
            } else if (provider.notifications.isEmpty) {
              return const Center(child: Text('No notifications found.'));
            }

            return ListView.builder(
              itemCount: provider.notifications.length,
              itemBuilder: (context, index) {
                final notification = provider.notifications[index];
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
                      subtitle: Text(
                        '${notification['NAME'] ?? 'No Name'} inventory has reached the minimum reorder threshold. Consider placing a new order to maintain adequate stock levels and avoid potential stock outs.',
                        style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w400, fontSize: 14),
                      ),
                    ),
                  ),
                );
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
