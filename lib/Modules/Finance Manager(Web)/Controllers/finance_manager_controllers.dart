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
  Future<void> updatePaymentFunction(
      String customerId,
      BuildContext context,
      double amount,
      String staffId,
      String staffJobRole,
      String customerName,
      String customerPhone,
      String customerRegion,
      String customerRegionId,
      String customerRouteNumber,
      ) async {
    try {

      isUpdatingPayment = true;
      notifyListeners();

      String id = DateTime.now().millisecondsSinceEpoch.toString();
      Map<String, dynamic> paymentUpdateData = {
        'CUSTOMER_ID': customerId,
        'CUSTOMER_NAME':customerName,
        'CUSTOMER_PHONE':customerPhone,
        "REGION":customerRegion,
        "REGION_ID":customerRegionId,
        "ROUTE_NUMBER":customerRouteNumber,
        'PAYMENT_METHOD': getSelectedPaymentMethod(),
        'PAYMENT_STATUS': 'Paid',
        'AMOUNT': amount,
        'PAYMENT_UPDATED_DATE': DateTime.now(),
        'UPDATED_BY_NAME': staffId,
        'UPDATED_BY_ID': staffJobRole,
      };

      if (_selectedIndex == 0 && checkNumberController.text.isNotEmpty) {
        paymentUpdateData['CHECK_NUMBER'] = checkNumberController.text.trim();
      }
      await FirebaseFirestore.instance
          .collection('BILLS')
          .doc(id)
          .set(paymentUpdateData);

      await FirebaseFirestore.instance
          .collection('CUSTOMERS')
          .doc(customerId)
          .update({
        'PAYMENT_STATUS': 'Paid',
        'LAST_PAYMENT_DATE': DateTime.now(),
        'LAST_PAYMENT_AMOUNT': amount,
      });

      checkNumberController.clear();
      _selectedIndex = 0;
    } catch (e) {
      print('Error adding payment: $e');
    } finally {
      isUpdatingPayment = false;
      notifyListeners();
    }
  }

}
