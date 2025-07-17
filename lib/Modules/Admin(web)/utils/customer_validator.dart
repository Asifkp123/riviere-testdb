class CustomerValidator {
  static ValidationResult validateCustomerForm({
    required String customerType,
    required String region,
    required String route,
    required String location,
    required String customerName,
    required String mobileNumber,
    required String whatsappNumber,
    required String email,
    required String buildingName,
    required String buildingNumber,
    required String weeklyConsumption,
    required String currentSupplier,
  }) {
    // Required field validation
    if (customerType.isEmpty)
      return ValidationResult(false, 'Please select customer type');
    if (region.isEmpty) return ValidationResult(false, 'Please select region');
    if (route.isEmpty) return ValidationResult(false, 'Please select route');
    if (location.isEmpty)
      return ValidationResult(false, 'Please select location');
    if (customerName.isEmpty)
      return ValidationResult(false, 'Customer name is required');
    if (buildingName.isEmpty)
      return ValidationResult(false, 'Building name is required');

    // Mobile number validation

    if (mobileNumber.isEmpty) {
      return ValidationResult(false, 'Mobile number is required');
    } else if (!RegExp(r'^[0-9-]+$').hasMatch(mobileNumber)) {
      return ValidationResult(false, 'Invalid mobile number format');
    }

// WhatsApp number validation
    if (whatsappNumber.isNotEmpty &&
        !RegExp(r'^[0-9-]+$').hasMatch(whatsappNumber)) {
      return ValidationResult(false, 'Invalid WhatsApp number format');
    }

    // WhatsApp number validation


    // Email validation
    if (email.isNotEmpty &&
        !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      return ValidationResult(false, 'Invalid email format');
    }

    // Weekly consumption validation
    if (weeklyConsumption.isNotEmpty) {
      try {
        int consumption = int.parse(weeklyConsumption);
        if (consumption < 0) {
          return ValidationResult(
              false, 'Weekly consumption cannot be negative');
        }
      } catch (e) {
        return ValidationResult(false, 'Invalid weekly consumption value');
      }
    }

    // Building number validation
    if (buildingNumber.isEmpty) {
      return ValidationResult(false, 'Building number is required');
    }

    // Current supplier validation
    if (currentSupplier.isEmpty) {
      return ValidationResult(false, 'Please select current supplier');
    }

    return ValidationResult(true, '');
  }
}

class ValidationResult {
  final bool isValid;
  final String message;

  ValidationResult(this.isValid, this.message);
}
