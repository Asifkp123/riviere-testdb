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

  final _routeTextCtrl = TextEditingController();
  final _regionTextCtrl = TextEditingController();

  String _uiRouteNo = '';
  String _uiRegionId = '';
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
    _routeTextCtrl.dispose();
    _regionTextCtrl.dispose();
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
    _routeTextCtrl.clear();
    _regionTextCtrl.clear();
    setState(() {
      _uiRouteNo = '';
      _uiRegionId = '';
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
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(
            primary: Color(0xFF3F51B5),
            onPrimary: Colors.white,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _uiDate = picked);
  }

  Widget _buildRouteAutocomplete(DatabaseFunctionProviders provider) {
    return _buildAutocompleteField(
      textCtrl: _routeTextCtrl,
      hint: 'Route',
      icon: Icons.alt_route_rounded,
      iconColor: const Color(0xFF3F51B5),
      loading: provider.routesLoading,
      isSelected: _uiRouteNo.isNotEmpty,
      allOptions: provider.allRoutes
          .map((r) => {'id': r['no']!, 'label': '${r['no']}  ${r['name']}'})
          .toList(),
      onSelected: (item) {
        setState(() => _uiRouteNo = item['id']!);
        _routeTextCtrl.text = item['label']!;
      },
      onClear: () {
        setState(() => _uiRouteNo = '');
        _routeTextCtrl.clear();
      },
    );
  }

  Widget _buildRegionAutocomplete(DatabaseFunctionProviders provider) {
    return _buildAutocompleteField(
      textCtrl: _regionTextCtrl,
      hint: 'Region',
      icon: Icons.location_on_rounded,
      iconColor: const Color(0xFFEF5350),
      loading: provider.regionsLoading,
      isSelected: _uiRegionId.isNotEmpty,
      allOptions: provider.allRegions
          .map((r) => {'id': r['id']!, 'label': r['name']!})
          .toList(),
      onSelected: (item) {
        setState(() => _uiRegionId = item['id']!);
        _regionTextCtrl.text = item['label']!;
      },
      onClear: () {
        setState(() => _uiRegionId = '');
        _regionTextCtrl.clear();
      },
    );
  }

  Widget _buildAutocompleteField({
    required TextEditingController textCtrl,
    required String hint,
    required IconData icon,
    required Color iconColor,
    required bool loading,
    required bool isSelected,
    required List<Map<String, String>> allOptions,
    required ValueChanged<Map<String, String>> onSelected,
    required VoidCallback onClear,
  }) {
    return RawAutocomplete<Map<String, String>>(
      textEditingController: textCtrl,
      focusNode: FocusNode(),
      optionsBuilder: (TextEditingValue textEditingValue) {
        if (textEditingValue.text.isEmpty) return allOptions;
        final q = textEditingValue.text.trim().toLowerCase();
        return allOptions.where((option) => option['label']!.toLowerCase().contains(q));
      },
      onSelected: onSelected,
      displayStringForOption: (option) => option['label']!,
      fieldViewBuilder: (context, fieldTextCtrl, fieldFocusNode, onFieldSubmitted) {
        return Container(
          height: 48,
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(10),
            border: isSelected ? Border.all(color: const Color(0xFF3F51B5).withOpacity(0.5), width: 1.2) : null,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: loading
              ? Row(children: [
            Icon(icon, size: 18, color: iconColor),
            const SizedBox(width: 8),
            const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)),
          ])
              : Row(children: [
            Icon(icon, size: 18, color: iconColor),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: fieldTextCtrl,
                focusNode: fieldFocusNode,
                style: TextStyle(fontSize: 14, color: const Color(0xFF1A1A2E), fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal),
                decoration: InputDecoration(hintText: hint, hintStyle: const TextStyle(color: Color(0xFFAAAAAA), fontSize: 14), border: InputBorder.none, isDense: true, contentPadding: EdgeInsets.zero),
              ),
            ),
            if (isSelected) GestureDetector(onTap: onClear, child: const Icon(Icons.close, size: 18, color: Color(0xFF9E9E9E)))
            else const Icon(Icons.keyboard_arrow_down_rounded, size: 22, color: Color(0xFF9E9E9E)),
          ]),
        );
      },
      optionsViewBuilder: (context, onAutocompleteSelected, options) {
        return Align(
          alignment: Alignment.topLeft,
          child: Material(
            elevation: 8,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              constraints: const BoxConstraints(maxHeight: 250, maxWidth: 300),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10), border: Border.all(color: const Color(0xFFE0E0E0))),
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 4),
                shrinkWrap: true,
                itemCount: options.length,
                itemBuilder: (ctx, i) {
                  final option = options.elementAt(i);
                  return InkWell(
                    onTap: () => onAutocompleteSelected(option),
                    child: Padding(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12), child: Text(option['label']!, style: const TextStyle(fontSize: 14, color: Color(0xFF1A1A2E)))),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF1A1A2E), size: 22), onPressed: () => Navigator.pop(context)),
        title: const Text('Delete Report', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
        bottom: PreferredSize(preferredSize: const Size.fromHeight(1), child: Container(color: const Color(0xFFEEEEEE), height: 1)),
      ),
      body: Consumer<DatabaseFunctionProviders>(
        builder: (context, provider, _) {
          return Column(
            children: [
              // Filter Section
              Container(
                color: Colors.white,
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                child: Column(
                  children: [
                    Row(children: [
                      Expanded(child: _buildRouteAutocomplete(provider)),
                      const SizedBox(width: 12),
                      Expanded(child: _buildRegionAutocomplete(provider)),
                    ]),
                    const SizedBox(height: 12),
                    Row(children: [
                      Expanded(child: _FilterField(controller: _customerCtrl, hint: 'Customer Name', icon: Icons.person_outline_rounded)),
                      const SizedBox(width: 12),
                      Expanded(child: _FilterField(controller: _phoneCtrl, hint: 'Phone Number', icon: Icons.phone_outlined, inputType: TextInputType.phone)),
                    ]),
                    const SizedBox(height: 12),
                    Row(children: [
                      Expanded(child: _FilterField(controller: _addedByCtrl, hint: 'Added By', icon: Icons.badge_outlined)),
                      const SizedBox(width: 12),
                      Expanded(child: _buildDatePicker()),
                    ]),
                    const SizedBox(height: 16),
                    Row(children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF3F51B5), foregroundColor: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)), padding: const EdgeInsets.symmetric(vertical: 14)),
                          icon: provider.isReportLoading ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Icon(Icons.search_rounded, size: 20),
                          label: const Text('Search', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          onPressed: provider.isReportLoading ? null : _doSearch,
                        ),
                      ),
                      const SizedBox(width: 12),
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(foregroundColor: const Color(0xFF757575), side: const BorderSide(color: Color(0xFFDDDDDD)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)), padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20)),
                        icon: const Icon(Icons.refresh_rounded, size: 20),
                        label: const Text('Refresh', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
                        onPressed: _doRefresh,
                      ),
                    ]),
                  ],
                ),
              ),
              if (provider.hasFetchedReportOnce && !provider.isReportLoading)
                Container(
                  width: double.infinity,
                  color: const Color(0xFFF8F8FF),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Text('${provider.entries.length} record(s) found', style: const TextStyle(fontSize: 14, color: Color(0xFF757575), fontWeight: FontWeight.w600)),
                ),
              Expanded(child: _buildContent(provider)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildContent(DatabaseFunctionProviders provider) {
    if (provider.isReportLoading) return const Center(child: CircularProgressIndicator(color: Color(0xFF3F51B5)));
    if (provider.reportError != null) return _emptyState(Icons.error_outline_rounded, 'Something went wrong', sub: provider.reportError!, isError: true);
    if (!provider.hasFetchedReportOnce) return _emptyState(Icons.filter_list_rounded, 'Set filters and press Search', sub: 'Deleted sales will appear here');
    if (provider.entries.isEmpty) return _emptyState(Icons.find_in_page_outlined, 'No records found', sub: 'Try different filters');

    return Scrollbar(
      controller: _hScrollCtrl,
      thumbVisibility: true,
      child: SingleChildScrollView(
        controller: _hScrollCtrl,
        scrollDirection: Axis.horizontal,
        child: Container(
          width: MediaQuery.of(context).size.width > 1200 ? MediaQuery.of(context).size.width : 1200,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(),
              Expanded(
                child: ListView.builder(
                  controller: _scrollCtrl,
                  physics: const BouncingScrollPhysics(),
                  itemCount: provider.entries.length + (provider.isReportFetchingMore ? 1 : 0),
                  itemBuilder: (ctx, i) {
                    if (i == provider.entries.length) {
                      return const Padding(padding: EdgeInsets.all(16), child: Center(child: CircularProgressIndicator(color: Color(0xFF3F51B5), strokeWidth: 2)));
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

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(color: Color(0xFFEEF0FB)),
      child: Row(
        children: [
          _cell(60, 'NO', isHeader: true),
          _cell(140, 'SALE DATE', isHeader: true),
          _cell(100, 'ROUTE', isHeader: true),
          _cell(140, 'REGION', isHeader: true),
          _cell(180, 'CUSTOMER', isHeader: true),
          _cell(140, 'PHONE', isHeader: true),
          _cell(150, 'ADDED BY', isHeader: true),
          _cell(150, 'DELETED BY', isHeader: true),
          _cell(140, 'DELETED DATE', isHeader: true, isLast: true),
        ],
      ),
    );
  }

  Widget _buildRow(DeletedEntryItem item, int index) {
    final isEven = index % 2 == 0;
    final saleDate = DateFormat('dd MMM yy\nhh:mm a').format(item.addedByDate);
    final delDate = DateFormat('dd MMM yy\nhh:mm a').format(item.deletedAt);

    return Container(
      decoration: BoxDecoration(
          color: isEven ? Colors.white : const Color(0xFFFAFAFF),
          border: const Border(bottom: BorderSide(color: Color(0xFFF0F0F0), width: 0.8))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _cell(60, '${index + 1}', color: const Color(0xFFAAAAAA), textAlign: TextAlign.center),
          _cell(140, saleDate),
          _cell(100, item.routeNumber, isBadge: true),
          _cell(140, item.regionName.isEmpty ? '-' : item.regionName),
          _cell(180, item.customerName, fontWeight: FontWeight.bold, textColor: const Color(0xFF1A1A2E), fontSize: 13),
          _cell(140, item.customerPhone, textColor: const Color(0xFF2E7D32), fontWeight: FontWeight.bold),
          _cell(150, item.addedByName, icon: Icons.person_rounded, iconColor: const Color(0xFF8E24AA)),
          _cell(150, item.deletedByName.isNotEmpty ? item.deletedByName : '-', icon: Icons.delete_forever_rounded, iconColor: const Color(0xFFEF5350)),
          _cell(140, delDate, isLast: true),
        ],
      ),
    );
  }

  Widget _cell(double width, String text,
      {bool isHeader = false,
        bool isLast = false,
        Color? color,
        TextAlign? textAlign,
        FontWeight? fontWeight,
        Color? textColor,
        double fontSize = 14,
        bool isBadge = false,
        IconData? icon,
        Color? iconColor}) {
    return Expanded(
      flex: (width / 10).toInt(),
      child: Container(
        height: 60,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
            border: Border(
                right: isLast ? BorderSide.none : BorderSide(color: isHeader ? const Color(0xFFD8DBF0) : const Color(0xFFF0F0F0), width: 0.8))),
        alignment: Alignment.centerLeft,
        child: isBadge
            ? Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(color: const Color(0xFFE8EAF6), borderRadius: BorderRadius.circular(6)),
          child: Text(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF3F51B5))),
        )
            : Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) Padding(padding: const EdgeInsets.only(right: 6), child: Icon(icon, size: 14, color: iconColor)),
            Expanded(
              child: Text(
                text,
                textAlign: textAlign,
                style: TextStyle(
                    fontSize: isHeader ? 13 : fontSize,
                    fontWeight: isHeader ? FontWeight.bold : (fontWeight ?? FontWeight.normal),
                    color: isHeader ? const Color(0xFF5C6BC0) : (textColor ?? const Color(0xFF555555)),
                    letterSpacing: isHeader ? 0.5 : 0),
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _emptyState(IconData icon, String title, {String sub = '', bool isError = false}) {
    return Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 70, color: isError ? Colors.red.shade200 : Colors.grey.shade300),
        const SizedBox(height: 16),
        Text(title, style: TextStyle(fontSize: 18, color: isError ? const Color(0xFFC62828) : const Color(0xFFAAAAAA), fontWeight: FontWeight.bold)),
        if (sub.isNotEmpty) ...[const SizedBox(height: 8), Padding(padding: const EdgeInsets.symmetric(horizontal: 40), child: Text(sub, textAlign: TextAlign.center, style: const TextStyle(fontSize: 14, color: Color(0xFFBBBBBB))))]
      ]),
    );
  }

  Widget _buildDatePicker() {
    return GestureDetector(
      onTap: _pickDate,
      child: Container(
        height: 48,
        decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(10)),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(children: [
          const Icon(Icons.calendar_today_outlined, size: 18, color: Color(0xFF9E9E9E)),
          const SizedBox(width: 8),
          Expanded(child: Text(_uiDate != null ? DateFormat('dd MMM yyyy').format(_uiDate!) : 'Select Date', style: TextStyle(fontSize: 14, color: _uiDate != null ? const Color(0xFF1A1A2E) : const Color(0xFFAAAAAA)), overflow: TextOverflow.ellipsis)),
          if (_uiDate != null) GestureDetector(onTap: () => setState(() => _uiDate = null), child: const Icon(Icons.close, size: 18, color: Color(0xFF9E9E9E))),
        ]),
      ),
    );
  }
}

class _FilterField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final TextInputType inputType;
  const _FilterField({required this.controller, required this.hint, required this.icon, this.inputType = TextInputType.text});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(10)),
      child: TextField(
        controller: controller,
        keyboardType: inputType,
        style: const TextStyle(fontSize: 14, color: Color(0xFF1A1A2E)),
        decoration: InputDecoration(hintText: hint, hintStyle: const TextStyle(color: Color(0xFFAAAAAA), fontSize: 14), prefixIcon: Icon(icon, size: 18, color: const Color(0xFF9E9E9E)), border: InputBorder.none, contentPadding: const EdgeInsets.symmetric(vertical: 14)),
      ),
    );
  }
}