import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Admin(web)/controllers/authProvider.dart';
import 'package:riviere/Modules/Admin(web)/views/LoginScreen/loginScreen.dart';
import 'package:riviere/Modules/Admin(web)/views/profile/model/admin_profile_model.dart';
import 'package:riviere/Modules/Customer%20App/views/LoginCustomer/Views/LoginCustomerController/LogInController.dart';
import 'package:riviere/Services/firestore_logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AdminProfileProvider with ChangeNotifier {
  AdminProfileModel? _profileModel;
  bool _isLoading = false;
  String? _errorMessage;
  bool _disposed = false;

  AdminProfileModel? get profileModel => _profileModel;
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

  Future<void> fetchProfile() async {
    if (_disposed) return;
    final session = FirestoreLogger.I.startSession(
      functionName: 'AdminProfileProvider.fetchProfile',
    );
    _isLoading = true;
    _errorMessage = null;
    if (WidgetsBinding.instance.schedulerPhase == SchedulerPhase.idle) {
      notifyListeners();
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        notifyListeners();
      });
    }

    try {
      final prefs = await SharedPreferences.getInstance();

      // Get only userId
      final userId = prefs.getString('userId') ?? prefs.getString('adminId') ?? '';

      if (userId.isEmpty) {
        if (!_disposed) {
          _errorMessage = 'User ID not found.';
        }
        return;
      }

      // Fetch profile using only STAFF_ID
      final query = await FirebaseFirestore.instance
          .collection('STAFF_DETAILS')
          .where('STAFF_ID', isEqualTo: userId)
          .limit(1)
          .get();
      session.trackRead('STAFF_DETAILS', 'query', query.docs.length);

      if (!_disposed) {
        if (query.docs.isNotEmpty) {
          _profileModel = AdminProfileModel.fromMap(
            query.docs.first.data(),
          );
        } else {
          _errorMessage = 'Profile not found.';
        }
      }
    } catch (e) {
      session.trackError(e.toString());
      print('Error in AdminProfileProvider.fetchProfile: $e');
      if (!_disposed) {
        _errorMessage = 'Failed to load profile details.';
      }
    } finally {
      session.end();
      if (!_disposed) {
        _isLoading = false;
        notifyListeners();
      }
    }
  }

  Future<void> logout(BuildContext context) async {
    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) =>
            const Center(child: CircularProgressIndicator()),
      );

      final authProvider =
          Provider.of<AuthProviderForAdmin>(
        context,
        listen: false,
      );

      authProvider.notifyOtpSendValue(false);
      authProvider.updateMobileNumber('');

      final loginProvider = Provider.of<LoginProvider>(
        context,
        listen: false,
      );
      loginProvider.loginPhoneController.clear();
      loginProvider.otpController.clear();
      loginProvider.showOtpWidForAdmin = false;
      loginProvider.otpLoader = false;
      loginProvider.notifyListeners();

      final prefs = await SharedPreferences.getInstance();

      await prefs.remove('STAFF_ID');
      await prefs.remove('userId');
      await prefs.remove('adminName');
      await prefs.remove('adminRegion');
      await prefs.remove('adminImage');
      await prefs.remove('adminId');

      _profileModel = null;

      if (context.mounted) {
        Navigator.of(context).pop();
        pushAndRemoveUntil(
          LoginScreenAdmin(),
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