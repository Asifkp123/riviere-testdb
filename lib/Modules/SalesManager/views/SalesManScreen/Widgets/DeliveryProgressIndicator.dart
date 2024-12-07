import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';

class DeliveryProgressIndicator extends StatelessWidget {
  final int deliveredCount;
  final int cancelledCount;
  final int pendingCount;

  const DeliveryProgressIndicator({
    Key? key,
    required this.deliveredCount,
    required this.cancelledCount,
    required this.pendingCount,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Calculate total items
    final totalItems = deliveredCount + cancelledCount + pendingCount;

    // Calculate percentages
    final deliveredPercentage =
        totalItems > 0 ? deliveredCount / totalItems : 0.0;
    final cancelledPercentage =
        totalItems > 0 ? cancelledCount / totalItems : 0.0;
    final pendingPercentage = totalItems > 0 ? pendingCount / totalItems : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            // Delivered items (green)
            ClipRRect(
              // borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: deliveredPercentage,
                backgroundColor: Colors.transparent,
                valueColor: AlwaysStoppedAnimation<Color>(greenC759),
                minHeight: 23,
              ),
            ),
            // Cancelled items (red)
            ClipRRect(
              // borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: cancelledPercentage,
                backgroundColor: Colors.transparent,
                valueColor: AlwaysStoppedAnimation<Color>(red3B30),
                minHeight: 23,
                semanticsLabel: 'Cancelled items',
              ),
            ),
            // Pending items (yellow)
            ClipRRect(
              // borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: pendingPercentage,
                backgroundColor: Colors.transparent,
                valueColor: AlwaysStoppedAnimation<Color>(blueADE6),
                minHeight: 23,
                semanticsLabel: 'Pending items',
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        // Optional: Text summary of counts
      ],
    );
  }
}

// Example usage
class ExampleUsage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: DeliveryProgressIndicator(
          deliveredCount: 50,
          cancelledCount: 10,
          pendingCount: 40,
        ),
      ),
    );
  }
}
