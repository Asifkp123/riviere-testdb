import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../../Constants/myColors.dart';
import '../../../Customer Controller/CustomerApp Controller.dart';
import '../../../Models/subscribedCustomerModel.dart';
import '../../Login Screen/getOtpScreen.dart';

class SwitchAccountScreen extends StatelessWidget {
  final List<SubscribedCustomerModel> accounts;
  final String currentCustomerId;
  final bool isFromLogin;

  const SwitchAccountScreen({
    super.key,
    required this.accounts,
    required this.currentCustomerId,
    this.isFromLogin = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool isLoginFlow = isFromLogin || currentCustomerId.isEmpty;

    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),
      appBar: AppBar(
        title: Text(
          isLoginFlow ? "Select Account" : "Switch Account",
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: black1111,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 18, color: black1111),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            } else {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => Getotpscreen()),
                (route) => false,
              );
            }
          },
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Select an Account",
              style: GoogleFonts.poppins(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: black1111,
              ),
            ),
            const SizedBox(height: 10),

            // List of Accounts
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: accounts.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final account = accounts[index];
                final bool isCurrent = account.customerId == currentCustomerId;

                return _AccountCard(
                  account: account,
                  isCurrent: isCurrent,
                  isFromLogin: isLoginFlow,
                  onTap: () async {
                    if (isCurrent) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          backgroundColor: Color(0xff334155),
                          content: Text("You are already using this account."),
                          duration: Duration(milliseconds: 1500),
                        ),
                      );
                      return;
                    }

                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (ctx) => const Center(
                        child: CircularProgressIndicator(color: blue2C3F),
                      ),
                    );

                    final custPro = Provider.of<CustomerProvider>(context, listen: false);
                    await custPro.switchAccountTo(
                      context,
                      account,
                      isFromLogin: isLoginFlow,
                    );
                  },
                );
              },
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _AccountCard extends StatelessWidget {
  final SubscribedCustomerModel account;
  final bool isCurrent;
  final bool isFromLogin;
  final VoidCallback onTap;

  const _AccountCard({
    required this.account,
    required this.isCurrent,
    required this.isFromLogin,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isCurrent ? const Color(0xffF0F9FF) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isCurrent ? blue2C3F : Colors.grey.shade200,
            width: isCurrent ? 1.6 : 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isCurrent ? 0.06 : 0.03),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row: Name, Current Badge / Switch Action
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: isCurrent
                        ? blue2C3F
                        : const Color(0xffF1F5F9),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Icon(
                      Icons.person_pin_circle_rounded,
                      color: isCurrent ? Colors.white : const Color(0xff64748B),
                      size: 24,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              account.name,
                              style: GoogleFonts.poppins(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: black1111,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (isCurrent) ...[
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: const Color(0xffDCFCE7),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                    color: const Color(0xff86EFAC)),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.check_circle,
                                    size: 11,
                                    color: Color(0xff16A34A),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    "Active",
                                    style: GoogleFonts.poppins(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xff16A34A),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        (account.customerCode.trim().isNotEmpty && account.customerCode != '_')
                            ? "Code: ${account.customerCode}"
                            : "ID: ${account.customerId}",
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: grey9B9B,
                        ),
                      ),
                    ],
                  ),
                ),
                if (!isFromLogin && !isCurrent)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: blue2C3F.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: blue2C3F.withOpacity(0.2)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.swap_horiz_rounded,
                          size: 14,
                          color: blue2C3F,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          "Switch",
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: blue2C3F,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),

            const SizedBox(height: 14),
            const Divider(height: 1, color: Color(0xffF1F5F9)),
            const SizedBox(height: 12),

            // Detailed Fields: Region, Location, Building Name, Building Number, Floor, Room
            _DetailItem(
              icon: Icons.map_outlined,
              label: "Region",
              value: account.region,
            ),
            const SizedBox(height: 6),
            _DetailItem(
              icon: Icons.location_on_outlined,
              label: "Location",
              value: account.location,
            ),
            const SizedBox(height: 6),
            _DetailItem(
              icon: Icons.apartment_rounded,
              label: "Building Name",
              value: account.buildingName,
            ),
            const SizedBox(height: 6),
            _DetailItem(
              icon: Icons.tag_rounded,
              label: "Building Number",
              value: account.buildingNumber,
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: _DetailItem(
                    icon: Icons.stairs_outlined,
                    label: "Floor",
                    value: account.floor,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _DetailItem(
                    icon: Icons.meeting_room_outlined,
                    label: "Room",
                    value: account.roomNumber,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final String displayValue =
        (value.trim().isEmpty || value == '_') ? '-' : value.trim();

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 15, color: const Color(0xff64748B)),
        const SizedBox(width: 6),
        Text(
          "$label: ",
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: const Color(0xff64748B),
          ),
        ),
        Expanded(
          child: Text(
            displayValue,
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: black1111,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
