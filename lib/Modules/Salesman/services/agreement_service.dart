import 'package:flutter/material.dart';
import '../../../Constants/my_functions.dart';
import '../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../Sales Executive/models/customerDetailsModel.dart';
import '../controllers/authProviderForSalesMan.dart';
import '../controllers/salesManProvider.dart';
import '../models/ticketPendingModel.dart';
import '../views/homeScreen/AgreementOtpVerification_Salesman.dart';

class AgreementService {
  final SalesManProvider salesmanPro;
  final AuthProviderForSalesMan authPro;
  final SalesExecutiveProvider salesExPro;

  AgreementService(
      this.salesmanPro,
      this.authPro,
      this.salesExPro,
      );

  Future<void> handleAgreement(
      BuildContext context, {
        required String category,
        required CustomerDetailsModel customerData,
        required String fromWhere,
        required String phoneOrderId,
        required String fromShiftLocation,
        required Function callNextReplacement,
      })
  async {
    switch (category) {
      case "Extra":
        await _handleExtra(context, customerData, fromWhere, phoneOrderId, fromShiftLocation, callNextReplacement);
        break;
      case "Return":
        await _handleReturn(context, customerData, fromWhere, phoneOrderId, fromShiftLocation, callNextReplacement);
        break;
      case "Lost":
        await _handleLost(context, customerData, fromWhere, phoneOrderId, fromShiftLocation, callNextReplacement);
        break;
      default:
        await _handleCancel(context, customerData, fromWhere, phoneOrderId, fromShiftLocation, callNextReplacement);
        break;
    }
  }

  Future<void> _verifyOrSendOtp(
      BuildContext context, {
        required String category,
        required String phoneNumber,
        required CustomerDetailsModel customerData,
        required String fromWhere,
        required String phoneOrderId,
        required String fromShiftLocation,
        required Function callNextReplacement,
      })
  async {

    if (authPro.fixedOtpList.contains("8590022047")) {
      print("if section Fixed OTP matched for 8590022047");
      callNextReplacement(
        AgreementOtpVerificationSalesManScreen(
          category: category,
          phoneNumber: "8590022047",
          customerDetailsModel: customerData,
          fromWhere: fromWhere,
          phoneOrderId: phoneOrderId,
          fromShiftLocation: fromShiftLocation,
        ),
        context,
      );
    } else {
      print("Sending OTP to elseseciton ${customerData.customerPhone}");
      salesmanPro.sendOTPForAgreement(
        context,
        customerData.customerPhone,
        // 'New',
        category,
        customerData,
        fromWhere,
        phoneOrderId,
        fromShiftLocation,
      );
    }
  }

  // ------------------------ CASE HANDLERS ------------------------

  Future<void> _handleExtra(
      BuildContext context,
      CustomerDetailsModel customerData,
      String fromWhere,
      String phoneOrderId,
      String fromShiftLocation,
      Function callNextReplacement,
      ) async {
    bool hasValidationErrors = false;

    // Check for missing plan selection
    if (salesExPro.extraAgreementAccessoriesList
        .any((element) => element.isSelected && element.plans.isEmpty)) {
      showSnackbar(context, "Please select product sale type");
      hasValidationErrors = true;
    }

    // Validate counts
    if (salesmanPro.extraFiveGallonDepositQty != 0 ||
        salesmanPro.extraFiveGallonFacilityQty != 0 ||
        salesmanPro.getSelectedExtraAgreementItems()
            .any((e) => e.isSelected && e.salesCount != 0)) {
      if (!hasValidationErrors) {
        await _verifyOrSendOtp(
          context,
          category: "Extra",
          phoneNumber: customerData.customerPhone,
          customerData: customerData,
          fromWhere: fromWhere,
          phoneOrderId: phoneOrderId,
          fromShiftLocation: fromShiftLocation,
          callNextReplacement: callNextReplacement,
        );
      }
    } else {
      showSnackbar(context, "Please add the extra agreement count");
    }
  }

  Future<void> _handleReturn(
      BuildContext context,
      CustomerDetailsModel customerData,
      String fromWhere,
      String phoneOrderId,
      String fromShiftLocation,
      Function callNextReplacement,
      )
  async {
    print("Handling Return Agreement");
    if (salesmanPro.fiveGallonReturnDeposit != 0 ||
        salesmanPro.fiveGallonReturnFacility != 0 ||
        salesmanPro.fiveGallonReturnFoc != 0 ||
        salesmanPro.getSelectedReturnAgreementItems()
            .any((e) => e.salesCount != 0)) {
      await _verifyOrSendOtp(
        context,
        category: "Return",
        phoneNumber: customerData.customerPhone,
        customerData: customerData,
        fromWhere: fromWhere,
        phoneOrderId: phoneOrderId,
        fromShiftLocation: fromShiftLocation,
        callNextReplacement: callNextReplacement,
      );
    } else {
      showSnackbar(context, "Please add the return agreement count");
    }
  }

