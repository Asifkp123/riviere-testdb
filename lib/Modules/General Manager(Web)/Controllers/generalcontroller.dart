import 'package:flutter/material.dart';

class GeneralController extends ChangeNotifier {


  String selectedcreditsettlementdate = '';

  void selectCreditSettlementDate(String date) {
    selectedcreditsettlementdate = date;
    notifyListeners();
  }



}

