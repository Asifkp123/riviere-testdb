import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/Controllers/finance_manager_controllers.dart';
import 'package:riviere/Modules/Finance%20Manager(Web)/views/Corporate%20Customers/views/payment_history.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';


class CorporateCustomerDetailScreen extends StatelessWidget {
  const CorporateCustomerDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Column(
            children: [
              _buildCustomerDetailsCard(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCustomerDetailsCard(BuildContext context) {


    var width = MediaQuery.of(context).size.width;
    return Container(
      decoration: const BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Color(0x1A000000),
            offset: Offset(0, 4),
            blurRadius: 4,
            spreadRadius: -1,
          ),
          BoxShadow(
            color: Color(0x33000000),
            offset: Offset(0, 8),
            blurRadius: 16,
            spreadRadius: -2,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Consumer<FinanceManagerController>(
          builder: (context,value,child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTopSection(context),
                const SizedBox(height: 10),
                _buildCustomerInfoGrid(value.isExpanded),
                sizedBoxHT10,
                _buildViewLessButton(),
                sizedBoxHT10,
                _buildPaymentMethod(),
                sizedBoxHT5,
                PrimaryButton_Widget(text: 'Cash Received', onPressed: (){},width:width ,)

              ],
            );
          }
        ),
      ),
    );
  }

