import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:riviere/Services/firestore_logger.dart';

import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Head%20Cashier/views/LoginScreen/loginScreenForHC.dart';
import '../model/hc_profile_model.dart';

class HCProfileProvider with ChangeNotifier {
  HCProfileModel? _profileModel;
  bool _isLoading = false;
  String? _errorMessage;
  bool _disposed = false;

  HCProfileModel? get profileModel => _profileModel;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  @override
  void notifyListeners() {
    if (!_disposed) {
      super.notifyListeners();
    }
  }

  Future<void> fetchProfile({
    BuildContext? context,
    String? adminName,
    String? adminRegion,
  }) async {
    if (_disposed) return;
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchHCProfile',
    );
    print("🔥 [HC Telemetry] fetchHCProfile started");
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final phone = prefs.getString('staffPhoneNumber') ??
          prefs.getString('phoneNumber') ??
          '';

      if (phone.isNotEmpty) {
        session.trackQuery('STAFF_DETAILS', 'phone: $phone');
        final query = await FirebaseFirestore.instance
            .collection('STAFF_DETAILS')
            .where('STAFF_PHONE_NUMBER', isEqualTo: phone)
            
            .get();

        if (query.docs.isNotEmpty) {
          _profileModel = HCProfileModel.fromMap(query.docs.first.data());
        } else {
          _profileModel = HCProfileModel(
            fullName: adminName?.isNotEmpty == true
                ? adminName!
                : (prefs.getString('staffName') ?? 'Head Cashier'),
            empId: prefs.getString('staffEmployeeId') ?? 'N/A',
            loginNumber: phone,
            designation:
                prefs.getString('staffJobRole') ?? 'Head Cashier',
            region: adminRegion?.isNotEmpty == true
                ? adminRegion!
                : (prefs.getString('staffRegion') ?? 'N/A'),
            imageStr: prefs.getString('staffImage') ??
                prefs.getString('userImage'),
          );
        }
      } else {
        session.trackQuery('STAFF_DETAILS', 'jobRole: Head Cashier');
        final query = await FirebaseFirestore.instance
            .collection('STAFF_DETAILS')
            .where('STAFF_JOB_ROLE', isEqualTo: 'Head Cashier')
            
            .get();

        if (query.docs.isNotEmpty) {
          _profileModel = HCProfileModel.fromMap(query.docs.first.data());
        } else {
          _profileModel = HCProfileModel(
            fullName: adminName?.isNotEmpty == true ? adminName! : 'Head Cashier',
            empId: prefs.getString('staffEmployeeId') ?? 'N/A',
            loginNumber: 'N/A',
            designation: 'Head Cashier',
            region: adminRegion?.isNotEmpty == true ? adminRegion! : 'N/A',
          );
        }
      }
      print("✅ [HC Telemetry] fetchHCProfile completed successfully");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print('❌ [HC Telemetry] Error in HCProfileProvider.fetchProfile: $e');
      if (!_disposed) {
        _errorMessage = 'Failed to load profile details.';
      }
    } finally {
      if (!_disposed) {
        _isLoading = false;
        notifyListeners();
      }
      session.end();
    }
  }

  Future<void> logout(BuildContext context) async {
    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );

      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      _profileModel = null;

      if (context.mounted) {
        Navigator.of(context).pop();
        pushAndRemoveUntil(LoginScreenForHC(), context);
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
