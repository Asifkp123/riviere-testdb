import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Widgets/appbarWidgets/appbar_Widget.dart';

class InvoicePreviewScreen extends StatelessWidget {
  final String fromWhere;
  final Uint8List pdfBytes;
  final Map<String, String>? meta;

  InvoicePreviewScreen({super.key,
    required this.pdfBytes,
    required this.fromWhere,
    this.meta,
  });

  @override
  Widget build(BuildContext context) {
    print('InvoicePreviewScreen meta: $meta');
    final bool showHeader = meta?['showHeader'] == 'true';
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: Appbar_Widget(
        title: '$fromWhere Preview',
        fontSize: font16,
        fontWeight: wt600,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (showHeader && meta != null) ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Text(
                  meta!['title'] ?? fromWhere,
                  style: TextStyle(
                    fontSize: font16,
                    fontWeight: wt600,
                  ),
                ),
              ),
              for (final key in const ['customer', 'billId', 'deliveryType', 'agreement', 'reference'])
                if ((meta![key] ?? '').toString().isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                    child: Text(meta![key]!),
                  ),
              const Divider(height: 24),
            ],
            Expanded(child: SfPdfViewer.memory(pdfBytes)),
          ],
        ),
      ),
    );
  }
}
