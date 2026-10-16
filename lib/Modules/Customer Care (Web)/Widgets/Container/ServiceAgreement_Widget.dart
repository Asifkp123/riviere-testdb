import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/backup.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/modalClass/modals.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/customerServiceAgrementScreen/customer_service_agremen_screen.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Providers/ServiceAgrementProvider.dart';
import '../../views/serviceAgrementScreen/service_agremen_screen.dart';

class ServiceAgreementWidget extends StatefulWidget {
  final String customerId;
  const ServiceAgreementWidget({super.key, required this.customerId});

  @override
  State<ServiceAgreementWidget> createState() => _ServiceAgreementWidgetState();
}

class _ServiceAgreementWidgetState extends State<ServiceAgreementWidget> {
  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  @override
  void didUpdateWidget(ServiceAgreementWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.customerId != widget.customerId) _fetchData();
  }

  void _fetchData() {
    if (widget.customerId.isEmpty) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CustomerCareWebProvider>().loadCustomerAgreements(widget.customerId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      height: size.height / 2,
      width: size.width / 1.95,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10)],
      ),
      child: Column(
        children: [
          _buildHeader(context),
          const Divider(height: 1),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text("Service Agreements", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          _ViewAllButton(customerId: widget.customerId),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return Selector<CustomerCareWebProvider, ({bool loading, String? error, List<ServiceAgreementModel> items})>(
      selector: (_, p) {
        final items = p.customerAgreements.values.expand((e) => e).toList();
        items.sort((a, b) => b.addedByDateMillis.compareTo(a.addedByDateMillis));
        return (
          loading: p.isLoadingAgreements,
          error: p.agreementError,
          items: items,
        );
      },
      builder: (context, state, _) {
        if (state.loading) return const Center(child: CircularProgressIndicator());
        if (state.error != null) return Center(child: Text("Error: ${state.error}"));
        if (state.items.isEmpty) return const _EmptyState();

        return ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 10),
          itemCount: state.items.length,
          itemBuilder: (context, index) => AgreementCard(agreement: state.items[index]),
        );
      },
    );
  }
}
class _ViewAllButton extends StatelessWidget {
  final String customerId;
  const _ViewAllButton({required this.customerId});

  @override
  Widget build(BuildContext context) {
    return Consumer<ServiceAgreementProvider>(
      builder: (context, servicePro, child) {
        return InkWell(
          onTap: () {
            // Your existing logic to initialize and navigate
            servicePro.resetPendingFilters();
            servicePro.fetchActivityRegions();
            servicePro.initializeTabOptions(context, '');
            servicePro.fetchInitalPendingTasks("ALL", '', context);
            servicePro.fetchCountOfTotalAgreements("ALL", '', context);

            // Navigation call
            callNext(const ServiceAgremenScreen(fromWhere: ''), context);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: blue3F9D.withOpacity(0.1),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text_Widget(
                  text: "View All",
                  fontSize: font12,
                  fontweight: wt500,
                  color: blue3F9D,
                ),
                const SizedBox(width: 4),
                const Icon(Icons.arrow_forward, color: blue3F9D, size: 14),
              ],
            ),
          ),
        );
      },
    );
  }
}
class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.assignment_outlined,
            size: 48,
            color: Colors.grey.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          const Text(
            "No service agreements found",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "This customer has no agreements yet",
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.withOpacity(0.7),
            ),
          ),
        ],
      ),
    );
  }
}

class AgreementCard extends StatelessWidget {
  final ServiceAgreementModel agreement;
  final bool showLinePrice;

  const AgreementCard({
    super.key,
    required this.agreement,
    this.showLinePrice = true,
  });

