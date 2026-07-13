import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/my_functions.dart';
import '../../../../../Customer Care (Web)/Widgets/Container/waterCombinations_TransparentContainer.dart';
import '../../../../../Sales Executive/controller/serviceAgreementControllerForSE.dart';
import '../../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../../../Salesman/controllers/salesManProvider.dart';
import '../../../../../Salesman/pdfGenerate/invoicePdfForSalesMan.dart';
import 'package:riviere/Modules/Customer%20App/Models/myOrdersModel.dart';
import 'package:provider/provider.dart';

class PaymentDetailsCardWidget extends StatefulWidget {
  List<OrderedProductModel> orderedProducts;
  List<BillProductModel?>? billedProducts;
  String orderStatus;
  num totalPrice;
  String billId;
  final double discount;
  CustomerDetailsModel customerData;

   PaymentDetailsCardWidget({
    Key? key,
   required this.orderedProducts,
   this.billedProducts,
   required this.orderStatus,
   required this.totalPrice,
   required this.billId,
   required this.customerData,
    this.discount = 0,
  }) : super(key: key);

  @override
  State<PaymentDetailsCardWidget> createState() => _PaymentDetailsCardState();
}

class _PaymentDetailsCardState extends State<PaymentDetailsCardWidget> {
  bool _isDropdownVisible = false;

  void _toggleDropdown() {
    setState(() {
      _isDropdownVisible = !_isDropdownVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _toggleDropdown,
      child: Card(
        color: whiteFFFF,
        margin: const EdgeInsets.all(16),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Consumer<CustomerProvider>(
            builder: (context2,custPro,_) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _isDropdownVisible
                          ?
                          sizedBoxHT5
                          :Text(
                            'Payment details',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: wt500,
                              fontSize: 17,
                              color: black1111,
                            ),
                          ),
                           SizedBox(height: 4),
                          Text(
                            '${widget.orderedProducts.length} item',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.grey,
                            ),
                          ),
                          sizedBoxHT5,
                          _isDropdownVisible
                              ?
                          Text(
                            'Payment details',
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: wt500,
                              fontSize: 17,
                              color: black1111,
                            ),
                          ):
                          sizedBoxHT5,
                          _isDropdownVisible?
                          sizedBoxHT5:
                          RichText(
                            text: new TextSpan(
                              text: 'Total:',
                              style: DefaultTextStyle.of(context).style,
                              children: <TextSpan>[
                                new TextSpan(
                                    text: ' ${custPro.phoneOrderedBill==null?widget.totalPrice:
                                    custPro.phoneOrderedBill?.totalSalesAmount.toStringAsFixed(2)} AED',
                                    style: new TextStyle(fontWeight: wt500,fontSize: 17)),

                              ],
                            ),
                          ),
                        ],
                      ),
                      _isDropdownVisible
                      ? sizedBoxHT5:
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _isDropdownVisible = !_isDropdownVisible;
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF3949AB),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(_isDropdownVisible ? 'Show Less' : 'Show More'),
                      ),
                    ],
                  ),
                  if (_isDropdownVisible) ...[
                    const SizedBox(height: 24),
                    _buildDetailRow('Price', '${custPro.phoneOrderedBill==null?widget.totalPrice:custPro.phoneOrderedBill?.totalSalesAmount.toStringAsFixed(2)} AED'),
                    const SizedBox(height: 12),
                    // _buildDetailRow('Discount', '${widget.discount}'),
                    // const SizedBox(height: 12),
                    _buildDetailRow('Delivery charge', 'Free', valueColor: Colors.green),
                    const Divider(height: 32),
                    _buildDetailRow(
                      'Total amount',
                      '${custPro.phoneOrderedBill==null?widget.totalPrice:custPro.phoneOrderedBill?.totalSalesAmount.toStringAsFixed(2)} AED',
                      isBold: true,
                    ),
                    sizedBoxHT15,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                              Text_Widget(text: "${custPro.phoneOrderedBill==null?widget.orderedProducts.length:widget.billedProducts?.length} Items", fontSize: font11,fontweight: wt400,color: grey9B9B,),
                            sizedBoxHT5,
                            _isDropdownVisible?
                            RichText(
                              text: TextSpan(
                                text: 'Total:',
                                style: DefaultTextStyle.of(context).style,
                                children: <TextSpan>[
                                  TextSpan(
                                      text: ' ${custPro.phoneOrderedBill==null?widget.totalPrice:custPro.phoneOrderedBill?.totalSalesAmount.toStringAsFixed(2)} AED',
                                      style: TextStyle(fontWeight: wt500,fontSize: 17)),

                                ],
                              ),
                            ):
                            sizedBoxHT5,
                          ],
                        ),
                        _isDropdownVisible
                            ?
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              _isDropdownVisible = !_isDropdownVisible;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF3949AB),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(_isDropdownVisible ? 'Show Less' : 'Show More'),
                        )
                            :sizedBoxHT5,
                      ],
                    ),
                    if(widget.orderStatus == "COMPLETED")const SizedBox(height: 24),
                    if(widget.orderStatus == "COMPLETED")Center(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(21),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.1),
                              spreadRadius: 1,
                              blurRadius: 4,
                              offset: const Offset(0, 2), // changes position of shadow
                            ),
                          ],
                        ),
                        child: Consumer2<SalesManProvider, ServiceAgreementProviderForSE>(
                            builder: (ctx, salesmanPro, agreementPro, _) {
                            final bool showDeliveryNote = !(widget.customerData.creditCustomerStatus == "PENDING" || (widget.customerData.creditCustomerStatus?.isEmpty ?? true));
                            return TextButton.icon(
                              onPressed: () {
                                runOnce((){
                                  agreementPro.isLoadingPdf(true);
                                  final combined = salesmanPro.isAgreementGenerated&&salesmanPro.shouldShowInvoice();

                                    InvoicePdfExport.generateAndSharePdfForCA(
                                      billedProduct: (widget.billedProducts ?? [])
                                          .whereType<BillProductModel>()
                                          .toList(),
                                      context: context,
                                      customerData: widget.customerData,
                                      billId: widget.billId,
                                      salesmanPro: Provider.of<SalesManProvider>(context, listen: false),
                                      totalAmount: '${custPro.phoneOrderedBill == null ? widget.totalPrice : custPro.phoneOrderedBill?.totalSalesAmount.toStringAsFixed(2)} AED',
                                      showDeliveryNote: showDeliveryNote,
                                    );
                              },);
                                },
                              icon: const Icon(Icons.download, color: Color(0xFF3949AB)),
                              label: agreementPro.isGeneratePdf?Center(child: SizedBox(
                                   height: 30,
                                  width: 30,
                                  child: CircularProgressIndicator(color: Color(0xFF3949AB),))): Text(
                                showDeliveryNote
                                    ? 'Download Delivery Note'
                                    : 'Download Invoice',
                                style: const TextStyle(color: Color(0xFF3949AB)),
                              ),
                            );
                          }
                        ),
                      ),
                    )
                  ],
                ],
              );
            }
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value,
      {bool isBold = false, Color? valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[600],
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            fontSize: isBold ? 16 : 14,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: valueColor ?? Colors.black,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            fontSize: isBold ? 16 : 14,
          ),
        ),
      ],
    );
  }
}
