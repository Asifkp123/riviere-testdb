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
            suffixIcon: Icon(
              Icons.calendar_month,
              color: blue3F9D,
              size: 21,
            ),
            border: InputBorder.none,
            hintText: provider.vacationFromDate != null
                ? DateFormat('dd-MM-yyyy').format(provider.vacationFromDate!)
                : 'From Date *',
            hintStyle: TextStyle(
              color: provider.vacationFromDate == null ? Colors.red : null,
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red),
              borderRadius: BorderRadius.circular(14),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red),
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          validator: (value) {
            if (provider.vacationFromDate == null) {
              return 'Please select a start date';
            }
            return null;
          },
          onTap: () async {
            final DateTime? picked = await showDatePicker(
              context: context,
              initialDate: DateTime.now().add(Duration(days: 1)),
              firstDate: DateTime.now().add(Duration(days: 1)),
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
            hintText: provider.vacationNextDeliveryDate != null
                ? DateFormat('dd-MM-yyyy').format(provider.vacationNextDeliveryDate!)
                : 'Select Next Delivery Date *',
            hintStyle: TextStyle(
              color: provider.vacationNextDeliveryDate == null ? Colors.red : null,
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red),
              borderRadius: BorderRadius.circular(14),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red),
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          validator: (value) {
            if (provider.vacationNextDeliveryDate == null) {
              return 'Please select a next delivery date';
            }
            if (provider.vacationToDate != null &&
                provider.vacationNextDeliveryDate != null &&
                provider.vacationNextDeliveryDate!.isBefore(provider.vacationToDate!)) {
              return 'Next delivery date must be after vacation end date';
            }
            return null;
          },
          onTap: () async {
            if (provider.vacationToDate == null) {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                content: Text('Please select vacation date first'),
                backgroundColor: Colors.red,
              ));

            }else{
              final DateTime? picked = await showDatePicker(
                context: context,
                initialDate: provider.vacationToDate!.add(const Duration(days: 1)),
                firstDate: provider.vacationToDate!.add(const Duration(days: 1)),
                lastDate: DateTime.now().add(const Duration(days: 365)),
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
