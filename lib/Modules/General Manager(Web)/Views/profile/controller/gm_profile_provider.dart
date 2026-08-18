import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/authProviderForGM.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/LoginScreen/loginScreenForGM.dart';
import '../model/gm_profile_model.dart';

class GMProfileProvider with ChangeNotifier {
  GMProfileModel? _profileModel;
  bool _isLoading = false;
  String? _errorMessage;

  GMProfileModel? get profileModel => _profileModel;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchProfile([BuildContext? context]) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      if (context != null) {
        final authProvider =
            Provider.of<AuthProviderForGM>(context, listen: false);
        if (authProvider.profileModel != null) {
          _profileModel = authProvider.profileModel;
          _isLoading = false;
          notifyListeners();
          return;
        }
      }

      final prefs = await SharedPreferences.getInstance();
      _profileModel = GMProfileModel(
        fullName: prefs.getString('userName') ?? 'General Manager',
        firstName: prefs.getString('firstName') ?? '',
        empId: prefs.getString('employeeId') ?? 'N/A',
        loginNumber: prefs.getString('phoneNumber') ?? 'N/A',
        designation: prefs.getString('job_role') ?? 'General Manager',
        region: prefs.getString('region') ?? 'N/A',
        imageStr: prefs.getString('staffImage') ??
            prefs.getString('userImage'),
      );
    } catch (e) {
      print('Error in GMProfileProvider.fetchProfile: $e');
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
          Provider.of<AuthProviderForGM>(context, listen: false);
      authProvider.notifyOtpSendValue(false);
      authProvider.profileModel = null;

      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      _profileModel = null;

      if (context.mounted) {
        Navigator.of(context).pop();
        pushAndRemoveUntil(LoginScreenForGM(), context);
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
