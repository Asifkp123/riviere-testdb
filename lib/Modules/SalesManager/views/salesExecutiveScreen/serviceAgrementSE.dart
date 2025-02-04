import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';

import 'serviceAgreementSE/serviceAgreement.dart';

class ServiceAgreementSE extends StatelessWidget {
  const ServiceAgreementSE({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.keyboard_arrow_left, color: Colors.black),
        ),
        title: const Text(
          "Service Agreement",
          style: TextStyle(
            color: Colors.black,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height, // Ensures a fixed height
              child: ServiceAgreementSEmain(),
            ),
          ],
        ),
      ),
    );
  }
}
