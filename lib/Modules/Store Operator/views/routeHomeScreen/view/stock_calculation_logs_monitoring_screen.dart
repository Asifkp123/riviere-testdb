import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class StockCalculationLogsMonitoringScreen extends StatefulWidget {
  final String regionId;
  const StockCalculationLogsMonitoringScreen({super.key, required this.regionId});

  @override
  State<StockCalculationLogsMonitoringScreen> createState() => _StockCalculationLogsMonitoringScreenState();
}

class _StockCalculationLogsMonitoringScreenState extends State<StockCalculationLogsMonitoringScreen> {
  String _selectedStatus = "All";
  String _selectedRoute = "";
  String _selectedStaff = "";
  String _selectedRegion = "";

  final TextEditingController _routeController = TextEditingController();
  final TextEditingController _staffController = TextEditingController();
  final TextEditingController _regionController = TextEditingController();
  
  late Stream<QuerySnapshot> _logsStream;

  @override
  void initState() {
    super.initState();
    _selectedRegion = widget.regionId;
    _regionController.text = widget.regionId;
    _logsStream = _buildQuery().snapshots();
  }

  @override
  void dispose() {
    _routeController.dispose();
    _staffController.dispose();
    _regionController.dispose();
    super.dispose();
  }

  void _clearFilters() {
    setState(() {
      _selectedStatus = "All";
      _selectedRoute = "";
      _selectedStaff = "";
      _selectedRegion = widget.regionId;
      
      _routeController.clear();
      _staffController.clear();
      _regionController.text = widget.regionId;
    });
  }

