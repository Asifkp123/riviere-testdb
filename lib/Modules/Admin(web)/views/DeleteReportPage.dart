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

  // ── These controllers are for the autocomplete fields ──
  // Flutter Autocomplete needs TextEditingController to show selected value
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
    // ✅ Clear autocomplete fields properly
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

  // ══════════════════════════════════════════════════════════
  //  ROUTE AUTOCOMPLETE — uses Flutter built-in Autocomplete
  //  Selected value ALWAYS shows in the field — guaranteed
  // ══════════════════════════════════════════════════════════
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
        // ✅ Set the text directly in controller — user sees it immediately
        _routeTextCtrl.text = item['label']!;
      },
      onClear: () {
        setState(() => _uiRouteNo = '');
        _routeTextCtrl.clear();
      },
    );
  }

  // ══════════════════════════════════════════════════════════
  //  REGION AUTOCOMPLETE
  // ══════════════════════════════════════════════════════════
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
        // ✅ Set the text directly in controller — user sees it immediately
        _regionTextCtrl.text = item['label']!;
      },
      onClear: () {
        setState(() => _uiRegionId = '');
        _regionTextCtrl.clear();
      },
    );
  }

  // ══════════════════════════════════════════════════════════
  //  SHARED AUTOCOMPLETE BUILDER
  //  Uses plain TextEditingController + overlay list
  //  NO StatefulWidget complexity — simple and reliable
  // ══════════════════════════════════════════════════════════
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
        // Show all when empty, filter when typing
        if (textEditingValue.text.isEmpty) {
          return allOptions;
        }
        final q = textEditingValue.text.trim().toLowerCase();
        return allOptions.where(
              (option) => option['label']!.toLowerCase().contains(q),
        );
      },
      onSelected: (Map<String, String> selection) {
        onSelected(selection);
      },
      displayStringForOption: (option) => option['label']!,
      fieldViewBuilder: (context, fieldTextCtrl, fieldFocusNode, onFieldSubmitted) {
        return Container(
          height: 44,
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(10),
            // Blue border when selected
            border: isSelected
                ? Border.all(
                color: const Color(0xFF3F51B5).withOpacity(0.5),
                width: 1.2)
                : null,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: loading
              ? Row(children: [
            Icon(icon, size: 15, color: iconColor),
            const SizedBox(width: 8),
            const SizedBox(
                width: 14,
                height: 14,
                child: CircularProgressIndicator(strokeWidth: 2)),
          ])
              : Row(children: [
            Icon(icon, size: 15, color: iconColor),
            const SizedBox(width: 6),
            Expanded(
              child: TextField(
                controller: fieldTextCtrl,
                focusNode: fieldFocusNode,
                style: TextStyle(
                  fontSize: 13,
                  color: const Color(0xFF1A1A2E),
                  fontWeight: isSelected
                      ? FontWeight.w500
                      : FontWeight.normal,
                ),
                decoration: InputDecoration(
                  hintText: hint,
                  hintStyle: const TextStyle(
                      color: Color(0xFFAAAAAA), fontSize: 13),
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
            // Clear button when selected
            if (isSelected)
              GestureDetector(
                onTap: onClear,
                child: const Icon(Icons.close,
                    size: 15, color: Color(0xFF9E9E9E)),
              )
            else
              const Icon(Icons.keyboard_arrow_down_rounded,
                  size: 18, color: Color(0xFF9E9E9E)),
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
              constraints:
              const BoxConstraints(maxHeight: 220, maxWidth: 260),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFE0E0E0)),
              ),
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 4),
                shrinkWrap: true,
                itemCount: options.length,
                itemBuilder: (ctx, i) {
                  final option = options.elementAt(i);
                  return InkWell(
                    onTap: () => onAutocompleteSelected(option),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      child: Text(
                        option['label']!,
                        style: const TextStyle(
                            fontSize: 13, color: Color(0xFF1A1A2E)),
                      ),
                    ),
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
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: Color(0xFF1A1A2E), size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Delete Report',
          style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A1A2E)),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: const Color(0xFFEEEEEE), height: 1),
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
                    // Row 1 — Route + Region autocomplete
                    Row(children: [
                      Expanded(
                          child: _buildRouteAutocomplete(provider)),
                      const SizedBox(width: 10),
                      Expanded(
                          child: _buildRegionAutocomplete(provider)),
                    ]),
                    const SizedBox(height: 10),

                    // Row 2 — Customer + Phone
                    Row(children: [
                      Expanded(
                        child: _FilterField(
                          controller: _customerCtrl,
                          hint: 'Customer Name',
                          icon: Icons.person_outline_rounded,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _FilterField(
                          controller: _phoneCtrl,
                          hint: 'Phone Number',
                          icon: Icons.phone_outlined,
                          inputType: TextInputType.phone,
                        ),
                      ),
                    ]),
                    const SizedBox(height: 10),

                    // Row 3 — Added By + Date
                    Row(children: [
                      Expanded(
                        child: _FilterField(
                          controller: _addedByCtrl,
                          hint: 'Added By',
                          icon: Icons.badge_outlined,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(child: _buildDatePicker()),
                    ]),
                    const SizedBox(height: 12),

                    // Buttons
                    Row(children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF3F51B5),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                            padding:
                            const EdgeInsets.symmetric(vertical: 12),
                          ),
                          icon: provider.isReportLoading
                              ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white))
                              : const Icon(Icons.search_rounded, size: 18),
                          label: const Text('Search',
                              style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14)),
                          onPressed: provider.isReportLoading
                              ? null
                              : _doSearch,
                        ),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF757575),
                          side: const BorderSide(
                              color: Color(0xFFDDDDDD)),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                          padding: const EdgeInsets.symmetric(
                              vertical: 12, horizontal: 18),
                        ),
                        icon: const Icon(Icons.refresh_rounded, size: 18),
                        label: const Text('Refresh',
                            style: TextStyle(fontSize: 14)),
                        onPressed: _doRefresh,
                      ),
                    ]),
                  ],
                ),
              ),

              // ── Count bar ─────────────────────────────────────
              if (provider.hasFetchedReportOnce && !provider.isReportLoading)
                Container(
                  width: double.infinity,
                  color: const Color(0xFFF8F8FF),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 7),
                  child: Text(
                    '${provider.entries.length} record(s) found',
                    style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF757575),
                        fontWeight: FontWeight.w500),
                  ),
                ),

              Expanded(child: _buildContent(provider)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildContent(DatabaseFunctionProviders provider) {
    if (provider.isReportLoading) {
      return const Center(
          child: CircularProgressIndicator(color: Color(0xFF3F51B5)));
    }
    if (provider.reportError != null) {
      return _emptyState(Icons.error_outline_rounded,
          'Something went wrong',
          sub: provider.reportError!, isError: true);
    }
    if (!provider.hasFetchedReportOnce) {
      return _emptyState(Icons.filter_list_rounded,
          'Set filters and press Search',
          sub: 'Deleted sales will appear here');
    }
    if (provider.entries.isEmpty) {
      return _emptyState(
          Icons.find_in_page_outlined, 'No records found',
          sub: 'Try different filters');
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
                  itemCount: provider.entries.length +
                      (provider.isReportFetchingMore ? 1 : 0),
                  itemBuilder: (ctx, i) {
                    if (i == provider.entries.length) {
                      return const Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(
                            child: CircularProgressIndicator(
                                color: Color(0xFF3F51B5),
                                strokeWidth: 2)),
                      );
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
    const cols = [
      ('NO', 38.0), ('SALE DATE', 105.0), ('ROUTE', 68.0),
      ('REGION', 110.0), ('CUSTOMER', 150.0), ('PHONE', 115.0),
      ('ADDED BY', 130.0), ('DELETED BY', 130.0), ('DEL DATE', 105.0),
    ];
    return Container(
      color: const Color(0xFFEEF0FB),
      child: Row(
        children: List.generate(cols.length, (i) {
          final isLast = i == cols.length - 1;
          return _cell(cols[i].$2,
              Text(cols[i].$1,
                  style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF5C6BC0),
                      letterSpacing: 0.3)),
              isLast: isLast,
              isHeader: true);
        }),
      ),
    );
  }

  Widget _buildRow(DeletedEntryItem item, int index) {
    final isEven = index % 2 == 0;
    final saleDate =
    DateFormat('dd MMM yy\nhh:mm a').format(item.addedByDate);
    final delDate =
    DateFormat('dd MMM yy\nhh:mm a').format(item.deletedAt);

    return Container(
      color: isEven ? Colors.white : const Color(0xFFFAFAFF),
      decoration: const BoxDecoration(
          border: Border(
              bottom: BorderSide(color: Color(0xFFF0F0F0), width: 0.7))),
      child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
        _cell(38,
            Text('${index + 1}',
                style: const TextStyle(
                    fontSize: 11, color: Color(0xFFAAAAAA)),
                textAlign: TextAlign.center)),
        _cell(105,
            Text(saleDate,
                style: const TextStyle(
                    fontSize: 11, color: Color(0xFF555555)),
                maxLines: 2)),
        _cell(68,
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 6, vertical: 3),
              decoration: BoxDecoration(
                  color: const Color(0xFFE8EAF6),
                  borderRadius: BorderRadius.circular(5)),
              child: Text(item.routeNumber,
                  style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF3F51B5)),
                  overflow: TextOverflow.ellipsis),
            )),
        _cell(110,
            Text(item.regionName.isEmpty ? '-' : item.regionName,
                style: const TextStyle(
                    fontSize: 11, color: Color(0xFF555555)),
                overflow: TextOverflow.ellipsis,
                maxLines: 2)),
        _cell(150,
            Text(item.customerName,
                style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A1A2E)),
                overflow: TextOverflow.ellipsis,
                maxLines: 2)),
        _cell(115,
            Text(item.customerPhone,
                style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF2E7D32),
                    fontWeight: FontWeight.w500),
                overflow: TextOverflow.ellipsis)),
        _cell(130,
            Row(children: [
              const Icon(Icons.person_rounded,
                  size: 12, color: Color(0xFF8E24AA)),
              const SizedBox(width: 4),
              Expanded(
                  child: Text(item.addedByName,
                      style: const TextStyle(
                          fontSize: 11, color: Color(0xFF6A1B9A)),
                      overflow: TextOverflow.ellipsis)),
            ])),
        _cell(130,
            Row(children: [
              const Icon(Icons.delete_forever_rounded,
                  size: 12, color: Color(0xFFEF5350)),
              const SizedBox(width: 4),
              Expanded(
                  child: Text(
                      item.deletedByName.isNotEmpty
                          ? item.deletedByName
                          : '-',
                      style: const TextStyle(
                          fontSize: 11, color: Color(0xFFC62828)),
                      overflow: TextOverflow.ellipsis)),
            ])),
        _cell(105,
            Text(delDate,
                style: const TextStyle(
                    fontSize: 11, color: Color(0xFF757575)),
                maxLines: 2),
            isLast: true),
      ]),
    );
  }

  Widget _cell(double width, Widget child,
      {bool isLast = false, bool isHeader = false}) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      decoration: BoxDecoration(
          border: Border(
              right: isLast
                  ? BorderSide.none
                  : BorderSide(
                  color: isHeader
                      ? const Color(0xFFD8DBF0)
                      : const Color(0xFFF0F0F0),
                  width: 0.7),
              bottom: BorderSide(
                  color: isHeader
                      ? const Color(0xFFD8DBF0)
                      : const Color(0xFFF0F0F0),
                  width: 0.7))),
      child: child,
    );
  }

  Widget _emptyState(IconData icon, String title,
      {String sub = '', bool isError = false}) {
    return Center(
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon,
            size: 62,
            color: isError
                ? Colors.red.shade200
                : Colors.grey.shade300),
        const SizedBox(height: 14),
        Text(title,
            style: TextStyle(
                fontSize: 15,
                color: isError
                    ? const Color(0xFFC62828)
                    : const Color(0xFFAAAAAA),
                fontWeight: FontWeight.w500)),
        if (sub.isNotEmpty) ...[
          const SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(sub,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 12, color: Color(0xFFCCCCCC))),
          ),
        ]
      ]),
    );
  }

  Widget _buildDatePicker() {
    return GestureDetector(
      onTap: _pickDate,
      child: Container(
        height: 44,
        decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(10)),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Row(children: [
          const Icon(Icons.calendar_today_outlined,
              size: 15, color: Color(0xFF9E9E9E)),
          const SizedBox(width: 7),
          Expanded(
            child: Text(
              _uiDate != null
                  ? DateFormat('dd MMM yyyy').format(_uiDate!)
                  : 'Select Date',
              style: TextStyle(
                  fontSize: 13,
                  color: _uiDate != null
                      ? const Color(0xFF1A1A2E)
                      : const Color(0xFFAAAAAA)),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (_uiDate != null)
            GestureDetector(
              onTap: () => setState(() => _uiDate = null),
              child: const Icon(Icons.close,
                  size: 15, color: Color(0xFF9E9E9E)),
            ),
        ]),
      ),
    );
  }
}

// ══════════════════════════════════════════════════════════════
//  SIMPLE TEXT FILTER FIELD
// ══════════════════════════════════════════════════════════════
class _FilterField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final TextInputType inputType;

  const _FilterField({
    required this.controller,
    required this.hint,
    required this.icon,
    this.inputType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(10)),
      child: TextField(
        controller: controller,
        keyboardType: inputType,
        style: const TextStyle(fontSize: 13, color: Color(0xFF1A1A2E)),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle:
          const TextStyle(color: Color(0xFFAAAAAA), fontSize: 13),
          prefixIcon:
          Icon(icon, size: 15, color: const Color(0xFF9E9E9E)),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 13),
        ),
      ),
    );
  }
}