import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/authProviderForStoreManager.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/Controllers/store_manager_web_controller.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/views/LoginScreen/loginScreenForStoreManager.dart';
import '../model/profile_model.dart';

class StoreManagerProfileProvider with ChangeNotifier {
  StoreManagerProfileModel? _profileModel;
  bool _isLoading = false;
  String? _errorMessage;

  StoreManagerProfileModel? get profileModel => _profileModel;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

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
        _profileModel = StoreManagerProfileModel.fromMap(doc.data());
      } else {
        final doc = await FirebaseFirestore.instance
            .collection('STAFF_DETAILS')
            .doc(userId)
            .get();
        if (doc.exists && doc.data() != null) {
          _profileModel = StoreManagerProfileModel.fromMap(doc.data()!);
        } else {
          _errorMessage = 'No profile found for this user.';
        }
      }
    } catch (e) {
      print('Error in StoreManagerProfileProvider.fetchProfile: $e');
      _errorMessage = 'Failed to load profile details.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout(BuildContext context) async {
    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );

      final authProvider =
          Provider.of<AuthProviderForStoreManager>(context, listen: false);
      final storeManagerProvider =
          Provider.of<StoreManagerWebProvider>(context, listen: false);

      storeManagerProvider.currentStaffDetails = null;
      authProvider.resetState();

      _profileModel = null;

      if (context.mounted) {
        Navigator.of(context).pop();
        pushAndRemoveUntil(const LoginScreenForStoreManager(), context);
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

