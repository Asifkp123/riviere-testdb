


import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Store%20Operator/modals/class.dart';
import '../../controllers/salesManProvider.dart';

class SalesmanCouponListingPage extends StatefulWidget {
  final String salesmanId;
  final String salesmanName;

  const SalesmanCouponListingPage({
    super.key,
    required this.salesmanId,
    required this.salesmanName,
  });

  @override
  State<SalesmanCouponListingPage> createState() =>
      _SalesmanCouponListingPageState();
}

class _SalesmanCouponListingPageState extends State<SalesmanCouponListingPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Coupon Transfers'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Consumer<SalesManProvider>(
        builder: (context, provider, child) {
          return Column(
            children: [
              // Tabs Section
              _buildTabBar(provider),

              // Content Section
              Expanded(
                child: _buildTabContent(provider),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTabBar(SalesManProvider provider) {
    return Container(
      padding: EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: _buildTabButton(
              'Pending',
              provider.selectedSalesmanCouponTab == 'Pending',
                  () {
                provider.setSelectedSalesmanCouponTab('Pending');
                provider.getSalesmanPendingCoupons(widget.salesmanId);
              },
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: _buildTabButton(
              'Approved',
              provider.selectedSalesmanCouponTab == 'Approved',
                  () {
                provider.setSelectedSalesmanCouponTab('Approved');
                provider.getSalesmanApprovedCoupons(widget.salesmanId);
              },
            ),
          ),
          SizedBox(width: 10),
          Expanded(
            child: _buildTabButton(
              'Rejected',
              provider.selectedSalesmanCouponTab == 'Rejected',
                  () {
                provider.setSelectedSalesmanCouponTab('Rejected');
                provider.getSalesmanRejectedCoupons(widget.salesmanId);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton(String title, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFF3F9DFF) : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Color(0xFF3F9DFF) : Colors.grey.shade300,
          ),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTabContent(SalesManProvider provider) {
    if (provider.selectedSalesmanCouponTab == 'Pending') {
      return _buildPendingList(provider);
    } else if (provider.selectedSalesmanCouponTab == 'Approved') {
      return _buildApprovedList(provider);
    } else {
      return _buildRejectedList(provider);
    }
  }

  Widget _buildPendingList(SalesManProvider provider) {
    if (provider.isLoadingSalesmanCouponPending) {
      return Center(child: CircularProgressIndicator());
    }

    if (provider.salesmanCouponPendingList.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inbox_outlined, size: 80, color: Colors.grey),
            SizedBox(height: 16),
            Text('No pending coupon transfers', style: TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: provider.salesmanCouponPendingList.length,
      itemBuilder: (context, index) {
        final transfer = provider.salesmanCouponPendingList[index];
        return _buildTransferCard(transfer, provider, isPending: true);
      },
    );
  }

  Widget _buildApprovedList(SalesManProvider provider) {
    if (provider.isLoadingSalesmanCouponApproved) {
      return Center(child: CircularProgressIndicator());
    }

    if (provider.salesmanCouponApprovedList.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle_outline, size: 80, color: Colors.grey),
            SizedBox(height: 16),
            Text('No approved transfers', style: TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: provider.salesmanCouponApprovedList.length,
      itemBuilder: (context, index) {
        final transfer = provider.salesmanCouponApprovedList[index];
        return _buildTransferCard(transfer, provider, isPending: false);
      },
    );
  }

  Widget _buildRejectedList(SalesManProvider provider) {
    if (provider.isLoadingSalesmanCouponRejected) {
      return Center(child: CircularProgressIndicator());
    }

    if (provider.salesmanCouponRejectedList.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cancel_outlined, size: 80, color: Colors.grey),
            SizedBox(height: 16),
            Text('No rejected transfers', style: TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: provider.salesmanCouponRejectedList.length,
      itemBuilder: (context, index) {
        final transfer = provider.salesmanCouponRejectedList[index];
        return _buildTransferCard(transfer, provider, isPending: false);
      },
    );
  }

  Widget _buildTransferCard(
      TransferModel transfer,
      SalesManProvider provider, {
        required bool isPending,
      }) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'From Cashier',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      transfer.transferToCashierName ?? 'Unknown',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                _buildStatusBadge(transfer.transferStatus ?? 'Pending'),
              ],
            ),
          ),

          // Coupons List
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Coupons',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 12),
                ...((transfer.coupons as List?) ?? []).map((coupon) {
                  return Container(
                    margin: EdgeInsets.only(bottom: 8),
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                coupon['couponName'] ?? '',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Serial: ${coupon['serialNumber'] ?? 'N/A'}',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.green.shade100,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${coupon['quantity']}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.green.shade700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ],
            ),
          ),

          // Action Buttons (Only for Pending)
          if (isPending)
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: Colors.grey.shade200),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        provider.rejectSalesmanCouponTransfer(
                          context,
                          transfer,
                          widget.salesmanId,
                        );
                      },
                      icon: Icon(Icons.close, size: 18),
                      label: Text('Reject'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        provider.approveSalesmanCouponTransfer(
                          context,
                          transfer,
                          widget.salesmanId,
                        );
                      },
                      icon: Icon(Icons.check, size: 18),
                      label: Text('Approve'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // Date Info
          Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _formatDate(transfer.addedDate),
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                Text(
                  provider.formatTime(transfer.addedDate),
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color bgColor;
    Color textColor;
    IconData icon;

    switch (status) {
      case 'Approved':
        bgColor = Colors.green.shade100;
        textColor = Colors.green.shade700;
        icon = Icons.check_circle;
        break;
      case 'Rejected':
        bgColor = Colors.red.shade100;
        textColor = Colors.red.shade700;
        icon = Icons.cancel;
        break;
      default:
        bgColor = Colors.orange.shade100;
        textColor = Colors.orange.shade700;
        icon = Icons.pending;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: textColor),
          SizedBox(width: 4),
          Text(
            status,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(dynamic timestamp) {
    if (timestamp is Timestamp) {
      DateTime date = timestamp.toDate();
      return DateFormat('MMM dd, yyyy').format(date);
    }
    return 'No Date';
  }
}