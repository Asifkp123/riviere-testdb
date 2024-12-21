import 'package:flutter/material.dart';

class TableDataForMaintenanceChargeCashierForHeadCashier
    extends StatelessWidget {
  const TableDataForMaintenanceChargeCashierForHeadCashier({super.key});

  static const List<Map<String, String>> _paymentHistory = [
    {"Routs": "Rout 105", 'Maintenance Charge': "1,500 AED"},
    {"Routs": "Rout 105", 'Maintenance Charge': "1,500 AED"},
    {"Routs": "Rout 105", 'Maintenance Charge': "1,500 AED"},
    {"Routs": "Rout 105", 'Maintenance Charge': "1,500 AED"},
  ];

  static const List<String> _headers = ['Routs', 'Maintenance Charge'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Row(
          children: [
            Expanded(
              flex: 3,
              child: Column(
                children: [
                  Expanded(child: _buildMainTableSection()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMainTableSection() {
    return Container(
      margin: const EdgeInsets.all(8),
      decoration: _boxDecoration(),
      child: Column(
        children: [
          _buildTableHeader(),
          Expanded(
            child: ListView.separated(
              itemCount: _paymentHistory.length,
              separatorBuilder: (_, index) => const Divider(
                color: Colors.grey,
                height: 1,
              ),
              itemBuilder: (context, index) {
                if (index == _paymentHistory.length - 1) {
                  return Column(
                    children: [
                      _buildPaymentRow(_paymentHistory[index]),
                      const Divider(
                        color: Colors.grey,
                        height: 1,
                      ),
                    ],
                  );
                }
                return _buildPaymentRow(_paymentHistory[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableHeader() {
    return Container(
      color: Colors.blue.shade50,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: _headers
            .map(
              (header) => Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    header,
                    textAlign: TextAlign.start,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget _buildPaymentRow(Map<String, String> payment) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      child: Row(
        children: _headers.map((key) {
          final isRoutsColumn = key == 'Routs';
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Row(
                mainAxisAlignment: isRoutsColumn
                    ? MainAxisAlignment.start
                    : MainAxisAlignment.start,
                children: isRoutsColumn
                    ? [
                        const Icon(Icons.timeline, size: 18),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                payment[key] ?? '',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              ),
                              const Text(
                                "Region",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ]
                    : [
                        Text(
                          payment[key] ?? '',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),
                      ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  BoxDecoration _boxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(13),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.1),
          offset: const Offset(0, 2),
          blurRadius: 8,
        ),
      ],
    );
  }
}
