import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Modules/Customer%20App/Customer%20Controller/CustomerApp%20Controller.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/AlertBoxes/AlertBox_ProcessCompleted.dart';
import '../../../../../../Widgets/AlertBoxes/orderCancel_customerApp.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../Models/myOrdersModel.dart';
import '../../LoginCustomer/Views/Profile/PaymentDetailsCardWidget.dart';

class orderDetails_customerAppSub extends StatelessWidget {
  List<BillProductModel?>? billedProducts;
  List<OrderedProductModel> orderedProducts;
  String orderStatus;
  String billId;
  CustomerDetailsModel customerData;
  orderDetails_customerAppSub({super.key,this.billedProducts,required this.orderedProducts,required this.orderStatus,required this.billId,required this.customerData});

  @override
  Widget build(BuildContext context) {

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () {
            back(context);
          },
          icon: Icon(
            Icons.arrow_back_ios,
            size: 18,
          ),
        ),
        centerTitle: true,
        title: Text(
          'Order Details',
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontWeight: wt500,
            fontSize: width / 22.83,
          ),
        ),
        backgroundColor:Colors.grey.withOpacity(0.10),
      ),

      body: SafeArea(
        child: Consumer<CustomerProvider>(
          builder: (context1,custPro,_) {
            return SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
              ListView.builder(
                shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: orderedProducts.length,
                itemBuilder: (context, index) {
                  final product = orderedProducts[index];
                  return ListTile(
                    title: Row(
                      children: [
                        Text(product.name),
                        sizedBoxWT3,
                        Text(' ✕ ${product.quantity}'),
                      ],
                    ),
                    subtitle: Text(product.category,),
                    trailing: Text("${product.totalPrice} AED",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: cl000000
                    ),),
                  );
                },
              ),
              if (billedProducts != null && billedProducts!.isNotEmpty) ...[
                  sizedBoxHT10,
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Align(
                      // alignment: AlignmentGeometry.centerLeft,
                      child: Text('Delivered Products',style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        color: cl000000,
                        fontSize: 16,
                      ),
                        textAlign: TextAlign.left,
                      ),
                    ),
                  ),
                  // sizedBoxHT5,
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: billedProducts!.length,
                    itemBuilder: (context, index) {
                      final product = billedProducts![index];
                      return ListTile(
                        title: Row(
                          children: [
                            Text(product!.name),
                            sizedBoxWT3,
                            Text(' ✕ ${product.quantity}'),
                          ],
                        ),
                        subtitle: Text(product.category,),
                        trailing: Text("${product.productVatAmountTotal} AED",
                          style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: cl000000
                          ),),
                      );
                    },
                  ),
                  if (custPro.phoneOrderedBill!.filledFiveGallonBottle > 0)
                    ListTile(
                      title: Row(
                        children: [
                          const Text('Five Gallon Bottle'),
                          sizedBoxWT3,
                          Text(' ✕ ${custPro.phoneOrderedBill!.filledFiveGallonBottle}'),
                        ],
                      ),
                      subtitle: Text('Return: ${custPro.phoneOrderedBill!.returnBottles}'),
                      trailing: Text('${custPro.phoneOrderedBill!.totalFiveGallonBottlePrice} AED',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: cl000000,
                        ),
                      ),
                    ),
              ]
                ],
              ),
            );
          }
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: PaymentDetailsCardWidget(orderedProducts: orderedProducts,
          billedProducts: billedProducts,
          totalPrice: orderedProducts.fold(0.0, (sum, item) => sum + item.totalPrice,),
          orderStatus: orderStatus, billId: billId, customerData: customerData
        ,),
      ),
    );
  }
}
