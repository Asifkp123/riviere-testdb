import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/driver_profile_model.dart';
import 'authProviderForDriver.dart';

class DriverProfileProvider with ChangeNotifier {
  DriverProfileModel? _profileModel;
  bool _isLoading = false;
  String? _errorMessage;

  DriverProfileModel? get profileModel => _profileModel;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchProfile() async {
    _isLoading = true;
    _errorMessage = null;
    _profileModel = null;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId =  prefs.getString('userId');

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
        _profileModel = DriverProfileModel.fromMap(doc.data());
      } else {
        _errorMessage = 'No profile details found.';
      }
    } catch (e) {
      debugPrint('Error in DriverProfileProvider.fetchProfile: $e');
      _errorMessage = 'Failed to load profile details.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void logout(BuildContext context) {
    final authPro = Provider.of<AuthProviderForDriver>(context, listen: false);
    authPro.logOutAlert(context);
  }
}
