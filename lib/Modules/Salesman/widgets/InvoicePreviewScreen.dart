import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../../Constants/fontSize.dart';
import '../../../Constants/fontWeights.dart';
import '../../../Widgets/appbarWidgets/appbar_Widget.dart';

class InvoicePreviewScreen extends StatelessWidget {
  final Uint8List pdfBytes;
  const InvoicePreviewScreen({super.key, required this.pdfBytes});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: Appbar_Widget(
        title: 'Invoice Preview',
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
