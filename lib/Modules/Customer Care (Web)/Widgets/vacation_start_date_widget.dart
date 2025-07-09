import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../Constants/myColors.dart';
import '../../../Modules/Salesman/controllers/salesManProvider.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';

class VacationStartDateWidget extends StatelessWidget {
  const VacationStartDateWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, provider, child) {
        return TextFormField(
          readOnly: true,
          decoration: InputDecoration(
            suffixIcon:  Icon(
              Icons.calendar_month,
              color: blue3F9D,
              size: 21,
            ),

            border: InputBorder.none,
            hintText: provider.vacationFromDate != null
                ? DateFormat('dd-MM-yyyy').format(provider.vacationFromDate!)
                : ' From Date',
          ),
          onTap: () async {
            final DateTime? picked = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(Duration(days: 365)),
            );
            if (picked != null) {
              provider.setVacationFromDate(picked);
            }
          },
        );
      },
    );
  }
}
class VacationNextDeliveryDateWidget extends StatelessWidget {
  const VacationNextDeliveryDateWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, provider, child) {
        return TextFormField(
          readOnly: true,
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: provider.vacationNextDeliveryDate!= null
                ? DateFormat('dd-MM-yyyy').format(provider.vacationNextDeliveryDate!)
                : 'Select Next Delivery Date',
          ),
          onTap: () async {
            if (provider.vacationToDate == null) {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                content: Text('Please select vacation date first'),
                backgroundColor: Colors.red,
              ));

            }else{
              final DateTime? picked = await showDatePicker(
                context: context,
                initialDate: provider.vacationToDate!,
                firstDate: provider.vacationToDate!,
                lastDate: DateTime.now().add(Duration(days: 365)),
              );
              if (picked != null) {
                provider.setVacationNextDeliveryDate(picked);
              }
            }


          },
        );
      },
    );
  }
}