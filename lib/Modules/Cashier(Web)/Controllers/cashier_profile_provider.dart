import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Cashier%28Web%29/Views/LoginScreen/loginScreenForCashier.dart';
import '../models/cashier_profile_model.dart';
import 'authProviderForCashier.dart';

class CashierProfileProvider with ChangeNotifier {
  CashierProfileModel? _profileModel;
  bool _isLoading = false;
  String? _errorMessage;
  bool _disposed = false;

  CashierProfileModel? get profileModel => _profileModel;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  @override
  void notifyListeners() {
    if (!_disposed) {
      super.notifyListeners();
    }
  }

  Future<void> fetchProfile({
    BuildContext? context,
    String? userPhone,
    String? userId,
    String? userName,
  }) async {
    if (_disposed) return;
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final phone = (userPhone != null && userPhone.isNotEmpty)
          ? userPhone
          : (prefs.getString('phoneNumber') ??
              prefs.getString('staffPhoneNumber') ??
              '');
      final id = (userId != null && userId.isNotEmpty)
          ? userId
          : (prefs.getString('userId') ?? prefs.getString('staffId') ?? '');

      QueryDocumentSnapshot<Map<String, dynamic>>? matchedDoc;

      if (phone.isNotEmpty) {
        final query = await FirebaseFirestore.instance
            .collection('STAFF_DETAILS')
            .where('STAFF_PHONE_NUMBER', isEqualTo: phone)
            
            .get();

        if (query.docs.isNotEmpty) {
          matchedDoc = query.docs.first;
        }
      }

      if (matchedDoc == null && id.isNotEmpty) {
        final query = await FirebaseFirestore.instance
            .collection('STAFF_DETAILS')
            .where('STAFF_ID', isEqualTo: id)
            
            .get();

        if (query.docs.isNotEmpty) {
          matchedDoc = query.docs.first;
        }
      }

      if (matchedDoc == null) {
        final query = await FirebaseFirestore.instance
            .collection('STAFF_DETAILS')
            .where('STAFF_JOB_ROLE', isEqualTo: 'Cashier')
            
            .get();

        if (query.docs.isNotEmpty) {
          matchedDoc = query.docs.first;
        }
      }

      if (_disposed) return;

      if (matchedDoc != null) {
        _profileModel = CashierProfileModel.fromMap(matchedDoc.data());
      } else {
        _profileModel = CashierProfileModel(
          fullName: userName?.isNotEmpty == true
              ? userName!
              : (prefs.getString('userName') ?? 'Cashier'),
          empId: prefs.getString('employeeId') ?? 'N/A',
          loginNumber: phone.isNotEmpty ? phone : 'N/A',
          designation: prefs.getString('job_role') ?? 'Cashier',
          region: prefs.getString('region') ?? 'N/A',
          imageStr: prefs.getString('staffImage') ??
              prefs.getString('userImage'),
        );
      }
    } catch (e) {
      print('Error in CashierProfileProvider.fetchProfile: $e');
      if (!_disposed) {
        _errorMessage = 'Failed to load profile details.';
      }
    } finally {
      if (!_disposed) {
        _isLoading = false;
        notifyListeners();
      }
    }
  }

  Future<void> logout(BuildContext context) async {
    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );

      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      _profileModel = null;
      if (context.mounted) {
        Provider.of<AuthProviderForCashier>(context, listen: false).resetAuthState();
      }
      if (context.mounted) {
        Navigator.of(context).pop();
        pushAndRemoveUntil(LoginScreenForCashier(), context);
      }
    } catch (e) {
      if (context.mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error logging out: ${e.toString()}')),
        );
      }
    }
  }
}
