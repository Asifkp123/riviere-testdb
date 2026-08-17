import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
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

  void setStaffDetails(StaffDetailsClass staffDetails) {
    _profileModel = GMProfileModel.fromStaffDetailsClass(staffDetails);
    _isLoading = false;
    _errorMessage = null;
    notifyListeners();
  }

  Future<void> fetchProfile([BuildContext? context]) async {
    // Return early if profileModel is already populated in memory
    if (_profileModel != null) return;

    // Check if AuthProviderForGM already holds in-memory StaffDetailsClass
    if (context != null) {
      try {
        final authProvider = Provider.of<AuthProviderForGM>(context, listen: false);
        if (authProvider.staffDetails != null) {
          setStaffDetails(authProvider.staffDetails!);
          return;
        }
      } catch (_) {}
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    /*
    // Previous duplicate query code from STAFF_DETAILS collection:
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId =
          prefs.getString('STAFF_ID') ?? prefs.getString('userId') ?? '';

      if (userId.isNotEmpty) {
        final query = await FirebaseFirestore.instance
            .collection('STAFF_DETAILS')
            .where('STAFF_ID', isEqualTo: userId)
            .get();

        if (query.docs.isNotEmpty) {
          _profileModel = GMProfileModel.fromMap(query.docs.first.data());
        } else {
          final phone = prefs.getString('phoneNumber') ??
              prefs.getString('staffPhoneNumber') ??
              '';
          if (phone.isNotEmpty) {
            final queryByPhone = await FirebaseFirestore.instance
                .collection('STAFF_DETAILS')
                .where('STAFF_PHONE_NUMBER', isEqualTo: phone)
                .limit(1)
                .get();
            if (queryByPhone.docs.isNotEmpty) {
              _profileModel =
                  GMProfileModel.fromMap(queryByPhone.docs.first.data());
            }
          }
        }
      } else {
        final phone = prefs.getString('phoneNumber') ??
            prefs.getString('staffPhoneNumber') ??
            '';
        if (phone.isNotEmpty) {
          final queryByPhone = await FirebaseFirestore.instance
              .collection('STAFF_DETAILS')
              .where('STAFF_PHONE_NUMBER', isEqualTo: phone)
              .limit(1)
              .get();
          if (queryByPhone.docs.isNotEmpty) {
            _profileModel =
                GMProfileModel.fromMap(queryByPhone.docs.first.data());
          }
        }
      }
    } catch (e) {
      print('Error in GMProfileProvider.fetchProfile: $e');
      _errorMessage = 'Failed to load profile details.';
    }
    */

    // Fallback: populate profileModel from SharedPreferences if still null
    try {
      final prefs = await SharedPreferences.getInstance();
      if (_profileModel == null) {
        _profileModel = GMProfileModel(
          fullName: prefs.getString('userName') ?? 'General Manager',
          empId: prefs.getString('employeeId') ?? 'N/A',
          loginNumber: prefs.getString('phoneNumber') ?? 'N/A',
          designation: prefs.getString('job_role') ?? 'General Manager',
          region: prefs.getString('region') ?? 'N/A',
          imageStr: prefs.getString('staffImage') ??
              prefs.getString('userImage'),
        );
      }
    } catch (e) {
      print('Error in GMProfileProvider.fetchProfile fallback: $e');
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
