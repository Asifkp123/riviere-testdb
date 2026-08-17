import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../modalClass/salesmanager_profile_model.dart';
import 'authProviderForSalesManager.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Riviere/Views/loginScreenForRiviere.dart';
class SalesManagerProfileProvider with ChangeNotifier {
  SalesManagerProfileModel? _profileModel;
  bool _isLoading = false;
  String? _errorMessage;

  SalesManagerProfileModel? get profileModel => _profileModel;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchProfile() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('userId');

      if (userId == null || userId.isEmpty) {
        _errorMessage = 'User ID not found.';
        return;
      }

      final query = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_ID', isEqualTo: userId)
          .limit(1)
          .get();

      if (query.docs.isNotEmpty) {
        _profileModel = SalesManagerProfileModel.fromMap(
          query.docs.first.data(),
        );
      } else {
        _errorMessage = 'Profile details not found.';
      }
    } catch (e) {
      debugPrint(
        'Error in SalesManagerProfileProvider.fetchProfile: $e',
      );
      _errorMessage = 'Failed to load profile details.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    final authPro =
        Provider.of<AuthProviderForSalesManager>(
      context,
      listen: false,
    );

    authPro.mobileController.clear();
    authPro.otpController.clear();

    pushAndRemoveUntil(
      const LoginScreenForRiviere(),
      context,
    );
  }
}