  Future<void> _handleLost(
      BuildContext context,
      CustomerDetailsModel customerData,
      String fromWhere,
      String phoneOrderId,
      String fromShiftLocation,
      Function callNextReplacement,
      )
  async {
    if (salesmanPro.fiveGallonLostDeposit != 0 ||
        salesmanPro.fiveGallonLostFacility != 0 ||
        salesmanPro.lostFocQuantity != 0 ||
        salesmanPro.getSelectedLostAgreementItems()
            .any((e) => e.salesCount != 0)) {
      await _verifyOrSendOtp(
        context,
        category: "Lost",
        phoneNumber: customerData.customerPhone,
        customerData: customerData,
        fromWhere: fromWhere,
        phoneOrderId: phoneOrderId,
        fromShiftLocation: fromShiftLocation,
        callNextReplacement: callNextReplacement,
      );
    } else {
      showSnackbar(context, "Please add the lost agreement count");
    }
  }

  Future<void> _handleCancel(
      BuildContext context,
      CustomerDetailsModel customerData,
      String fromWhere,
      String phoneOrderId,
      String fromShiftLocation,
      Function callNextReplacement,
      )
  async {

    print("wwwwwwwwwwwwwwwwwwwwwwwwww ${salesmanPro.checkCompleteProductCancelled(customerData)}");
    if(salesmanPro.checkCompleteProductCancelled(customerData)){
      if (customerData.fiveGallonBottle.deposit != 0 ||
          customerData.fiveGallonBottle.facility != 0 ||
          salesmanPro.cancelledAccessoriesList
              .any((e) => e.salesCount != 0)) {
        if (salesmanPro.cancelRemarkController.text.trim().isEmpty) {
          showSnackbar(context, "Please enter remarks");
          return;
        }
        await _verifyOrSendOtp(
          context,
          category: "Cancel",
          phoneNumber: customerData.customerPhone,
          customerData: customerData,
          fromWhere: fromWhere,
          phoneOrderId: phoneOrderId,
          fromShiftLocation: fromShiftLocation,
          callNextReplacement: callNextReplacement,
        );
      } else {
        showSnackbar(context, "No agreement found");

      }
    }else{
      showSnackbar(context, "Cannot cancel. Five-gallon bottles or accessories are insufficient");
    }
  }
}
class AgreementServiceReturTask {
  final SalesManProvider salesmanPro;
  final AuthProviderForSalesMan authPro;
  final SalesExecutiveProvider salesExPro;

  AgreementServiceReturTask(
      this.salesmanPro,
      this.authPro,
      this.salesExPro,
      );

  Future<void> handleAgreement(
      BuildContext context, {
        required String category,
        required CustomerDetailsModel customerData,
        required String fromWhere,
        required String phoneOrderId,
        required String fromShiftLocation,
        required Function callNextReplacement,
      }) async {
    switch (category) {
      case "Extra":
        await _handleExtra(context, customerData, fromWhere, phoneOrderId, fromShiftLocation, callNextReplacement);
        break;
      case "Return":
        await _handleReturn(context, customerData, fromWhere, phoneOrderId, fromShiftLocation, callNextReplacement);
        break;
      case "Lost":
        await _handleLost(context, customerData, fromWhere, phoneOrderId, fromShiftLocation, callNextReplacement);
        break;
      default:
        await _handleCancel(context, customerData, fromWhere, phoneOrderId, fromShiftLocation, callNextReplacement);
        break;
    }
  }

  Future<void> _verifyOrSendOtp(
      BuildContext context, {
        required String category,
        required String phoneNumber,
        required CustomerDetailsModel customerData,
        required String fromWhere,
        required String phoneOrderId,
        required String fromShiftLocation,
        required Function callNextReplacement,
      })
  async {

    if (authPro.fixedOtpList.contains("8590022047")) {
      callNextReplacement(
        AgreementOtpVerificationSalesManScreen(
          category: category,
          phoneNumber: "8590022047",
          customerDetailsModel: customerData,
          fromWhere: fromWhere,
          phoneOrderId: phoneOrderId,
          fromShiftLocation: fromShiftLocation,
        ),
        context,
      );
    } else {
      salesmanPro.sendOTPForAgreement(
        context,
        customerData.customerPhone,
        // 'New',
        category,
        customerData,
        fromWhere,
        phoneOrderId,
        fromShiftLocation,
      );
    }
  }

  // ------------------------ CASE HANDLERS ------------------------

