import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../../../Salesman/controllers/ServiceRequestControllers.dart';
import '../../Model/OutsideCoolerModel.dart';

class OutsideCoolerRequestPage extends StatefulWidget {
  const OutsideCoolerRequestPage({super.key});

  @override
  State<OutsideCoolerRequestPage> createState() =>
      _OutsideCoolerRequestPageState();
}

class _OutsideCoolerRequestPageState extends State<OutsideCoolerRequestPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider =
      context.read<Servicerequestcontrollers>();
      provider.fetchPending();
      provider.fetchApproved();
      provider.fetchRejected();
    });

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        final provider =
        context.read<Servicerequestcontrollers>();
        if (_tabController.index == 0) provider.fetchPending();
        if (_tabController.index == 1) provider.fetchApproved();
        if (_tabController.index == 2) provider.fetchRejected();
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  DateTime _selectedDate = DateTime.now();

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF3F9D8E),
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Widget _buildDateFilterHeader(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: () => _selectDate(context),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Container(
          width: width / 2.6,
          padding: const EdgeInsets.symmetric(vertical: 10),
          margin: const EdgeInsets.only(left: 15, right: 15, top: 12, bottom: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.black12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                DateFormat('E,dd MMM').format(_selectedDate),
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.calendar_month,
                color: Color(0xFF545454),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new,
              color: Colors.black, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Outside Cooler Requests',
          style: GoogleFonts.poppins(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelStyle: GoogleFonts.poppins(
              fontSize: 12, fontWeight: FontWeight.w600),
          unselectedLabelStyle: GoogleFonts.poppins(
              fontSize: 12, fontWeight: FontWeight.w400),
          labelColor: const Color(0xFF3F9D8E),
          unselectedLabelColor: const Color(0xFF545454),
          indicatorColor: const Color(0xFF3F9D8E),
          indicatorWeight: 3,
          tabs: const [
            Tab(text: 'Pending'),
            Tab(text: 'Approved'),
            Tab(text: 'Rejected'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _PendingTab(
            selectedDate: _selectedDate,
            dateFilterHeader: _buildDateFilterHeader(context),
          ),
          _ApprovedTab(
            selectedDate: _selectedDate,
            dateFilterHeader: _buildDateFilterHeader(context),
          ),
          _RejectedTab(
            selectedDate: _selectedDate,
            dateFilterHeader: _buildDateFilterHeader(context),
          ),
        ],
      ),
    );
  }
}

// ── Pending Tab ────────────────────────────────────────────────
class _PendingTab extends StatelessWidget {
  final DateTime selectedDate;
  final Widget dateFilterHeader;

  const _PendingTab({
    required this.selectedDate,
    required this.dateFilterHeader,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<Servicerequestcontrollers>(
      builder: (context, provider, child) {
        if (provider.isLoadingPending) {
          return const Center(
              child: CircularProgressIndicator(color: Color(0xFF3F9D8E)));
        }

        final filteredList = provider.pendingList.where((item) {
          return item.createdAt.year == selectedDate.year &&
              item.createdAt.month == selectedDate.month &&
              item.createdAt.day == selectedDate.day;
        }).toList();

        return Column(
          children: [
            dateFilterHeader,
            Expanded(
              child: filteredList.isEmpty
                  ? const _EmptyState(message: 'No pending requests')
                  : ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: filteredList.length,
                      itemBuilder: (context, index) {
                        final item = filteredList[index];
                        return _OutsideCoolerCard(
                          request: item,
                          showActions: true,
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}

// ── Approved Tab ───────────────────────────────────────────────
class _ApprovedTab extends StatelessWidget {
  final DateTime selectedDate;
  final Widget dateFilterHeader;

  const _ApprovedTab({
    required this.selectedDate,
    required this.dateFilterHeader,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<Servicerequestcontrollers>(
      builder: (context, provider, child) {
        if (provider.isLoadingApproved) {
          return const Center(
              child: CircularProgressIndicator(color: Color(0xFF3F9D8E)));
        }

        final filteredList = provider.approvedList.where((item) {
          return item.createdAt.year == selectedDate.year &&
              item.createdAt.month == selectedDate.month &&
              item.createdAt.day == selectedDate.day;
        }).toList();

        return Column(
          children: [
            dateFilterHeader,
            Expanded(
              child: filteredList.isEmpty
                  ? const _EmptyState(message: 'No approved requests')
                  : ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: filteredList.length,
                      itemBuilder: (context, index) {
                        final item = filteredList[index];
                        return _OutsideCoolerCard(
                          request: item,
                          showActions: false,
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}

// ── Rejected Tab ───────────────────────────────────────────────
class _RejectedTab extends StatelessWidget {
  final DateTime selectedDate;
  final Widget dateFilterHeader;

  const _RejectedTab({
    required this.selectedDate,
    required this.dateFilterHeader,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<Servicerequestcontrollers>(
      builder: (context, provider, child) {
        if (provider.isLoadingRejected) {
          return const Center(
              child: CircularProgressIndicator(color: Color(0xFF3F9D8E)));
        }

        final filteredList = provider.rejectedList.where((item) {
          return item.createdAt.year == selectedDate.year &&
              item.createdAt.month == selectedDate.month &&
              item.createdAt.day == selectedDate.day;
        }).toList();

        return Column(
          children: [
            dateFilterHeader,
            Expanded(
              child: filteredList.isEmpty
                  ? const _EmptyState(message: 'No rejected requests')
                  : ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: filteredList.length,
                      itemBuilder: (context, index) {
                        final item = filteredList[index];
                        return _OutsideCoolerCard(
                          request: item,
                          showActions: false,
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}

// ── Card Widget ────────────────────────────────────────────────
class _OutsideCoolerCard extends StatelessWidget {
  final OutsideCoolerRequestModel request;
  final bool showActions;

  const _OutsideCoolerCard({
    required this.request,
    required this.showActions,
  });

  String _formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy  hh:mm a').format(date);
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Approved':
        return const Color(0xFF27AE60);
      case 'Rejected':
        return const Color(0xFFE74C3C);
      default:
        return const Color(0xFFF39C12);
    }
  }

  Color _statusBg(String status) {
    switch (status) {
      case 'Approved':
        return const Color(0xFFEAF9F0);
      case 'Rejected':
        return const Color(0xFFFDECEC);
      default:
        return const Color(0xFFFFF4E0);
    }
  }

  void _showConfirmDialog(
      BuildContext context, String action, String serviceRequestId) {
    final provider = context.read<Servicerequestcontrollers>();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: Colors.white,
        shape:
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          '$action Request',
          style: GoogleFonts.poppins(
              fontSize: 15, fontWeight: FontWeight.w600),
        ),
        content: Text(
          'Are you sure you want to $action this request?',
          style: GoogleFonts.poppins(fontSize: 13, color: Colors.black54),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel',
                style: GoogleFonts.poppins(color: Colors.black54)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              if (action == 'Approve') {
                provider.approveRequest(serviceRequestId);
              } else {
                provider.rejectRequest(serviceRequestId);
              }
            },
            child: Text(
              action,
              style: GoogleFonts.poppins(
                color: action == 'Approve'
                    ? const Color(0xFF27AE60)
                    : const Color(0xFFE74C3C),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.12),
            blurRadius: 8,
            spreadRadius: 1,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Top Row: image + details ──
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: request.image.isNotEmpty
                      ? Image.network(
                    request.image,
                    width: 90,
                    height: 90,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        _PlaceholderImage(),
                  )
                      : _PlaceholderImage(),
                ),
                const SizedBox(width: 12),
                // Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              request.customerName,
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          // Status badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: _statusBg(
                                  request.outSideCoolerStatus),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              request.outSideCoolerStatus,
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: _statusColor(
                                    request.outSideCoolerStatus),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        request.customerPhone,
                        style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: const Color(0xFF5A5A5A)),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        request.buildingName,
                        style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: const Color(0xFF5A5A5A)),
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        request.complaintTitle,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF8ED08E),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        _formatDate(request.createdAt),
                        style: GoogleFonts.poppins(
                            fontSize: 11,
                            color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ── Complaint brief ──
          if (request.complaintBrief.isNotEmpty)
            Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 12),
              child: Text(
                request.complaintBrief,
                style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: const Color(0xFF545454)),
              ),
            ),

          const SizedBox(height: 8),

          // ── Floor / Route / Room chips ──
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                _Chip(icon: Icons.layers, label: request.floor),
                const SizedBox(width: 6),
                _Chip(
                    icon: Icons.route,
                    label: request.routeNumber),
                const SizedBox(width: 6),
                _Chip(
                    icon: Icons.meeting_room,
                    label: request.roomNumber),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // ── Action Buttons (Pending only) ──
          if (showActions)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => _showConfirmDialog(
                          context, 'Reject', request.serviceRequestId),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                            color: Color(0xFFE74C3C)),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        padding:
                        const EdgeInsets.symmetric(vertical: 10),
                      ),
                      child: Text(
                        'Reject',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFFE74C3C),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => _showConfirmDialog(
                          context, 'Approve', request.serviceRequestId),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF3F9D8E),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        padding:
                        const EdgeInsets.symmetric(vertical: 10),
                        elevation: 0,
                      ),
                      child: Text(
                        'Approve',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

          if (!showActions) const SizedBox(height: 12),
        ],
      ),
    );
  }
}

// ── Small Chip ─────────────────────────────────────────────────
class _Chip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _Chip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF4F5F4),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: Colors.black54),
          const SizedBox(width: 4),
          Text(
            label,
            style: GoogleFonts.poppins(
                fontSize: 11, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

// ── Placeholder Image ──────────────────────────────────────────
class _PlaceholderImage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      height: 90,
      color: const Color(0xFFF0F0F0),
      child: const Icon(Icons.ac_unit, color: Colors.grey, size: 32),
    );
  }
}

// ── Empty State ────────────────────────────────────────────────
class _EmptyState extends StatelessWidget {
  final String message;

  const _EmptyState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.inbox_outlined, size: 48, color: Colors.grey),
          const SizedBox(height: 12),
          Text(
            message,
            style: GoogleFonts.poppins(
                fontSize: 14, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}