  @override
  Widget build(BuildContext context) {
    String previousFetchedTime = "";
    try {
      if (agreement.addedByDateMillis > 0) {
        final DateTime dt =
            DateTime.fromMillisecondsSinceEpoch(agreement.addedByDateMillis);
        previousFetchedTime = DateFormat('dd-MM-yyyy  hh:mm a').format(dt);
      }
    } catch (_) {
      previousFetchedTime = "";
    }

    String addedDate = previousFetchedTime;
    try {
      if (agreement.addedByDateMillis > 0) {
        final DateTime fetchedTime =
            DateTime.fromMillisecondsSinceEpoch(agreement.addedByDateMillis);

        Timestamp getUAETimestamp() {
          final now = fetchedTime.toUtc();
          final uaeTime = DateTime(
            now.year,
            now.month,
            now.day,
            now.hour + 4,
            now.minute,
            now.second,
            0,
            0,
          );
          return Timestamp.fromMillisecondsSinceEpoch(
            uaeTime.millisecondsSinceEpoch,
          );
        }

        Timestamp ts = getUAETimestamp();
        DateTime uaeDate = ts.toDate();

        addedDate = "${uaeDate.year}-"
            "${uaeDate.month.toString().padLeft(2, '0')}-"
            "${uaeDate.day.toString().padLeft(2, '0')} "
            "${uaeDate.hour.toString().padLeft(2, '0')}:"
            "${uaeDate.minute.toString().padLeft(2, '0')}:"
            "${uaeDate.second.toString().padLeft(2, '0')}";
      }
    } catch (e) {
      addedDate = previousFetchedTime;
    }

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 21, vertical: 13),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: greyE9E9),
        boxShadow: [
          BoxShadow(
            color: black0000.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: "${agreement.agreementType} Agreement",
            fontSize: font14,
            fontweight: wt600,
            color: black1111,
          ),
          sizedBoxHT10,

          // 1. Five Gallon Logic
          if (agreement.fiveGallonBottle != null) ...[
            if (_getCount(agreement, "DEPOSIT") > 0)
              _lineRow(
                leftLabel: "Five Gallon (DEPOSIT)",
                count: _getCount(agreement, "DEPOSIT"),
                price: showLinePrice ? agreement.totalAmountOFFiveGallonFacility : "0.00 AED",
              ),
            if (_getCount(agreement, "FACILITY") > 0) ...[
              if (_getCount(agreement, "DEPOSIT") > 0) sizedBoxHT6,
              _lineRow(
                leftLabel: "Five Gallon (FACILITY)",
                count: _getCount(agreement, "FACILITY"),
                price: "0.00 AED",
              ),
            ],
          ],

          // 2. Products Logic
          if (agreement.products != null) ...[
            sizedBoxHT6,
            ..._buildProductRows(agreement),
          ],

          const Divider(height: 24, color: greyE9E9),

          // 3. Footer / Total
          Row(
            children: [
              Expanded(
                child: Text_Widget(
                  text: "Total",
                  fontSize: font14,
                  fontweight: wt500,
                  color: grey5454,
                ),
              ),
              Text_Widget(
                text: agreement.totalAmountOFFiveGallonFacility,
                fontSize: font14,
                fontweight: wt600, // Slightly bolder for total
                color: black1111,
              ),
            ],
          ),
          sizedBoxHT10,
          Text_Widget(
            text: addedDate,
            fontSize: font12,
            fontweight: wt400,
            color: grey5454,
          ),
        ],
      ),
    );
  }

  Widget _lineRow({required String leftLabel, required int count, required String price}) {
    return Row(
      children: [
        Expanded(
          child: Text_Widget(
            text: leftLabel,
            fontSize: font14,
            fontweight: wt500,
            color: black1111,
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text_Widget(text: "$count", fontSize: font14, fontweight: wt500),
            sizedBoxWT10,
            Container(height: 14, width: 1, color: greyE9E9),
            sizedBoxWT10,
            Text_Widget(text: price, fontSize: font14, fontweight: wt500),
          ],
        ),
      ],
    );
  }

  // Helper to extract count safely
  int _getCount(ServiceAgreementModel a, String key) {
    final val = a.fiveGallonBottle?[key];
    if (val is int) return val;
    if (val is String) return int.tryParse(val) ?? 0;
    return 0;
  }

  List<Widget> _buildProductRows(ServiceAgreementModel agreement) {
    final productsMap = agreement.products ?? {};
    return productsMap.entries.where((e) {
      final type = e.value["AGREEMENT_TYPE"]?.toString().toLowerCase() ?? "";
      return type != "sales";
    }).map((e) {
      final data = e.value as Map;
      return Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: _lineRow(
          leftLabel: "${data["NAME"] ?? e.key} (${data["AGREEMENT_TYPE"]})",
          count: data["QUANTITY"] is int ? data["QUANTITY"] : 0,
          price: "0.00 AED",
        ),
      );
    }).toList();
  }
}
