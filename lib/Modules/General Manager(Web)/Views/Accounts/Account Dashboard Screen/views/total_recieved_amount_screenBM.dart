import 'package:flutter/material.dart';

class TotalReceivedAmountScreenForGM extends StatelessWidget {
  const TotalReceivedAmountScreenForGM({super.key});

  static const List<Map<String, String>> _paymentHistory = [
    {"Routs": "Rout 105", "Settled Amount": "1,500 AED"},
    {"Routs": "Rout 105", "Settled Amount": "1,500 AED"},
    {"Routs": "Rout 105", "Settled Amount": "1,500 AED"},
    {"Routs": "Rout 105", "Settled Amount": "1,500 AED"},
  ];

  static const List<String> _headers = ['Routs', 'Settled Amount'];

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
                  Expanded(child: _buildMainTableSectionGM()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMainTableSectionGM() {
    return Container(
      decoration: _boxDecorationGM(),
      child: Column(
        children: [
          _buildTableHeaderGM(),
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
                      _buildPaymentRowGM(_paymentHistory[index]),
                      const Divider(
                        color: Colors.grey,
                        height: 1,
                      ),
                    ],
                  );
                }
                return _buildPaymentRowGM(_paymentHistory[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableHeaderGM() {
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

  Widget _buildPaymentRowGM(Map<String, String> payment) {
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

  BoxDecoration _boxDecorationGM() {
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
