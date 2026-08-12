import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/authProvider.dart';
import 'package:riviere/Modules/Admin(web)/views/LoginScreen/loginScreen.dart';
import '../model/admin_profile_model.dart';

class AdminProfileProvider with ChangeNotifier {
  AdminProfileModel? _profileModel;
  bool _isLoading = false;
  String? _errorMessage;

  AdminProfileModel? get profileModel => _profileModel;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchProfile({
    required BuildContext context,
    String? adminPhone,
    String? adminName,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final phone = (adminPhone != null && adminPhone.isNotEmpty)
          ? adminPhone
          : (prefs.getString('adminPhone') ?? prefs.getString('phone') ?? '');

      if (phone.isNotEmpty) {
        final query = await FirebaseFirestore.instance
            .collection('STAFF_DETAILS')
            .where('STAFF_PHONE_NUMBER', isEqualTo: phone)
            .limit(1)
            .get();

        if (query.docs.isNotEmpty) {
          _profileModel = AdminProfileModel.fromMap(query.docs.first.data());
        } else {
          _profileModel = AdminProfileModel(
            fullName: adminName?.isNotEmpty == true
                ? adminName!
                : (prefs.getString('adminName') ?? 'Admin'),
            empId: 'N/A',
            loginNumber: phone,
            designation: 'Admin',
            region: prefs.getString('adminRegion') ?? 'All Regions',
            imageStr: prefs.getString('adminImage'),
          );
        }
      } else {
        // Query STAFF_DETAILS for Admin role if phone is missing
        final query = await FirebaseFirestore.instance
            .collection('STAFF_DETAILS')
            .where('STAFF_JOB_ROLE', isEqualTo: 'Admin')
            .limit(1)
            .get();

        if (query.docs.isNotEmpty) {
          _profileModel = AdminProfileModel.fromMap(query.docs.first.data());
        } else {
          _profileModel = AdminProfileModel(
            fullName: adminName?.isNotEmpty == true ? adminName! : 'Admin',
            empId: 'N/A',
            loginNumber: 'N/A',
            designation: 'Admin',
            region: 'All Regions',
          );
        }
      }
    } catch (e) {
      print('Error in AdminProfileProvider.fetchProfile: $e');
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
          Provider.of<AuthProviderForAdmin>(context, listen: false);
      authProvider.notifyOtpSendValue(false);

      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('adminPhone');
      await prefs.remove('adminName');
      await prefs.remove('adminRegion');
      await prefs.remove('adminImage');
      await prefs.remove('adminId');

      _profileModel = null;

      if (context.mounted) {
        Navigator.of(context).pop();
        pushAndRemoveUntil(LoginScreenAdmin(), context);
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
