import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Widgets/appbarWidgets/appbar_Widget.dart';

class InvoicePreviewScreen extends StatelessWidget {
  String fromWhere;
  final Uint8List pdfBytes;
   InvoicePreviewScreen({super.key,
    required this.pdfBytes,
    required this.fromWhere,
  });

  @override
  Widget build(BuildContext context) {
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
      body: SfPdfViewer.memory(pdfBytes),
    );
  }
}