  Query _buildQuery() {
    return FirebaseFirestore.instance
        .collection("STOCK_CALCULATION_LOGS")
        .orderBy("TIMESTAMP", descending: true)
        .limit(50);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: Text(
          "Stock Recalculation Logs",
          style: GoogleFonts.poppins(
            color: const Color(0xFF2C3F9D),
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF2C3F9D), size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded, color: Color(0xFF2C3F9D)),
            onPressed: () => setState(() {}),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildFilterPanel(),
          Expanded(child: _buildLogsList()),
        ],
      ),
    );
  }

  Widget _buildFilterPanel() {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Column(
        children: [
          // Status Buttons
          Row(
            children: [
              _buildStatusChip("All", Colors.blue),
              const SizedBox(width: 8),
              _buildStatusChip("SUCCESS", Colors.green),
              const SizedBox(width: 8),
              _buildStatusChip("FAILED", Colors.red),
            ],
          ),
          const SizedBox(height: 12),
          // Input Filters (Route, Staff, Region)
          Row(
            children: [
              Expanded(
                child: _buildInputField(
                  controller: _routeController,
                  hint: "Route Number",
                  icon: Icons.alt_route_rounded,
                  onChanged: (val) => setState(() => _selectedRoute = val),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildInputField(
                  controller: _staffController,
                  hint: "Staff ID",
                  icon: Icons.person_search_rounded,
                  onChanged: (val) => setState(() => _selectedStaff = val),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _buildInputField(
                  controller: _regionController,
                  hint: "Region ID",
                  icon: Icons.map_rounded,
                  onChanged: (val) => setState(() => _selectedRegion = val),
                ),
              ),
              const SizedBox(width: 10),
              GestureDetector(
                onTap: _clearFilters,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                  decoration: BoxDecoration(
                    color: const Color(0xFFECEEF8),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.clear_all_rounded, size: 16, color: Color(0xFF2C3F9D)),
                      const SizedBox(width: 4),
                      Text(
                        "Clear",
                        style: GoogleFonts.poppins(
                          color: const Color(0xFF2C3F9D),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _buildStatusChip(String label, Color color) {
    bool isSelected = _selectedStatus == label;
    return GestureDetector(
      onTap: () => setState(() => _selectedStatus = label),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.12) : const Color(0xFFF3F4F6),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? color : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            color: isSelected ? color : Colors.grey.shade700,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            fontSize: 11,
          ),
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required Function(String) onChanged,
  }) {
    return Container(
      height: 42,
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        controller: controller,
        style: GoogleFonts.poppins(fontSize: 12),
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: Icon(icon, size: 16, color: Colors.grey.shade600),
          hintStyle: GoogleFonts.poppins(fontSize: 12, color: Colors.grey.shade500),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 10),
        ),
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildLogsList() {
    return StreamBuilder<QuerySnapshot>(
      stream: _logsStream,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          print("Firestore query error: ${snapshot.error}");
          return Center(child: Text("Error fetching logs: ${snapshot.error}"));
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CupertinoActivityIndicator());
        }
        if (snapshot.data == null || snapshot.data!.docs.isEmpty) {
          return _buildEmptyState();
        }

        // Apply local filtering for status, route, staff, and region (prevents composite index requirements)
        final docs = snapshot.data!.docs.where((doc) {
          final data = doc.data() as Map<String, dynamic>;
          final params = data["PARAMS"] as Map<String, dynamic>?;

          // Status filter
          if (_selectedStatus != "All") {
            final status = (data["STATUS"] ?? "").toString();
            if (status != _selectedStatus) {
              return false;
            }
          }

          // Route number filter
          if (_selectedRoute.isNotEmpty) {
            final routeNum = (data["ROUTE_NUMBER"] ?? params?["routeNumber"] ?? "").toString().toLowerCase();
            final trRouteNum = (params?["transferToRouteNumber"] ?? "").toString().toLowerCase();
            final searchRoute = _selectedRoute.toLowerCase();
            if (!routeNum.contains(searchRoute) && !trRouteNum.contains(searchRoute)) {
              return false;
            }
          }

          // Staff ID filter
          if (_selectedStaff.isNotEmpty) {
            final staffId = (data["STAFF_ID"] ?? data["USER_ID"] ?? "").toString().toLowerCase();
            final searchStaff = _selectedStaff.toLowerCase();
            if (!staffId.contains(searchStaff)) {
              return false;
            }
          }

          // Region ID filter
          if (_selectedRegion.isNotEmpty) {
            final regionId = (data["REGION_ID"] ?? params?["regionId"] ?? "").toString().toLowerCase();
            final searchRegion = _selectedRegion.toLowerCase();
            if (!regionId.contains(searchRegion)) {
              return false;
            }
          }

          return true;
        }).toList();

        if (docs.isEmpty) {
          return _buildEmptyState();
        }

        return ListView.builder(
          itemCount: docs.length,
          padding: const EdgeInsets.all(12),
          itemBuilder: (context, index) {
            final data = docs[index].data() as Map<String, dynamic>;
            return _buildLogCard(docs[index].id, data);
          },
        );
      },
    );
  }

  Widget _buildLogCard(String docId, Map<String, dynamic> data) {
    final status = data["STATUS"] ?? "UNKNOWN";
    final isSuccess = status == "SUCCESS";
    final timestampVal = data["TIMESTAMP"];
    DateTime parsedTime = DateTime.now();
    if (timestampVal is Timestamp) {
      parsedTime = timestampVal.toDate();
    } else if (timestampVal is String) {
      parsedTime = DateTime.tryParse(timestampVal) ?? DateTime.now();
    }

    final formattedDate = DateFormat("dd MMM yyyy, hh:mm a").format(parsedTime);
    final params = data["PARAMS"] as Map<String, dynamic>?;
    final routeNum = data["ROUTE_NUMBER"] ?? params?["routeNumber"] ?? params?["transferToRouteNumber"] ?? "N/A";
    final region = data["REGION_ID"] ?? params?["regionId"] ?? "N/A";
    final staff = data["STAFF_ID"] ?? data["USER_ID"] ?? "N/A";

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.04),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: isSuccess ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => _showLogDetailsDialog(data, formattedDate),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Header Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: isSuccess ? const Color(0xFFE8F5E9) : const Color(0xFFFFEBEE),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            isSuccess ? Icons.check_circle_rounded : Icons.cancel_rounded,
                            size: 14,
                            color: isSuccess ? Colors.green.shade700 : Colors.red.shade700,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            status,
                            style: GoogleFonts.poppins(
                              color: isSuccess ? Colors.green.shade800 : Colors.red.shade800,
                              fontWeight: FontWeight.w600,
                              fontSize: 10,
                            ),
                          )
                        ],
                      ),
                    ),
                    Text(
                      formattedDate,
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        color: Colors.grey.shade500,
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 12),
                // Details Grid
                Row(
                  children: [
                    _buildMetaItem("Route", "No. $routeNum", Icons.alt_route_rounded),
                    _buildMetaItem("Region", region.toString(), Icons.map_rounded),
                    _buildMetaItem("Staff", staff.toString(), Icons.person_rounded),
                  ],
                ),
                
                if (!isSuccess && data["ERROR_MESSAGE"] != null) ...[
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      data["ERROR_MESSAGE"].toString(),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        color: Colors.red.shade800,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  )
                ]
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMetaItem(String label, String value, IconData icon) {
    return Expanded(
      child: Row(
        children: [
          Icon(icon, size: 14, color: const Color(0xFF2C3F9D).withOpacity(0.6)),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontSize: 9.5,
                    color: Colors.grey.shade500,
                  ),
                ),
                Text(
                  value,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade800,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.assignment_turned_in_rounded, size: 55, color: Colors.grey.shade400),
          const SizedBox(height: 10),
          Text(
            "No matching logs found",
            style: GoogleFonts.poppins(
              color: Colors.grey.shade600,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            "Verify filters or refresh lists",
            style: GoogleFonts.poppins(
              color: Colors.grey.shade500,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  void _showLogDetailsDialog(Map<String, dynamic> data, String formattedDate) {
    final status = data["STATUS"] ?? "UNKNOWN";
    final isSuccess = status == "SUCCESS";
    final breakdown = data["BASIC_STOCK_BREAKDOWN"] as Map<String, dynamic>? ?? {};
    final result = data["CALCULATION_RESULT"] as Map<String, dynamic>? ?? {};

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          contentPadding: EdgeInsets.zero,
          content: Container(
            width: MediaQuery.of(context).size.width * 0.9,
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(context).size.height * 0.75,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: BoxDecoration(
                    color: isSuccess ? Colors.green.shade50 : Colors.red.shade50,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isSuccess ? "Calculation Successful" : "Calculation Failed",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              fontSize: 13.5,
                              color: isSuccess ? Colors.green.shade900 : Colors.red.shade900,
                            ),
                          ),
                          Text(
                            formattedDate,
                            style: GoogleFonts.poppins(fontSize: 10.5, color: Colors.grey.shade600),
                          ),
                        ],
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, size: 20),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
                // Scrollable Body
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!isSuccess && data["ERROR_MESSAGE"] != null) ...[
                          _buildSectionTitle("Error Traceback"),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.red.shade50,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  data["ERROR_MESSAGE"].toString(),
                                  style: GoogleFonts.poppins(
                                    color: Colors.red.shade900,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                if (data["STACK_TRACE"] != null) ...[
                                  const SizedBox(height: 6),
                                  Text(
                                    data["STACK_TRACE"].toString(),
                                    maxLines: 6,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.poppins(
                                      color: Colors.red.shade700,
                                      fontSize: 9,
                                    ),
                                  ),
                                ]
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],

                        // Final Stocks calculated
                        _buildSectionTitle("Final Recalculated Balances"),
                        Row(
                          children: [
                            _buildStockResultCard("FILLED STOCK", result["FILLED_FIVE_GALLON_STOCK"] ?? 0, Colors.blue),
                            const SizedBox(width: 10),
                            _buildStockResultCard("EMPTY STOCK", result["EMPTY_FIVE_GALLON_STOCK"] ?? 0, Colors.grey),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // Equations Breakdown
                        _buildSectionTitle("Products Daily Equation Trace"),
                        if (breakdown.isEmpty)
                          Text("No equation details recorded.", style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey))
                        else
                          ...breakdown.entries.map((entry) {
                            final name = entry.key;
                            final map = entry.value as Map<String, dynamic>;
                            return _buildEquationRow(name, map);
                          }).toList(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: const Color(0xFF2C3F9D),
        ),
      ),
    );
  }

  Widget _buildStockResultCard(String label, dynamic value, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.06),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withOpacity(0.12), width: 1.5),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey.shade600, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 4),
            Text(
              "$value",
              style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: color),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEquationRow(String name, Map<String, dynamic> equation) {
    final loaded = equation["LOADED"] ?? 0;
    final unloaded = equation["UNLOADED"] ?? 0;
    final sent = equation["SENT"] ?? 0;
    final damage = equation["DAMAGE"] ?? 0;
    final initial = equation["INITIAL_BALANCE"] ?? 0;

    String cleanName = name.replaceAll("_", " ");
    cleanName = cleanName.substring(0, 1).toUpperCase() + cleanName.substring(1);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            cleanName,
            style: GoogleFonts.poppins(fontSize: 11.5, fontWeight: FontWeight.w600, color: Colors.grey.shade800),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildMathTerm("Loaded", "+$loaded", Colors.green),
              _buildMathTerm("Unloaded", "-$unloaded", Colors.red.shade400),
              _buildMathTerm("Sent", "-$sent", Colors.orange),
              _buildMathTerm("Damage", "-$damage", Colors.purple.shade300),
              _buildMathTerm("Bal", "$initial", Colors.blue, isBold: true),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildMathTerm(String term, String value, Color color, {bool isBold = false}) {
    return Column(
      children: [
        Text(
          term,
          style: GoogleFonts.poppins(fontSize: 9, color: Colors.grey.shade500),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 11,
            color: color,
            fontWeight: isBold ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
