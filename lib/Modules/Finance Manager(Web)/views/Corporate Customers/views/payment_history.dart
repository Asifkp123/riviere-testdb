import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/dashboardScreenController.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Constants/fontWeights.dart';
import '../../../../Head Cashier/model/CorpurateCustomerListModel.dart';
import '../../../Controllers/financeManagerMainProvider.dart';
import '../../../model/modelClass.dart';

// class PaymentHistory extends StatelessWidget {
//   CorporateCustomerModel customer;
//   PaymentHistory({super.key, required this.customer});
//
//   @override
//   Widget build(BuildContext context) {
//     List<Map<String, String>> getPaymentHistory() {
//       List<Map<String, String>> payments = [];
//
//       if (customer.paymentUpdatedDate != null ||
//           customer.paymenMethod.isNotEmpty ||
//           customer.totalAmount > 0) {
//         payments.add({
//           "date": customer.paymentUpdatedDate != null
//               ? DateFormat('MM/dd/yyyy').format(customer.paymentUpdatedDate!)
//               : "N/A",
//           "method": customer.paymenMethod.isNotEmpty
//               ? customer.paymenMethod
//               : "N/A",
//           "amount": customer.totalAmount > 0
//               ? "${customer.totalAmount.toStringAsFixed(2)} AED"
//               : "0.0 AED",
//         });
//       }
//
//       return payments;
//     }
//     final paymentHistory = getPaymentHistory();
//
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 8),
//           child: Column(
//             children: [
//               _buildUserHeader(context, customer),
//               sizedBoxHT10,
//               _buildTableHeader(),
//               sizedBoxHT10,
//               Expanded(
//                 child: paymentHistory.isEmpty
//                     ? _buildNoDataWidget()
//                     : ListView.separated(
//                   padding: const EdgeInsets.all(16),
//                   itemCount: paymentHistory.length,
//                   separatorBuilder: (context, index) => const Divider(
//                     color: Color(0xFFE6E6E6),
//                     thickness: 1,
//                   ),
//                   itemBuilder: (context, index) {
//                     final payment = paymentHistory[index];
//                     return _buildPaymentItem(payment);
//                   },
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildNoDataWidget() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(
//             Icons.payment_outlined,
//             size: 64,
//             color: Colors.grey[400],
//           ),
//           SizedBox(height: 16),
//           Text_Widget(
//             text: 'No Payment History Found',
//             fontSize: 16,
//             fontweight: wt500,
//             color: Colors.grey[600]!,
//           ),
//           SizedBox(height: 8),
//           Text_Widget(
//             text: 'This customer has no payment history',
//             fontSize: 14,
//             fontweight: wt400,
//             color: Colors.grey[500]!,
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildUserHeader(BuildContext context, CorporateCustomerModel customer) {
//     final provider = Provider.of<DashboardScreenProvider>(context);
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: whiteFFFF,
//         borderRadius: BorderRadius.circular(14),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.1),
//             offset: const Offset(0, 4),
//             blurRadius: 4,
//             spreadRadius: -1,
//           ),
//           BoxShadow(
//             color: Colors.black.withOpacity(0.2),
//             offset: const Offset(0, 8),
//             blurRadius: 16,
//             spreadRadius: -2,
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           IconButton(
//               icon: const Icon(
//                 Icons.arrow_back_ios_new,
//                 size: 24,
//                 color: Color(0xff1C1B1F),
//               ),
//               onPressed: () {
//                 provider.backToPreviousCustomerScreen();
//               }),
//           sizedBoxWT10,
//           Image.asset(
//             'assets/images/user 2.png',
//             scale: 1.5,
//           ),
//           sizedBoxWT15,
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   customer.customerName,
//                   style: TextStyle(
//                       fontSize: 14, fontWeight: wt500, color: black1111),
//                 ),
//                 sizedBoxHT3,
//                 Text(
//                   customer.customerPhone,
//                   style: TextStyle(
//                       fontSize: 14, color: black1111, fontWeight: wt400),
//                 ),
//                 sizedBoxHT5,
//                 Container(
//                   padding: const EdgeInsets.only(
//                       top: 1, bottom: 1, left: 10, right: 10),
//                   decoration: BoxDecoration(
//                       color: blueF3FF, borderRadius: BorderRadius.circular(20)),
//                   child: Text_Widget(
//                     text: 'Corporate',
//                     fontSize: 12,
//                     fontweight: wt500,
//                     color: blue3F9D,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildTableHeader() {
//     return Container(
//       color: blueF3FF,
//       padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Expanded(
//             child: Text_Widget(
//               text: 'Date',
//               fontSize: 16,
//               fontweight: wt500,
//               color: black1111,
//             ),
//           ),
//           Expanded(
//             child: Text_Widget(
//               text: 'Method',
//               fontSize: 16,
//               fontweight: wt500,
//               color: black1111,
//             ),
//           ),
//           Expanded(
//             child: Text_Widget(
//               text: 'Amount',
//               fontSize: 16,
//               fontweight: wt500,
//               color: black1111,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildPaymentItem(Map<String, String> payment) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Expanded(
//             child: Text_Widget(
//               text: payment["date"] ?? "N/A",
//               fontSize: 12,
//               fontweight: wt500,
//               color: black1111,
//             ),
//           ),
//           Expanded(
//             child: Text_Widget(
//               text: payment["method"] ?? "N/A",
//               fontSize: 12,
//               fontweight: wt500,
//               color: black1111,
//             ),
//           ),
//           Expanded(
//             child: Text_Widget(
//               text: payment["amount"] ?? "0.0 AED",
//               fontSize: 12,
//               fontweight: wt500,
//               color: black1111,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }



class PaymentHistory extends StatelessWidget {
  final CorporateCustomerModel customer;
  PaymentHistory({super.key, required this.customer});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            children: [
              _buildUserHeader(context, customer),
              sizedBoxHT10,
              _buildTableHeader(),
              sizedBoxHT10,
              Expanded(
                child: Consumer<FinanaceManagerMainProvider>(
                  builder: (context, provider, child) {
                    if (provider.isLoadingPaymentHistory) {
                      return _buildLoadingWidget();
                    }

                    if (provider.paymentHistoryList.isEmpty) {
                      return _buildNoDataWidget();
                    }

                    return ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: provider.paymentHistoryList.length,
                      separatorBuilder: (context, index) => const Divider(
                        color: Color(0xFFE6E6E6),
                        thickness: 1,
                      ),
                      itemBuilder: (context, index) {
                        final payment = provider.paymentHistoryList[index];
                        return _buildPaymentItem(payment);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(color: blue3F9D),
          SizedBox(height: 16),
          Text_Widget(
            text: 'Loading Payment History...',
            fontSize: 16,
            fontweight: wt400,
            color: Colors.grey[600]!,
          ),
        ],
      ),
    );
  }

  Widget _buildNoDataWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.payment_outlined,
            size: 64,
            color: Colors.grey[400],
          ),
          SizedBox(height: 16),
          Text_Widget(
            text: 'No Payment History Found',
            fontSize: 16,
            fontweight: wt500,
            color: Colors.grey[600]!,
          ),
          SizedBox(height: 8),
          Text_Widget(
            text: 'This customer has no payment history',
            fontSize: 14,
            fontweight: wt400,
            color: Colors.grey[500]!,
          ),
        ],
      ),
    );
  }

  Widget _buildUserHeader(BuildContext context, CorporateCustomerModel customer) {
    final provider = Provider.of<DashboardScreenProvider>(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: whiteFFFF,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            offset: const Offset(0, 4),
            blurRadius: 4,
            spreadRadius: -1,
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            offset: const Offset(0, 8),
            blurRadius: 16,
            spreadRadius: -2,
          ),
        ],
      ),
      child: Row(
        children: [
          IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new,
                size: 24,
                color: Color(0xff1C1B1F),
              ),
              onPressed: () {
                provider.backToPreviousCustomerScreen();
              }),
          sizedBoxWT10,
          Image.asset(
            'assets/images/user 2.png',
            scale: 1.5,
          ),
          sizedBoxWT15,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  customer.customerName,
                  style: TextStyle(
                      fontSize: 14, fontWeight: wt500, color: black1111),
                ),
                sizedBoxHT3,
                Text(
                  customer.customerPhone,
                  style: TextStyle(
                      fontSize: 14, color: black1111, fontWeight: wt400),
                ),
                sizedBoxHT5,
                Container(
                  padding: const EdgeInsets.only(
                      top: 1, bottom: 1, left: 10, right: 10),
                  decoration: BoxDecoration(
                      color: blueF3FF, borderRadius: BorderRadius.circular(20)),
                  child: Text_Widget(
                    text: 'Corporate',
                    fontSize: 12,
                    fontweight: wt500,
                    color: blue3F9D,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTableHeader() {
    return Container(
      color: blueF3FF,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text_Widget(
              text: 'Date',
              fontSize: 14,
              fontweight: wt500,
              color: black1111,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text_Widget(
              text: 'Method',
              fontSize: 14,
              fontweight: wt500,
              color: black1111,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text_Widget(
              text: 'Amount',
              fontSize: 14,
              fontweight: wt500,
              color: black1111,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text_Widget(
              text: 'Status',
              fontSize: 14,
              fontweight: wt500,
              color: black1111,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text_Widget(
              text: 'Check No',
              fontSize: 14,
              fontweight: wt500,
              color: black1111,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentItem(PaymentHistoryModel payment) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text_Widget(
              text: payment.paymentUpdatedDate != null
                  ? DateFormat('dd/MM/yyyy').format(payment.paymentUpdatedDate!)
                  : "N/A",
              fontSize: 12,
              fontweight: wt400,
              color: black1111,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text_Widget(
              text: payment.paymentMethod.isNotEmpty
                  ? payment.paymentMethod
                  : "N/A",
              fontSize: 12,
              fontweight: wt400,
              color: black1111,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text_Widget(
              text: "${double.tryParse(payment.amount)?.abs() ?? 0.0} AED",
              fontSize: 12,
              fontweight: wt500,
              color: black1111,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text_Widget(
              text: payment.paymentStatus,
              fontSize: 12,
              fontweight: wt400,
              color: black1111,
            ),
          ),
          Expanded(
            flex: 2,
            child: Text_Widget(
              text: payment.checkNumber.isNotEmpty
                  ? payment.checkNumber
                  : "N/A",
              fontSize: 12,
              fontweight: wt400,
              color: black1111,
            ),
          ),
        ],
      ),
    );
  }
}
