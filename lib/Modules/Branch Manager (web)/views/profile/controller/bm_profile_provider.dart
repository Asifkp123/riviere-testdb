import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/authProviderForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/LoginScreen/loginScreenForBM.dart';
import '../model/bm_profile_model.dart';

class BMProfileProvider with ChangeNotifier {
  BMProfileModel? _profileModel;
  bool _isLoading = false;
  String? _errorMessage;

  BMProfileModel? get profileModel => _profileModel;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchProfile(BuildContext context) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();

      final userid = prefs.getString('userId');
      final phone = prefs.getString('phoneNumber');

      if ((userid == null || userid.isEmpty) && (phone == null || phone.isEmpty)) {
        _errorMessage = 'User ID not found.';
        return;
      }

      QuerySnapshot<Map<String, dynamic>>? query;
      if (userid != null && userid.isNotEmpty) {
        query = await FirebaseFirestore.instance
            .collection('STAFF_DETAILS')
            .where('STAFF_ID', isEqualTo: userid)
            .limit(1)
            .get();
      }

      if ((query == null || query.docs.isEmpty) && phone != null && phone.isNotEmpty) {
        query = await FirebaseFirestore.instance
            .collection('STAFF_DETAILS')
            .where('STAFF_PHONE_NUMBER', isEqualTo: phone)
            .where('STAFF_JOB_ROLE', isEqualTo: 'Branch Manager')
            .limit(1)
            .get();
      }

      if (query != null && query.docs.isNotEmpty) {
        _profileModel = BMProfileModel.fromMap(
          query.docs.first.data(),
        );
      } else {
        _errorMessage = 'Branch Manager profile not found.';
      }
    } catch (e) {
      print('Error in BMProfileProvider.fetchProfile: $e');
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
        builder: (context) =>
            const Center(
              child: CircularProgressIndicator(),
            ),
      );

      final authProvider =
          Provider.of<AuthProviderForBM>(
        context,
        listen: false,
      );

      authProvider.notifyOtpSendValue(false);

      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      _profileModel = null;

      if (context.mounted) {
        Navigator.of(context).pop();

        pushAndRemoveUntil(
          LoginScreenForBM(),
          context,
        );
      }
    } catch (e) {
      if (context.mounted) {
        Navigator.of(context).pop();

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Error logging out: ${e.toString()}',
            ),
          ),
        );
      }
    }
  }
}