import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';

import '../../../../Constants/myColors.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';

class AddBannerScreen extends StatelessWidget {
  const AddBannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     body: Column(
       children: [
         Consumer<AdminProvider>(
           builder: (context,addValue,_) {
             return Column(
               crossAxisAlignment: CrossAxisAlignment.center,
               children: [
                 SizedBox(height: 20),
                 Text("Upload Image",
                     style: TextStyle(
                       fontSize: 16,
                       color: Colors.black,
                       fontWeight: FontWeight.w700,
                     )),
                 SizedBox(height: 5),
                 Text("Image should be JPEG or PNG",
                     style: TextStyle(
                       fontSize: 12,
                       color: Colors.grey,
                       fontWeight: FontWeight.w500,
                     )),
                 Spacer(),
                 Padding(
                   padding: const EdgeInsets.symmetric(
                       horizontal: 10, vertical: 23),
                   child: DottedBorder(
                     color: Color(0xff5B5EFC),
                     strokeWidth: 2,
                     dashPattern: [15, 10],
                     borderType: BorderType.RRect,
                     child: Container(
                       width: double.infinity,
                       padding: EdgeInsets.symmetric(vertical: 34),
                       alignment: Alignment.center,
                       child: PrimaryButton_Widget(
                         text: "Browse file",
                         backgroundColor: blue8ED0,
                         borderColor: Color(0xff5B5EFC),
                         onPressed: () async {
                           await addValue.pickProductImage(context);
                         },
                       ),
                     ),
                   ),
                 ),
                 SizedBox(height: 10),
               ],
             );
           }
         )
       ],
     ),
    );
  }
}
