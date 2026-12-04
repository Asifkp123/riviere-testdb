import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';

class PetBottleCheckbox_Widget extends StatelessWidget {
  const PetBottleCheckbox_Widget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesExecutiveProvider>(
      builder: (context, provider, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Transform.scale(
              scale: 0.9,
              child: Checkbox(
                value: provider.isPetBottleCustomer,
                onChanged: provider.isOneTimeCustomer
                    ? null
                    : (bool? value) {
                        provider.togglePetBottleCustomer(value!);
                      },
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
                activeColor: blue3F9D,
                checkColor: Colors.white,
                side: BorderSide(
                  color: provider.isOneTimeCustomer
                      ? grey9F9F.withOpacity(0.4)
                      : grey9F9F,
                ),
              ),
            ),
            GestureDetector(
              onTap: provider.isOneTimeCustomer
                  ? null
                  : () {
                      provider
                          .togglePetBottleCustomer(!provider.isPetBottleCustomer);
                    },
              child: Text(
                'Pet Bottle Customer',
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    color: provider.isOneTimeCustomer ? grey9F9F : black0000,
                    fontWeight: wt500,
                    fontSize: font12,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
class OneTimeCustomerCheckbox_Widget extends StatelessWidget {
  const OneTimeCustomerCheckbox_Widget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SalesExecutiveProvider>(
      builder: (context, provider, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Transform.scale(
              scale: 0.9,
              child: Checkbox(
                value: provider.isOneTimeCustomer,
                onChanged: (bool? value) {
                  provider.toggleOneTimeCustomer(value!);
                },
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
                activeColor: blue3F9D,
                checkColor: Colors.white,
                side: const BorderSide(color: grey9F9F),
              ),
            ),
            GestureDetector(
              onTap: () {
                provider.toggleOneTimeCustomer(!provider.isOneTimeCustomer);
              },
              child: Text(
                'One Time Customer',
                style: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    color: black0000,
                    fontWeight: wt500,
                    fontSize: font12,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}