  Future<void> _handleExtra(
      BuildContext context,
      CustomerDetailsModel customerData,
      String fromWhere,
      String phoneOrderId,
      String fromShiftLocation,
      Function callNextReplacement,
      ) async {
    bool hasValidationErrors = false;

    // Check for missing plan selection
    if (salesExPro.extraAgreementAccessoriesList
        .any((element) => element.isSelected && element.plans.isEmpty)) {
      showSnackbar(context, "Please select product sale type");
      hasValidationErrors = true;
    }

    // Validate counts
    if (salesmanPro.extraFiveGallonDepositQty != 0 ||
        salesmanPro.extraFiveGallonFacilityQty != 0 ||
        salesmanPro.getSelectedExtraAgreementItems()
            .any((e) => e.isSelected && e.salesCount != 0)) {
      if (!hasValidationErrors) {
        await _verifyOrSendOtp(
          context,
          category: "Extra",
          phoneNumber: customerData.customerPhone,
          customerData: customerData,
          fromWhere: fromWhere,
          phoneOrderId: phoneOrderId,
          fromShiftLocation: fromShiftLocation,
          callNextReplacement: callNextReplacement,
        );
      }
    } else {
      showSnackbar(context, "Please add the extra agreement count");
    }
  }

  Future<void> _handleReturn(
      BuildContext context,
      CustomerDetailsModel customerData,
      String fromWhere,
      String phoneOrderId,
      String fromShiftLocation,
      Function callNextReplacement,
      ) async {
    if (salesmanPro.fiveGallonReturnDeposit != 0 ||
        salesmanPro.fiveGallonReturnFacility != 0 ||
        salesmanPro.getSelectedReturnAgreementItems()
            .any((e) => e.salesCount != 0)) {
      await _verifyOrSendOtp(
        context,
        category: "Return",
        phoneNumber: customerData.customerPhone,
        customerData: customerData,
        fromWhere: fromWhere,
        phoneOrderId: phoneOrderId,
        fromShiftLocation: fromShiftLocation,
        callNextReplacement: callNextReplacement,
      );
    } else {
      showSnackbar(context, "Please add the return agreement count");
    }
  }

  Future<void> _handleLost(
      BuildContext context,
      CustomerDetailsModel customerData,
      String fromWhere,
      String phoneOrderId,
      String fromShiftLocation,
      Function callNextReplacement,
      )
  async {
    if (salesmanPro.fiveGallonLostDeposit != 0 ||
        salesmanPro.fiveGallonLostFacility != 0 ||
        salesmanPro.lostFocQuantity != 0 ||
        salesmanPro.getSelectedLostAgreementItems()
            .any((e) => e.salesCount != 0)) {
      await _verifyOrSendOtp(
        context,
        category: "Lost",
        phoneNumber: customerData.customerPhone,
        customerData: customerData,
        fromWhere: fromWhere,
        phoneOrderId: phoneOrderId,
        fromShiftLocation: fromShiftLocation,
        callNextReplacement: callNextReplacement,
      );
    } else {
      showSnackbar(context, "Please add the lost agreement count");
    }
  }

  Future<void> _handleCancel(
      BuildContext context,
      CustomerDetailsModel customerData,
      String fromWhere,
      String phoneOrderId,
      String fromShiftLocation,
      Function callNextReplacement,
      )
  async {

    print("wwwwwwwwwwwwwwwwwwwwwwwwww ${salesmanPro.checkCompleteProductCancelled(customerData)}");
    if(salesmanPro.checkCompleteProductCancelled(customerData)){
      if (customerData.fiveGallonBottle.deposit != 0 ||
          customerData.fiveGallonBottle.facility != 0 ||
          salesmanPro.cancelledAccessoriesList
              .any((e) => e.salesCount != 0)) {
        if (salesmanPro.cancelRemarkController.text.trim().isEmpty) {
          showSnackbar(context, "Please enter remarks");
          return;
        }
        await _verifyOrSendOtp(
          context,
          category: "Cancel",
          phoneNumber: customerData.customerPhone,
          customerData: customerData,
          fromWhere: fromWhere,
          phoneOrderId: phoneOrderId,
          fromShiftLocation: fromShiftLocation,
          callNextReplacement: callNextReplacement,
        );
      } else {
        showSnackbar(context, "No agreement found");

      }
    }else{
      showSnackbar(context, "Cannot cancel. Five-gallon bottles or accessories are insufficient");
    }
  }
}



class AgreementServiceForLostAdjustment {
  final SalesManProvider salesmanPro;
  final AuthProviderForSalesMan authPro;
  final SalesExecutiveProvider salesExPro;
  final String? docId;
  final TicketModelSm task;

  AgreementServiceForLostAdjustment(
      this.salesmanPro,
      this.authPro,
      this.salesExPro,
      this.docId,
      this.task,
      );

