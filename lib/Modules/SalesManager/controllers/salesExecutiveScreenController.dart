import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SalesExecutiveScreenController with ChangeNotifier {
  String _selectedTab = 'Dashboard';

  String get selectedTab => _selectedTab;

  void selectTab(String tab) {
    _selectedTab = tab;
    notifyListeners();
  }

  String _driverScreenSelectedTab = 'Active';

  String get driverScreenSelectedTab => _driverScreenSelectedTab;
  void driverScreenSelectTab(String tab) {
    _driverScreenSelectedTab = tab;
    notifyListeners();
  }


  String _selectedCategory = "Enquiries";

  String get selectedCategory => _selectedCategory;

  void onCategorySelected(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  String _selectedPhoneOrderCategory = "Pending";
  String get selectedPhoneOrderCategory => _selectedPhoneOrderCategory;

   int _selectedPhoneOrderCategoryPageIndex = 0;
  int get selectedPhoneOrderCategoryIndex => _selectedPhoneOrderCategoryPageIndex;


  void setPhoneOrderCategory(String category) {
    _selectedPhoneOrderCategory = category;
    notifyListeners();
  }
  void setPageIndex(int index) {
    _selectedPhoneOrderCategoryPageIndex = index;
    notifyListeners();
  }

  // whatsApp Navigation Function

  Future<void> launchWhatsApp() async {
    try {
      final Uri whatsappUri = Uri.parse("whatsapp://send?phone=917034756547");

      if (!await launchUrl(whatsappUri,
          mode: LaunchMode.externalNonBrowserApplication)) {
        // If WhatsApp app fails, try web version
        final Uri webWhatsappUri = Uri.parse('https://wa.me/917034756547');
        if (!await launchUrl(webWhatsappUri,
            mode: LaunchMode.externalApplication)) {
          throw 'Erorr';
        }
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  // phone Navigation

  Future<void> launchPhoneDialer() async {
    try {
      final Uri phoneUri = Uri.parse("tel:+917994152461");
      if (!await launchUrl(phoneUri, mode: LaunchMode.externalApplication)) {
        throw 'Error launching phone dialer';
      }
    } catch (e) {
      print('Error:$e');
    }
  }

  // Method to launch Google

  Future<void> launchGoogleMaps() async {
    const String googleMapsUrl = "https://www.google.com/maps";

    if (await canLaunch(googleMapsUrl)) {
      await launch(googleMapsUrl);
    } else {
      throw "Could not open the map.";
    }
  }



}
