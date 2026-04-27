import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../controllers/databaseFuctionsController.dart';


class DeleteReportPage extends StatelessWidget {
  const DeleteReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _DeleteReportBody();
  }
}

class _DeleteReportBody extends StatefulWidget {
  const _DeleteReportBody();

  @override
  State<_DeleteReportBody> createState() => _DeleteReportBodyState();
}

class _DeleteReportBodyState extends State<_DeleteReportBody> {
  final _scrollCtrl = ScrollController();
  final _hScrollCtrl = ScrollController();
  final _customerCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _addedByCtrl = TextEditingController();

  // UI filter state
  String _uiRouteNo = '';
  String _uiRouteLabel = '';
  String _uiRegionId = '';
  String _uiRegionName = '';
  DateTime? _uiDate;

  @override
  void initState() {
    super.initState();
    _scrollCtrl.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DatabaseFunctionProviders>().loadDropdowns();
    });
  }

  void _onScroll() {
    final p = context.read<DatabaseFunctionProviders>();
    if (_scrollCtrl.position.pixels >=
        _scrollCtrl.position.maxScrollExtent - 300 &&
        p.reportHasMore &&
        !p.isReportFetchingMore) {
      p.fetchMoreReport();
    }
  }

  @override
  void dispose() {
    _scrollCtrl.dispose();
    _hScrollCtrl.dispose();
    _customerCtrl.dispose();
    _phoneCtrl.dispose();
    _addedByCtrl.dispose();
    super.dispose();
  }

  void _doSearch() {
    FocusScope.of(context).unfocus();
    context.read<DatabaseFunctionProviders>().applyAndFetch(
      routeNo: _uiRouteNo,
      regionId: _uiRegionId,
      customerName: _customerCtrl.text,
      phone: _phoneCtrl.text,
      addedBy: _addedByCtrl.text,
      date: _uiDate,
    );
  }

  void _doRefresh() {
    FocusScope.of(context).unfocus();
    _customerCtrl.clear();
    _phoneCtrl.clear();
    _addedByCtrl.clear();
    setState(() {
      _uiRouteNo = '';
      _uiRouteLabel = '';
      _uiRegionId = '';
      _uiRegionName = '';
      _uiDate = null;
    });
    context.read<DatabaseFunctionProviders>().resetReport();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _uiDate ?? DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime.now(),
    );
    if (picked != null) setState(() => _uiDate = picked);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF1A1A2E), size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Delete Report',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E)),
        ),
      ),
      body: Consumer<DatabaseFunctionProviders>(
        builder: (context, provider, _) {
          return Column(
            children: [
              // ── Filter Panel ──────────────────────────────────
              Container(
                color: Colors.white,
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                child: Column(
                  children: [
                    Row(children: [
                      Expanded(
                        child: _buildDropdown(
                          label: 'Route',
                          selectedValue: _uiRouteNo.isNotEmpty ? _uiRouteNo : null,
                          displayText: _uiRouteLabel,
                          icon: Icons.alt_route_rounded,
                          iconColor: const Color(0xFF3F51B5),
                          loading: provider.routesLoading,
                          items: provider.allRoutes
                              .map((r) => DropdownMenuItem(
                            value: r['no']!,
                            child: Text('${r['no']} ${r['name']}',
                                style: const TextStyle(fontSize: 13),
                                overflow: TextOverflow.ellipsis),
                          ))
                              .toList(),
                          onChanged: (val) {
                            if (val == null) return;
                            final r = provider.allRoutes.firstWhere((x) => x['no'] == val, orElse: () => {'no': val, 'name': ''});
                            setState(() { _uiRouteNo = val; _uiRouteLabel = '${r['no']} ${r['name']}'; });
                          },
                          onClear: () => setState(() { _uiRouteNo = ''; _uiRouteLabel = ''; }),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildDropdown(
                          label: 'Region',
                          selectedValue: _uiRegionId.isNotEmpty ? _uiRegionId : null,
                          displayText: _uiRegionName,
                          icon: Icons.location_on_rounded,
                          iconColor: const Color(0xFFEF5350),
                          loading: provider.regionsLoading,
                          items: provider.allRegions
                              .map((r) => DropdownMenuItem(
                            value: r['id']!,
                            child: Text(r['name']!,
                                style: const TextStyle(fontSize: 13),
                                overflow: TextOverflow.ellipsis),
                          ))
                              .toList(),
                          onChanged: (val) {
                            if (val == null) return;
                            final r = provider.allRegions.firstWhere((x) => x['id'] == val, orElse: () => {'id': val, 'name': ''});
                            setState(() { _uiRegionId = val; _uiRegionName = r['name'] ?? ''; });
                          },
                          onClear: () => setState(() { _uiRegionId = ''; _uiRegionName = ''; }),
                        ),
                      ),
                    ]),
                    const SizedBox(height: 10),
                    Row(children: [
                      Expanded(
                        child: _buildTextField(controller: _customerCtrl, hint: 'Customer Name', icon: Icons.person_outline_rounded),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildTextField(controller: _phoneCtrl, hint: 'Phone Number', icon: Icons.phone_outlined, inputType: TextInputType.phone),
                      ),
                    ]),
                    const SizedBox(height: 10),
                    Row(children: [
                      Expanded(child: _buildTextField(controller: _addedByCtrl, hint: 'Added By', icon: Icons.badge_outlined)),
                      const SizedBox(width: 10),
                      Expanded(child: _buildDatePicker()),
                    ]),
                    const SizedBox(height: 12),
                    Row(children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF3F51B5),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                          ),
                          icon: provider.isReportLoading
                              ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                              : const Icon(Icons.search_rounded, size: 18),
                          label: const Text('Search', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                          onPressed: provider.isReportLoading ? null : _doSearch,
                        ),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF757575),
                          side: const BorderSide(color: Color(0xFFDDDDDD)),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 18),
                        ),
                        icon: const Icon(Icons.refresh_rounded, size: 18),
                        label: const Text('Refresh', style: TextStyle(fontSize: 14)),
                        onPressed: _doRefresh,
                      ),
                    ]),
                  ],
                ),
              ),

              // ── Count bar ────────────────────────────────────
              if (provider.hasFetchedReportOnce && !provider.isReportLoading)
                Container(
                  width: double.infinity,
                  color: const Color(0xFFF8F8FF),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
                  child: Text('${provider.entries.length} record(s) found', style: const TextStyle(fontSize: 12, color: Color(0xFF757575), fontWeight: FontWeight.w500)),
                ),

              // ── Content ──────────────────────────────────────
              Expanded(child: _buildContent(provider)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildContent(DatabaseFunctionProviders provider) {
    if (provider.isReportLoading) {
      return const Center(child: CircularProgressIndicator(color: Color(0xFF3F51B5)));
    }
    if (provider.reportError != null) {
      return _emptyState(Icons.error_outline_rounded, 'Something went wrong', sub: provider.reportError!, isError: true);
    }
    if (!provider.hasFetchedReportOnce) {
      return _emptyState(Icons.filter_list_rounded, 'Set filters and press Search', sub: 'Deleted sales will appear here');
    }
    if (provider.entries.isEmpty) {
      return _emptyState(Icons.find_in_page_outlined, 'No records found', sub: 'Try different filters');
    }

    return Scrollbar(
      controller: _hScrollCtrl,
      thumbVisibility: true,
      child: SingleChildScrollView(
        controller: _hScrollCtrl,
        scrollDirection: Axis.horizontal,
        child: SizedBox(
          width: 880,
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: ListView.builder(
                  controller: _scrollCtrl,
                  physics: const BouncingScrollPhysics(),
                  itemCount: provider.entries.length + (provider.isReportFetchingMore ? 1 : 0),
                  itemBuilder: (ctx, i) {
                    if (i == provider.entries.length) {
                      return const Padding(padding: EdgeInsets.all(16), child: Center(child: CircularProgressIndicator(strokeWidth: 2)));
                    }
                    return _buildRow(provider.entries[i], i);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // --- UI Helper Widgets (Header, Row, Dropdown, etc. remain the same design) ---
  Widget _buildHeader() {
    final cols = [('NO', 38.0), ('SALE DATE', 105.0), ('ROUTE', 68.0), ('REGION', 110.0), ('CUSTOMER', 150.0), ('PHONE', 115.0), ('ADDED BY', 130.0), ('DELETED BY', 130.0), ('DEL DATE', 105.0)];
    return Container(
      color: const Color(0xFFEEF0FB),
      child: Row(children: cols.map((c) => _cell(c.$2, Text(c.$1, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF5C6BC0))))).toList()),
    );
  }

  Widget _buildRow(DeletedEntryItem item, int index) {
    final isEven = index % 2 == 0;
    final saleDate = DateFormat('dd MMM yy\nhh:mm a').format(item.addedByDate);
    final delDate = DateFormat('dd MMM yy\nhh:mm a').format(item.deletedAt);
    return Container(
      color: isEven ? Colors.white : const Color(0xFFFAFAFF),
      child: Row(children: [
        _cell(38, Text('${index + 1}', style: const TextStyle(fontSize: 11))),
        _cell(105, Text(saleDate, style: const TextStyle(fontSize: 11))),
        _cell(68, Text(item.routeNumber, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold))),
        _cell(110, Text(item.regionName, style: const TextStyle(fontSize: 11))),
        _cell(150, Text(item.customerName, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
        _cell(115, Text(item.customerPhone, style: const TextStyle(fontSize: 11, color: Colors.green))),
        _cell(130, Text(item.addedByName, style: const TextStyle(fontSize: 11))),
        _cell(130, Text(item.deletedByName, style: const TextStyle(fontSize: 11, color: Colors.red))),
        _cell(105, Text(delDate, style: const TextStyle(fontSize: 11)), isLast: true),
      ]),
    );
  }

  Widget _cell(double width, Widget child, {bool isLast = false}) {
    return Container(
      width: width, padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(border: Border(right: isLast ? BorderSide.none : const BorderSide(color: Color(0xFFF0F0F0), width: 0.7), bottom: const BorderSide(color: Color(0xFFF0F0F0), width: 0.7))),
      child: child,
    );
  }

  Widget _emptyState(IconData icon, String title, {String sub = '', bool isError = false}) {
    return Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Icon(icon, size: 62, color: isError ? Colors.red.shade200 : Colors.grey.shade300), const SizedBox(height: 14), Text(title, style: TextStyle(fontSize: 15, color: isError ? Colors.red : Colors.grey, fontWeight: FontWeight.w500)), Text(sub, style: const TextStyle(fontSize: 12, color: Colors.grey))]));
  }

  Widget _buildDropdown({required String label, required String? selectedValue, required String displayText, required IconData icon, required Color iconColor, required bool loading, required List<DropdownMenuItem<String>> items, required ValueChanged<String?> onChanged, required VoidCallback onClear}) {
    return Container(
      height: 44, decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(10)),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: loading ? const Center(child: SizedBox(width: 15, height: 15, child: CircularProgressIndicator(strokeWidth: 2))) : Row(children: [Icon(icon, size: 15, color: iconColor), const SizedBox(width: 6), Expanded(child: DropdownButtonHideUnderline(child: DropdownButton<String>(value: selectedValue, hint: Text(label, style: const TextStyle(fontSize: 13)), isExpanded: true, items: items, onChanged: onChanged))), if (selectedValue != null) GestureDetector(onTap: onClear, child: const Icon(Icons.close, size: 15))]),
    );
  }

  Widget _buildTextField({required TextEditingController controller, required String hint, required IconData icon, TextInputType inputType = TextInputType.text}) {
    return Container(
      height: 44, decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(10)),
      child: TextField(controller: controller, keyboardType: inputType, style: const TextStyle(fontSize: 13), decoration: InputDecoration(hintText: hint, prefixIcon: Icon(icon, size: 15), border: InputBorder.none, contentPadding: const EdgeInsets.symmetric(vertical: 13))),
    );
  }

  Widget _buildDatePicker() {
    return GestureDetector(
      onTap: _pickDate,
      child: Container(
        height: 44, decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(10)),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(children: [const Icon(Icons.calendar_today_outlined, size: 15), const SizedBox(width: 7), Expanded(child: Text(_uiDate != null ? DateFormat('dd MMM yyyy').format(_uiDate!) : 'Select Date', style: const TextStyle(fontSize: 13))), if (_uiDate != null) GestureDetector(onTap: () => setState(() => _uiDate = null), child: const Icon(Icons.close, size: 15))]),
      ),
    );
  }
}