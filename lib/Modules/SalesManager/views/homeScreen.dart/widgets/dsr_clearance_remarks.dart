import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';

class DsrClearanceRemarks extends StatefulWidget {
  final String customerId;
  DsrClearanceRemarks({super.key, required this.customerId});

  @override
  State<DsrClearanceRemarks> createState() => _DsrClearanceRemarksState();
}

class _DsrClearanceRemarksState extends State<DsrClearanceRemarks> {

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SalesManagerHomeScreenProvider>().fetchDsrRemarks(widget.customerId);
    });
  }
  // final List<Map<String, dynamic>> dummyRemarks = [
  //   {
  //     'type': 'Executive',
  //     'date': '13 Mar 2026, 10:30 AM',
  //     'personType': 'SinS',
  //     'remark': 'Pending clearance from finance due to missing documents.',
  //   },
  //   {
  //     'type': 'Salesman',
  //     'date': '12 Mar 2026, 04:15 PM',
  //     'personType': 'Asif',
  //     'remark': 'Could not complete delivery as 5 units were short in the invoice.',
  //   },
  //   {
  //     'type': 'Driver',
  //     'date': '11 Mar 2026, 09:00 AM',
  //     'personType': 'Ashiq',
  //     'remark': 'Delayed by 2 hours due to flat tire on the highway.',
  //   },
  // ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        fontSize: 16,
        fontWeight: wt600,
        title: 'Remarks',
        backgroundColor: whiteFFFF,
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: MediaQuery.of(context).size.height / 11,
      ),
      body: Consumer<SalesManagerHomeScreenProvider>(
        builder: (context, provider, child) {
          if (provider.isDsrRemarksLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.dsrRemarksList.isEmpty) {
            return const Center(child: Text("No remarks found"));
          }
          return ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: provider.dsrRemarksList.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final item = provider.dsrRemarksList[index];
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: whiteFFFF,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        item.cancelledUserDesignation,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: wt600,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                    Text(
                      item.cancelledDate != null
                          ? DateFormat('dd MMM yyyy, hh:mm a').format(item.cancelledDate!)
                          : '',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: wt400,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.person, size: 16, color: Colors.grey),
                    const SizedBox(width: 6),
                    Text(
                      item.cancelledUser,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: wt500,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  item.remarks,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: wt400,
                    color: Colors.black87,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          );
        },
      );
    },
      ),
    );
  }
}
