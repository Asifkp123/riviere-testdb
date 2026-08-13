import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../controllers/authProviderForSalesMan.dart';
import '../model/salesman_profile_model.dart';

class SalesmanProfileProvider with ChangeNotifier {
  SalesmanProfileModel? _profileModel;
  bool _isLoading = false;
  String? _errorMessage;

  SalesmanProfileModel? get profileModel => _profileModel;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// Fetches the salesman profile using the userId stored in SharedPreferences.
  /// No additional parameters are needed.
  Future<void> fetchProfile() async {
    _isLoading = true;
    _errorMessage = null;
    _profileModel = null;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('userId');

      if (userId == null || userId.isEmpty) {
        _errorMessage = 'User ID not found in preferences.';
        return;
      }

      final query = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_ID', isEqualTo: userId)
          .get();

      if (query.docs.isNotEmpty) {
        final doc = query.docs.first;
        _profileModel = SalesmanProfileModel.fromMap(doc.data());
      } else {
        _errorMessage = 'No profile found for this user.';
      }
    } catch (e) {
      print('Error in SalesmanProfileProvider.fetchProfile: $e');
      _errorMessage = 'Failed to load profile details.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void logout(BuildContext context) {
    final authPro = Provider.of<AuthProviderForSalesMan>(context, listen: false);
    authPro.logOutAlert(context);
  }
}