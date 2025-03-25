import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../Modules/Salesman/controllers/salesManProvider.dart';
import '../Controllers/CustomerCareWebMainProvider.dart';

class VacationEndDateWidget extends StatelessWidget {
  const VacationEndDateWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, provider, child) {
        return TextFormField(
          readOnly: true,
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: provider.vacationToDate != null
                ? DateFormat('dd-MM-yyyy').format(provider.vacationToDate!)
                : 'Select To Date',
          ),
          onTap: () async {
            if (provider.vacationFromDate == null) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text('Please select from date first'),
                backgroundColor: Colors.red,
              ));
              return;
            }

            final DateTime? picked = await showDatePicker(
              context: context,
              initialDate: provider.vacationFromDate!.add(Duration(days: 1)),
              firstDate: provider.vacationFromDate!.add(Duration(days: 1)),
              lastDate: provider.vacationFromDate!.add(Duration(days: 365)),
            );
            if (picked != null) {
              provider.setVacationToDate(picked);
            }
          },
        );
      },
    );
  }
}
