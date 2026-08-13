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

  Future<void> fetchProfile(BuildContext context) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final storeManagerWebProvider =
          Provider.of<StoreManagerWebProvider>(context, listen: false);

      if (storeManagerWebProvider.currentStaffDetails != null) {
        _profileModel = StoreManagerProfileModel.fromStaffDetailsClass(
            storeManagerWebProvider.currentStaffDetails!);
      } else {
        final prefs = await SharedPreferences.getInstance();
        final savedPhone = prefs.getString('staffPhoneNumber') ?? '';

        if (savedPhone.isNotEmpty) {
          final query = await FirebaseFirestore.instance
              .collection('STAFF_DETAILS')
              .where('STAFF_PHONE_NUMBER', isEqualTo: savedPhone)
              .where('STAFF_JOB_ROLE', isEqualTo: 'Store Manager')

              .get();

          if (query.docs.isNotEmpty) {
            _profileModel =
                StoreManagerProfileModel.fromMap(query.docs.first.data());
          } else {
            final firstName = prefs.getString('STAFF_FIRST_NAME')?.trim();
            final staffName = prefs.getString('STAFF_NAME')?.trim() ?? prefs.getString('staffName')?.trim();
            final fullNameToUse = (firstName != null && firstName.isNotEmpty)
                ? firstName
                : (staffName ?? 'Store Manager');

            _profileModel = StoreManagerProfileModel(
              fullName: fullNameToUse,
              empId: 'N/A',
              loginNumber: savedPhone,
              designation: 'Store Manager',
              region: prefs.getString('staffRegionName') ?? 'N/A',
              imageStr: prefs.getString('staffImage') ??
                  prefs.getString('staffImageBase64') ??
                  prefs.getString('userImage'),
            );
          }
        } else {
          _profileModel = StoreManagerProfileModel(
            fullName: 'Store Manager',
            empId: 'N/A',
            loginNumber: 'N/A',
            designation: 'Store Manager',
            region: 'N/A',
          );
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
