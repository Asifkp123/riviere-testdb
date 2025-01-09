import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../Customer Care (Web)/Widgets/Container/waterCombinations_TransparentContainer.dart';

class PaymentDetailsCardWidget extends StatefulWidget {

  final double discount;

  const PaymentDetailsCardWidget({
    Key? key,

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
          child: Column(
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
                        '1 item',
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
                                text: '350 AED',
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
                _buildDetailRow('Price', '350 AED'),
                const SizedBox(height: 12),
                _buildDetailRow('Discount', '${widget.discount}'),
                const SizedBox(height: 12),
                _buildDetailRow('Delivery charge', 'Free', valueColor: Colors.green),
                const Divider(height: 32),
                _buildDetailRow(
                  'Total amount',
                  '350 AED',
                  isBold: true,
                ),
                sizedBoxHT15,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                          Text_Widget(text: "2 Items", fontSize: font11,fontweight: wt400,color: grey9B9B,),
                        sizedBoxHT5,
                        _isDropdownVisible?
                        RichText(
                          text: new TextSpan(
                            text: 'Total:',
                            style: DefaultTextStyle.of(context).style,
                            children: <TextSpan>[
                              new TextSpan(
                                  text: '350 AED',
                                  style: new TextStyle(fontWeight: wt500,fontSize: 17)),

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
                const SizedBox(height: 24),
                Center(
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
                    child: TextButton.icon(
                      onPressed: () {
                        // Add download functionality here
                      },
                      icon: const Icon(Icons.download, color: Color(0xFF3949AB)),
                      label: const Text(
                        'Download Invoice',
                        style: TextStyle(color: Color(0xFF3949AB)),
                      ),
                    ),
                  ),
                )
              ],
            ],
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