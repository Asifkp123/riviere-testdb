import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales Manager (web)/controllers/salesManagerWebProvider.dart';
import 'package:riviere/Modules/Sales Manager (web)/views/focRequestsWebScreen.dart';
import 'package:riviere/Modules/Sales Manager (web)/views/discountPriceWebScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreenForSalesManagerWeb extends StatefulWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String addedRegion;
  final String regionId;

  const HomeScreenForSalesManagerWeb({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedRegion,
    required this.regionId,
  });

  @override
  State<HomeScreenForSalesManagerWeb> createState() =>
      _HomeScreenForSalesManagerWebState();
}

class _HomeScreenForSalesManagerWebState
    extends State<HomeScreenForSalesManagerWeb> {
  Future<void> _refreshData() async {
    try {
      final webPro =
          Provider.of<SalesManagerWebProvider>(context, listen: false);

      await webPro.fetchHomePendingCounts(widget.regionId, widget.addedRegion);
    } catch (e) {
      debugPrint("Web Dashboard Refresh Error: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _refreshData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDesktop = width > 800;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Row(
          children: [
            Image.asset('assets/rivier_new.png',
                height: 40,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.water_drop, color: Color(0xFF2C4BA6))),
            const SizedBox(width: 12),
            Text(
              "Riviere Sales Portal",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 18,
                color: const Color(0xFF1E293B),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Color(0xFF64748B)),
            onPressed: _refreshData,
            tooltip: "Refresh dashboard data",
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: const Color(0xFFE2E8F0),
                  child: Text(
                    widget.addedByName.isNotEmpty
                        ? widget.addedByName[0].toUpperCase()
                        : 'U',
                    style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF2C4BA6)),
                  ),
                ),
                if (isDesktop) ...[
                  const SizedBox(width: 8),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.addedByName,
                        style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF334155)),
                      ),
                      Text(
                        "Sales Manager",
                        style: GoogleFonts.poppins(
                            fontSize: 11, color: const Color(0xFF64748B)),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.logout, color: Color(0xFFEF4444)),
            onPressed: () async {
              final bool? confirm = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  backgroundColor: Colors.white,
                  title: Text("Logout",
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                  content: Text(
                      "Are you sure you want to log out of the Sales Manager Portal?",
                      style: GoogleFonts.poppins()),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: const Text("Cancel")),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFEF4444)),
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text("Log Out",
                          style: TextStyle(color: Colors.white)),
                    ),
                  ],
                ),
              );
              if (confirm == true) {
                final prefs = await SharedPreferences.getInstance();
                await prefs.clear();
                if (context.mounted) {
                  Navigator.of(context)
                      .pushNamedAndRemoveUntil('/', (route) => false);
                }
              }
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Header
            Text(
              "Welcome Back, ${widget.addedByName}!",
              style: GoogleFonts.poppins(
                fontSize: isDesktop ? 28 : 22,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              "Region: ${widget.addedRegion} (ID: ${widget.regionId}) | Manager Portal overview and approvals.",
              style: GoogleFonts.poppins(
                fontSize: 14,
                color: const Color(0xFF64748B),
              ),
            ),
            const SizedBox(height: 32),

            // Live Metrics Overview Row
            Consumer<SalesManagerWebProvider>(
              builder: (context, webPro, _) {
                return GridView.count(
                  crossAxisCount: isDesktop ? 2 : 1,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: isDesktop ? 2.8 : 1.5,
                  children: [
                    _buildMetricCard(
                      title: "Pending FOC Requests",
                      value: webPro.pendingFocCount.toString(),
                      icon: Icons.card_giftcard,
                      color: const Color(0xFF3B82F6),
                      bgColor: const Color(0xFFEFF6FF),
                    ),
                    _buildMetricCard(
                      title: "Pending Price Discounts",
                      value: webPro.pendingDiscountCount.toString(),
                      icon: Icons.local_offer,
                      color: const Color(0xFFF59E0B),
                      bgColor: const Color(0xFFFEF3C7),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 40),

            // Navigation Options Header
            Text(
              "Approvals & Operations",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 16),

            // Responsive Operation Cards Grid
            isDesktop
                ? Row(
                    children: [
                      Expanded(
                        child: _buildOperationCard(
                          title: "FOC Requests Panel",
                          subtitle:
                              "Approve or reject Free-of-Cost water gallon and pet bottle requests from executives.",
                          icon: Icons.card_giftcard,
                          color: const Color(0xFF2C4BA6),
                          onPressed: () {
                            callNext(
                              FocRequestsWebScreen(
                                addedById: widget.addedById,
                                addedByName: widget.addedByName,
                                addedByPhone: widget.addedByPhone,
                                addedRegion: widget.addedRegion,
                                addedRegionId: widget.regionId,
                              ),
                              context,
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: _buildOperationCard(
                          title: "Discount Price Panel",
                          subtitle:
                              "Review, edit, and approve custom water price and pet bottle price discount requests.",
                          icon: Icons.local_offer_outlined,
                          color: const Color(0xFF10B981),
                          onPressed: () {
                            callNext(
                              DiscountPriceWebScreen(
                                regionId: widget.regionId,
                                addedRegion: widget.addedRegion,
                                addedById: widget.addedById,
                              ),
                              context,
                            );
                          },
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      _buildOperationCard(
                        title: "FOC Requests Panel",
                        subtitle:
                            "Approve or reject Free-of-Cost water requests.",
                        icon: Icons.card_giftcard,
                        color: const Color(0xFF2C4BA6),
                        onPressed: () {
                          callNext(
                            FocRequestsWebScreen(
                              addedById: widget.addedById,
                              addedByName: widget.addedByName,
                              addedByPhone: widget.addedByPhone,
                              addedRegion: widget.addedRegion,
                              addedRegionId: widget.regionId,
                            ),
                            context,
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      _buildOperationCard(
                        title: "Discount Price Panel",
                        subtitle:
                            "Review and approve custom price discount requests.",
                        icon: Icons.local_offer_outlined,
                        color: const Color(0xFF10B981),
                        onPressed: () {
                          callNext(
                            DiscountPriceWebScreen(
                              regionId: widget.regionId,
                              addedRegion: widget.addedRegion,
                              addedById: widget.addedById,
                            ),
                            context,
                          );
                        },
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    required Color bgColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            spreadRadius: 1,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: bgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  value,
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF1E293B),
                  ),
                ),
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF64748B),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOperationCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            spreadRadius: 1,
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(icon, color: color, size: 28),
                    ),
                    const Icon(Icons.arrow_forward_rounded,
                        color: Color(0xFF94A3B8)),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1E293B),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: const Color(0xFF64748B),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
