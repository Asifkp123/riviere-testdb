import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Head Cashier/model/CorpurateCustomerListModel.dart';
import 'financeManagerMainProvider.dart';

class FinanceManagerProvider with ChangeNotifier {
  /// tab for CorporateCustomers

  String _selectedTab = 'All';

  String get selectedTab => _selectedTab;

  void selectTab(String tab) {
    _selectedTab = tab;
    notifyListeners();
  }

  ///view less / view more
  bool _isExpanded = false;

  bool get isExpanded => _isExpanded;

  void toggleExpansion() {
    _isExpanded = !_isExpanded;
    notifyListeners();
  }

  ///paymentMethod
int _selectedIndex = 0;

int get selectedIndex => _selectedIndex;

void updateSelectedIndex(int index) {
  _selectedIndex = index;
  notifyListeners();
}

bool isSelected(int index) {
  return _selectedIndex == index;
}
  String getSelectedPaymentMethod() {
    switch (_selectedIndex) {
      case 0:
        return 'Check';
      case 1:
        return 'Bank Transfer';
      default:
        return '';
    }
  }
  /// customer payment method update funciton...........

bool isUpdatingPayment = false;
  final TextEditingController checkNumberController = TextEditingController();
  Future<void> updatePaymentFunction(String customerId,BuildContext context) async {
    try {
      isUpdatingPayment = true;
      notifyListeners();

      Map<String, dynamic> paymentUpdateData = {
        'PAYMENT_METHOD': getSelectedPaymentMethod(),
        'PAYMENT_STATUS': 'Paid',
        'PAYMENT_UPDATED_DATE': DateTime.now(),
      };

      if (_selectedIndex == 0 && checkNumberController.text.isNotEmpty) {
        paymentUpdateData['CHECK_NUMBER'] = checkNumberController.text.trim();
      }

      // Firebase update
      await FirebaseFirestore.instance
          .collection('CUSTOMERS')
          .doc(customerId)
          .set(paymentUpdateData, SetOptions(merge: true));

      print('Payment successfully updated for customer: $customerId');

      checkNumberController.clear();
      _selectedIndex = 0;
    } catch (e) {
      print('Error updating payment: $e');
    } finally {
      isUpdatingPayment = false;
      notifyListeners();
    }
  }

}