  Future<void> handleAgreementForLostAdjustment(
      BuildContext context, {
        required String category,
        required CustomerDetailsModel customerData,
        required String fromWhere,
        required String phoneOrderId,
        required String fromShiftLocation,
        required Function callNextReplacement,
      }) async {
    switch (category) {
      case "Lost":
        await _handleLost(context, customerData, fromWhere, phoneOrderId, fromShiftLocation, callNextReplacement);
        break;
      default:
        await _handleCancel(context, customerData, fromWhere, phoneOrderId, fromShiftLocation, callNextReplacement);
        break;
    }
  }

  Future<void> _verifyOrSendOtp(
      BuildContext context, {
        required String category,
        required String phoneNumber,
        required CustomerDetailsModel customerData,
        required String fromWhere,
        required String phoneOrderId,
        required String fromShiftLocation,
        required Function callNextReplacement,
      }) async {

    if (authPro.fixedOtpList.contains("8590022047")) {
      callNextReplacement(
        AgreementOtpVerificationSalesManLostAd(
          category: category,
          phoneNumber: "8590022047",
          customerDetailsModel: customerData,
          fromWhere: fromWhere,
          phoneOrderId: phoneOrderId,
          fromShiftLocation: fromShiftLocation,
          docId: docId,task: task,
        ),
        context,
      );
    } else {
      salesmanPro.sendOTPForAgreement(
        context,
        customerData.customerPhone,
        // 'New',
        category,
        customerData,
        fromWhere,
        phoneOrderId,
        fromShiftLocation,
      );
    }
  }

  // ------------------------ CASE HANDLERS ------------------------


  // Future<void> _handleLost(
  //     BuildContext context,
  //     CustomerDetailsModel customerData,
  //     String fromWhere,
  //     String phoneOrderId,
  //     String fromShiftLocation,
  //     Function callNextReplacement,
  //     )
  // async {
  //   if (salesmanPro.fiveGallonLostDeposit != 0 ||
  //       salesmanPro.fiveGallonLostFacility != 0 ||
  //       salesmanPro.getSelectedLostAgreementItems()
  //           .any((e) => e.salesCount != 0)) {
  //     await _verifyOrSendOtp(
  //       context,
  //       category: "Lost",
  //       phoneNumber: customerData.customerPhone,
  //       customerData: customerData,
  //       fromWhere: fromWhere,
  //       phoneOrderId: phoneOrderId,
  //       fromShiftLocation: fromShiftLocation,
  //       callNextReplacement: callNextReplacement,
  //     );
  //   } else {
  //     showSnackbar(context, "Please add the lost agreement count");
  //   }
  // }


  Future<void> _handleLost(
      BuildContext context,
      CustomerDetailsModel customerData,
      String fromWhere,
      String phoneOrderId,
      String fromShiftLocation,
      Function callNextReplacement,
      )
  async {
    if (salesmanPro.fiveGallonLostDeposit != 0 ||
        salesmanPro.fiveGallonLostFacility != 0 ||
        salesmanPro.lostFocQuantity != 0 ||
        salesmanPro.getSelectedLostAgreementItems()
            .any((e) => e.salesCount != 0)) {
      await _verifyOrSendOtp(
        context,
        category: "Lost",
        phoneNumber: customerData.customerPhone,
        customerData: customerData,
        fromWhere: fromWhere,
        phoneOrderId: phoneOrderId,
        fromShiftLocation: fromShiftLocation,
        callNextReplacement: callNextReplacement,
      );
    } else {
      showSnackbar(context, "Please add the lost agreement count");
    }
  }

  Future<void> _handleCancel(
      BuildContext context,
      CustomerDetailsModel customerData,
      String fromWhere,
      String phoneOrderId,
      String fromShiftLocation,
      Function callNextReplacement,
      )
  async {

    print("wwwwwwwwwwwwwwwwwwwwwwwwww ${salesmanPro.checkCompleteProductCancelled(customerData)}");
    if(salesmanPro.checkCompleteProductCancelled(customerData)){
      if (customerData.fiveGallonBottle.deposit != 0 ||
          customerData.fiveGallonBottle.facility != 0 ||
          salesmanPro.cancelledAccessoriesList
              .any((e) => e.salesCount != 0)) {
        await _verifyOrSendOtp(
          context,
          category: "Cancel",
          phoneNumber: customerData.customerPhone,
          customerData: customerData,
          fromWhere: fromWhere,
          phoneOrderId: phoneOrderId,
          fromShiftLocation: fromShiftLocation,
          callNextReplacement: callNextReplacement,
        );
      } else {
        showSnackbar(context, "No agreement found");

      }
    }else{
      showSnackbar(context, "Cannot cancel. Five-gallon bottles or accessories are insufficient");
    }
  }
}
