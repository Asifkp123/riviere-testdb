import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../modalClass/cc_manager_profile_model.dart';
import 'authProviderForCashier.dart';
import '../views/LoginScreen/loginScreenForCustomerCareManager.dart';
import 'package:riviere/Constants/my_functions.dart';

class CCManagerProfileProvider with ChangeNotifier {
  CCManagerProfileModel? _profileModel;
  bool _isLoading = false;
  String? _errorMessage;

  CCManagerProfileModel? get profileModel => _profileModel;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchProfile() async {
    _isLoading = true;
    _errorMessage = null;
    _profileModel = null;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('STAFF_ID') ?? prefs.getString('id') ?? "";
      final phone = prefs.getString('phone') ?? "";

      DocumentSnapshot<Map<String, dynamic>>? docSnap;

      if (userId.isNotEmpty) {
        final docRef = FirebaseFirestore.instance
            .collection('STAFF_DETAILS')
            .doc(userId);
        final snap = await docRef.get();
        if (snap.exists) {
          docSnap = snap;
        } else {
          final query = await FirebaseFirestore.instance
              .collection('STAFF_DETAILS')
              .where('STAFF_ID', isEqualTo: userId)
              .get();
          if (query.docs.isNotEmpty) {
            docSnap = query.docs.first;
          }
        }
      }

      if (docSnap == null && phone.isNotEmpty) {
        final query = await FirebaseFirestore.instance
            .collection('STAFF_DETAILS')
            .where('STAFF_PHONE_NUMBER', isEqualTo: phone)
            .get();
        if (query.docs.isNotEmpty) {
          docSnap = query.docs.first;
        }
      }

      if (docSnap != null && docSnap.data() != null) {
        _profileModel = CCManagerProfileModel.fromMap(docSnap.data()!);
      } else {
        _errorMessage = 'Failed to load profile details.';
      }
    } catch (e) {
      print('Error in CCManagerProfileProvider.fetchProfile: $e');
      _errorMessage = 'Failed to load profile details.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void logout(BuildContext context) async {
    final authPro = Provider.of<AuthProviderForCustomerCareManager>(context, listen: false);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    authPro.usernameController.clear();
    authPro.passwordController.clear();

    pushAndRemoveUntil(const LoginScreenForCustomerCareManager(), context);
  }
}
