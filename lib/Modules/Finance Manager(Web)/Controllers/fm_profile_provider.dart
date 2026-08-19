import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/loginScreen/loginScreenForFM.dart';
import 'package:riviere/Services/firestore_logger.dart';
import '../model/fm_profile_model.dart';

class FMProfileProvider with ChangeNotifier {
  FMProfileModel? _profileModel;
  bool _isLoading = false;
  String? _errorMessage;

  FMProfileModel? get profileModel => _profileModel;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchProfile({
    required BuildContext context,
    String? staffName,
    String? staffId,
  }) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchProfile',
    );
    print("🔥 [FM Telemetry] fetchProfile started (staffId=$staffId)");
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      final phone = prefs.getString('staffPhoneNumber') ??
          prefs.getString('phoneNumber') ??
          '';
      final id = staffId ?? prefs.getString('staffId') ?? '';

      QueryDocumentSnapshot<Map<String, dynamic>>? matchedDoc;

      if (phone.isNotEmpty) {
        final query = await FirebaseFirestore.instance
            .collection('STAFF_DETAILS')
            .where('STAFF_PHONE_NUMBER', isEqualTo: phone)
            .limit(1)
            .get();

        if (query.docs.isNotEmpty) {
          matchedDoc = query.docs.first;
        }
      }

      if (matchedDoc == null && id.isNotEmpty) {
        final query = await FirebaseFirestore.instance
            .collection('STAFF_DETAILS')
            .where('STAFF_ID', isEqualTo: id)
            .limit(1)
            .get();

        if (query.docs.isNotEmpty) {
          matchedDoc = query.docs.first;
        }
      }

      if (matchedDoc == null) {
        final query = await FirebaseFirestore.instance
            .collection('STAFF_DETAILS')
            .where('STAFF_JOB_ROLE', isEqualTo: 'Finance Manager')
            .limit(1)
            .get();

        if (query.docs.isNotEmpty) {
          matchedDoc = query.docs.first;
        }
      }

      if (matchedDoc != null) {
        _profileModel = FMProfileModel.fromMap(matchedDoc.data());
      } else {
        _profileModel = FMProfileModel(
          fullName: staffName?.isNotEmpty == true
              ? staffName!
              : (prefs.getString('staffName') ?? 'Finance Manager'),
          empId: prefs.getString('staffEmployeeId') ?? 'N/A',
          loginNumber: phone.isNotEmpty ? phone : 'N/A',
          designation:
              prefs.getString('staffJobRole') ?? 'Finance Manager',
          region: prefs.getString('staffRegion') ?? 'N/A',
          imageStr: prefs.getString('staffImage') ??
              prefs.getString('userImage'),
        );
      }
      print("✅ [FM Telemetry] fetchProfile completed: ${_profileModel?.fullName}");
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print('❌ [FM Telemetry] Error in FMProfileProvider.fetchProfile: $e');
      _errorMessage = 'Failed to load profile details.';
    } finally {
      _isLoading = false;
      notifyListeners();
      session.end();
    }
  }

  Future<void> logout(BuildContext context) async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'logout',
    );
    print("🔥 [FM Telemetry] logout started");
    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );

      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      _profileModel = null;
      print("✅ [FM Telemetry] logout completed");

      if (context.mounted) {
        Navigator.of(context).pop();
        pushAndRemoveUntil(LoginScreenForFM(), context);
      }
    } catch (e, st) {
      session.trackError(e.toString(), st);
      print("❌ [FM Telemetry] Error logging out: $e");
      if (context.mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error logging out: ${e.toString()}')),
        );
      }
    } finally {
      session.end();
    }
  }
}
