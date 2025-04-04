import 'package:ant_design_flutter/ant_design_flutter.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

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
            border: InputBorder.none,
            hintText: provider.vacationFromDate != null
                ? DateFormat('dd-MM-yyyy').format(provider.vacationFromDate!)
                : 'Select From Date',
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
            final DateTime? picked = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime.now(),
              lastDate: DateTime.now().add(Duration(days: 365)),
            );
            if (picked != null) {
              provider.setVacationNextDeliveryDate(picked);
            }
          },
        );
      },
    );
  }
}