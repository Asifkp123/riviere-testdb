import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/dashboardScreenControllerForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/Stock%20Transfer/transfer_status_storeweb.dart';

import '../../../../Widgets/textWidget/texts_Widget.dart';

class StockTransferPendingStoreWeb extends StatelessWidget {
  const StockTransferPendingStoreWeb({super.key});

  @override
  Widget build(BuildContext context) {
    final provider =
        Provider.of<DashboardScreenControllerForStoreManager>(context);
    return Column(
      children: [
        sizedBoxHT20,
        GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              crossAxisCount: 2,
              mainAxisExtent: 530),
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 6,
          shrinkWrap: true,
          itemBuilder: (_, index) => StockTransferCard(
            routeNumber: '121',
            date: '08/12/2024',
            time: '10:00 AM',
            onTap: () => provider.showPendingTransferStatusScreen(),
          ),
        ),
      ],
    );
  }

  void _navigateToTransferStatus(BuildContext context) {
    callNext(TransferStatusStoreweb(), context);
  }
}

class StockTransferCard extends StatelessWidget {
  final String routeNumber;
  final String date;
  final String time;
  final VoidCallback onTap;

  const StockTransferCard({
    super.key,
    required this.routeNumber,
    required this.date,
    required this.time,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 6.0,
            spreadRadius: 0.0,
            offset: Offset(0, 0),
          ),
        ],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHeader(),
          const SizedBox(height: 8),
          _buildLoadedSection(),
          const SizedBox(height: 8),
          _buildUnloadedSection(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          fit: FlexFit.loose,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text_Widget(
                    text: 'Route: ',
                    fontSize: 16,
                    fontweight: FontWeight.w500,
                  ),
                  Text_Widget(
                    text: routeNumber,
                    fontSize: 16,
                    fontweight: FontWeight.w500,
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text_Widget(
                text: date,
                fontSize: 14,
                fontweight: FontWeight.w500,
              ),
            ],
          ),
        ),
        Flexible(
          fit: FlexFit.loose,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Text_Widget(
                text: 'Pending',
                fontSize: 14,
                fontweight: FontWeight.w500,
                color: Color(0xFFB30000),
              ),
              const SizedBox(height: 4),
              Text_Widget(
                text: time,
                fontSize: 14,
                fontweight: FontWeight.w500,
                color: const Color(0xFF545454),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLoadedSection() {
    return InkWell(
      onTap: onTap,
      child: const StockTransferContainer_web(
        title: 'Loaded',
        filledCount: 10,
        emptyCount: 20,
        backgroundColor: greenFFBA,
        items: [
          {'label': 'Hot & Cool Dispenser', 'count': '3'},
          {'label': 'Mini Water Dispenser', 'count': '4'},
          {'label': 'Bottle Rak', 'count': '4'},
          {'label': '330 ml Bottle', 'count': '100'},
        ],
        icon: CupertinoIcons.arrow_up_circle_fill,
        color: Color(0xFF41A140),
      ),
    );
  }

  Widget _buildUnloadedSection() {
    return const StockTransferContainer_web(
      title: 'Unloaded',
      filledCount: 10,
      emptyCount: 20,
      backgroundColor: redD0CA,
      items: [
        {'label': 'Hot & Cool Dispenser', 'count': '3'},
        {'label': 'Mini Water Dispenser', 'count': '4'},
        {'label': 'Bottle Rak', 'count': '4'},
        {'label': '330 ml Bottle', 'count': '100'},
      ],
      icon: CupertinoIcons.arrow_down_circle_fill,
    );
  }
}