  Widget _buildTopSection(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _buildCompanyInfo(),
        _buildContactActions(),
        _buildPaymentHistoryButton(context),
      ],
    );
  }

  Widget _buildCompanyInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text_Widget(
          text: 'Tech Innovations Inc.',
          fontSize: 18,
          fontweight: wt500,
          color: black1111,
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
          decoration: BoxDecoration(
            color: blueF3FF,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text_Widget(
            text: 'Corporate Customer',
            fontSize: 12,
            fontweight: wt600,
            color: blue3F9D,
          ),
        ),
      ],
    );
  }

  Widget _buildContactActions() {
    return Row(
      children: [
        _buildIconButton('assets/whatsAppButton.png', scale: 2.8),
        const SizedBox(width: 20),
        _buildIconButton('assets/icons/phoneButton.png', scale: 4.5),
      ],
    );
  }

  Widget _buildIconButton(String assetPath, {double scale = 1.0}) {
    return GestureDetector(
      onTap: () {

      },
      child: Image.asset(
        assetPath,
        scale: scale,
      ),
    );
  }

  Widget _buildPaymentHistoryButton(BuildContext context) {
    return InkWell(
      onTap: (){
        callNext(const PaymentHistory(), context);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: blue8ED0,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text_Widget(
          text: 'Payment History',
          fontSize: 14,
          fontweight: wt400,
          color: whiteFFFF,
        ),
      ),
    );
  }

  Widget _buildCustomerInfoGrid(bool isExpanded) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildInfoColumn1(isExpanded)),
        const SizedBox(width: 40),
        Expanded(child: _buildInfoColumn2(isExpanded)),
        const SizedBox(width: 40),
        Expanded(child: _buildInfoColumn3(isExpanded)),
      ],
    );
  }

  Widget _buildInfoColumn1(bool isExpanded) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildInfoItem(
          label: 'Customer Status',
          value: 'Active',
          valueColor: greenCB00,
          valueWeight: wt700,
        ),
        const SizedBox(height: 20),
        _buildInfoItem(
          label: 'Phone Number 1',
          value: '+054 839 2339',
        ),
        const SizedBox(height: 10),
        _buildInfoItem(
          label: 'Phone Number 4',
          value: '+054 839 2339',
        ),
        if (isExpanded) ...[
          const SizedBox(height: 10),
          _buildInfoItem(
            label: 'Authority Name',
            value: 'Ali Abdullah',
          ),
          const SizedBox(height: 10),
          _buildInfoItem(
            label: 'Customer ID',
            value: '10250',
          ),
          const SizedBox(height: 10),
          _buildInfoItem(
            label: 'Email',
            value: 'customer@gmail.com',
          ),
          const SizedBox(height: 10),
          _buildInfoItem(
            label: 'Street Name',
            value: 'Street Name',
          ),
          const SizedBox(height: 10),
          _buildInfoItem(
            label: 'Sales Executive',
            value: 'Executive Name',
          ),
          const SizedBox(height: 10),
          _buildInfoItem(
            label: 'Building Number',
            value: '80',
          ),
          const SizedBox(height: 10),
          _buildInfoItem(
            label: 'Previous Supplier',
            value: 'Rainbow Water LLC',
          ),
        ],
      ],
    );
  }

  Widget _buildInfoColumn2(bool isExpanded) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildInfoItem(
          label: 'Weekly Average Consumption',
          value: '14',
          valueColor: blue8ED0,
          valueWeight: wt700,
        ),
        const SizedBox(height: 20),
        _buildInfoItem(
          label: 'Phone Number 2',
          value: '+054 839 2339',
        ),
        const SizedBox(height: 10),
        _buildInfoItem(
          label: 'WhatsApp Number',
          value: '+054 839 2339',
        ),
        if (isExpanded) ...[
          const SizedBox(height: 10),
          _buildInfoItem(
            label: 'Designation',
            value: 'Manager',
          ),
          const SizedBox(height: 10),
          _buildInfoItem(
            label: 'Service Day',
            value: 'Monday',
          ),
          const SizedBox(height: 10),
          _buildInfoItem(
            label: 'Emirates',
            value: 'Dubai',
          ),
          const SizedBox(height: 10),
          _buildInfoItem(
            label: 'Main Road',
            value: 'Main Road',
          ),
          const SizedBox(height: 10),
          _buildInfoItem(
            label: 'Salesman',
            value: 'Salesman Name',
          ),
          const SizedBox(height: 10),
          _buildInfoItem(
            label: 'Floor',
            value: '12',
          ),
          const SizedBox(height: 10),
          _buildInfoItem(
            label: 'Previous Weekly Consumption',
            value: '5',
          ),
        ],
      ],
    );
  }

  Widget _buildInfoColumn3(bool isExpanded) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildInfoItem(
          label: 'Customer Price',
          value: '4 AED',
          valueColor: blue3F9D,
          valueWeight: wt700,
        ),
        const SizedBox(height: 20),
        _buildInfoItem(
          label: 'Phone Number 3',
          value: '+054 839 2339',
        ),
        const SizedBox(height: 10),
        _buildInfoItem(
          label: 'Joined Date',
          value: '12-02-2022',
        ),
        if (isExpanded) ...[
          const SizedBox(height: 10),
          _buildInfoItem(
            label: 'Mobile Number',
            value: '+971 2-8765432',
          ),
          const SizedBox(height: 10),
          _buildInfoItem(
            label: 'Next Service Date',
            value: '10-12-2024',
          ),
          const SizedBox(height: 10),
          _buildInfoItem(
            label: 'Location',
            value: '12.401370, 75.716531',
            valueColor: blue8ED0,
          ),
          const SizedBox(height: 10),
          _buildInfoItem(
            label: 'Landmark',
            value: 'Landmark',
          ),
          const SizedBox(height: 10),
          _buildInfoItem(
            label: 'Building Name',
            value: 'Shadhiya STC Building',
          ),
          const SizedBox(height: 10),
          _buildInfoItem(
            label: 'Room Number',
            value: '313',
          ),
          const SizedBox(height: 10),
          _buildInfoItem(
            label: 'Route',
            value: '106',
          ),
        ],
      ],
    );
  }

  Widget _buildInfoItem({
    required String label,
    required String value,
    Color? labelColor,
    Color? valueColor,
    FontWeight? labelWeight,
    FontWeight? valueWeight,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text_Widget(
          text: label,
          fontSize: 12,
          fontweight: labelWeight ?? wt400,
          color: labelColor ?? grey9B9B,
        ),
        Text_Widget(
          text: value,
          fontSize: 14,
          fontweight: valueWeight ?? wt400,
          color: valueColor ?? black1111,
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget _buildViewLessButton() {
    return Consumer<FinanceManagerController>(
      builder: (context,value,child) {
        return GestureDetector(
          onTap: () {
            value.toggleExpansion();
          },
          child:   Container(
            padding: const EdgeInsets.only(top: 7,bottom: 7),
            decoration: BoxDecoration(
              color: whiteF4F4,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                value.isExpanded? Image.asset('assets/icons/compactModeIcon.png',color: blue3F9D,scale: 3.5,):Image.asset('assets/icons/ExpandModeIcon.png',scale: 3.5,),
                sizedBoxWT5,
                Text_Widget(text:  value.isExpanded?'View Less':'View More', fontSize: 16,fontweight: wt400,color: blue3F9D,),
              ],
            ),
          ),
        );
      }
    );
  }
  Widget _buildPaymentMethod(){
    return  Row(
      children: [
        Expanded(
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: blueF3FF,
                borderRadius: BorderRadius.circular(9),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x1A000000),
                    offset: Offset(0, 4),
                    blurRadius: 4,
                    spreadRadius: -1,
                  ),
                  BoxShadow(
                    color: Color(0x33000000),
                    offset: Offset(0, 8),
                    blurRadius: 16,
                    spreadRadius: -2,
                  ),
                ],

              ),
              child: Column(
                children: [
                  Text_Widget(text: '1500.00 AED', fontSize: 24,fontweight: wt500,color: black1111,),
                  Text_Widget(text: 'Received Amount', fontSize: 14,fontweight: wt500,color: grey9B9B,)
                ],
              ),
            )),
        sizedBoxWT10,
        Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text_Widget(text: 'Payment Method', fontSize: 14,fontweight: wt400,color: grey5454,),
                sizedBoxHT10,
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.only(top: 3,bottom: 3,left: 4,right: 14),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: grey9B9B)
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: grey9B9B)
                            ),
                          ),
                          sizedBoxWT5,
                          Text_Widget(text: 'Check', fontSize: 12,fontweight: wt400,color: grey5454,)
                        ],
                      ),
                    ),
                    sizedBoxWT10,
                    Container(
                      padding: const EdgeInsets.only(top: 3,bottom: 3,left: 4,right: 14),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: grey9B9B)
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: grey9B9B)
                            ),
                          ),
                          sizedBoxWT5,
                          Text_Widget(text: 'Bank Transfer', fontSize: 12,fontweight: wt400,color: grey5454,)
                        ],
                      ),
                    ),
                  ],
                ),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Enter a Check Number Here',
                    hintStyle: TextStyle(
                      fontSize: 14,
                      fontWeight: wt400,
                      color: grey5454
                    ),
                    border: const UnderlineInputBorder(),
                  ),
                )


              ],
            )
        )
      ],
    );
  }
}