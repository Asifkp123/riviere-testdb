import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../Controllers/cashier_profile_provider.dart';
import '../../models/cashier_profile_model.dart';

class CashierProfileScreen extends StatefulWidget {
  final String? userName;
  final String? userPhone;
  final String? userId;

  const CashierProfileScreen({
    super.key,
    this.userName,
    this.userPhone,
    this.userId,
  });

  @override
  State<CashierProfileScreen> createState() => _CashierProfileScreenState();
}

class _CashierProfileScreenState extends State<CashierProfileScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider =
          Provider.of<CashierProfileProvider>(context, listen: false);
      if (provider.profileModel == null &&
          !provider.isLoading &&
          provider.errorMessage == null) {
        provider.fetchProfile(
          context: context,
          userPhone: widget.userPhone,
          userId: widget.userId,
          userName: widget.userName,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CashierProfileProvider>(
      builder: (context, provider, child) {

        if (provider.isLoading) {
          return const Scaffold(
            backgroundColor: Colors.white,
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (provider.errorMessage != null && provider.profileModel == null) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    provider.errorMessage!,
                    style: const TextStyle(color: Colors.red, fontSize: 16),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => provider.fetchProfile(
                      context: context,
                      userPhone: widget.userPhone,
                      userId: widget.userId,
                      userName: widget.userName,
                    ),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }

        final CashierProfileModel profile = provider.profileModel ??
            CashierProfileModel(
              fullName: widget.userName ?? 'Cashier',
              empId: 'N/A',
              loginNumber: widget.userPhone ?? 'N/A',
              designation: 'Cashier',
              region: 'N/A',
            );

        return _buildProfileUI(context, provider, profile);
      },
    );
  }

  Widget _buildProfileImage(String imageStr) {
    String finalUrl = imageStr;
    if (imageStr.isNotEmpty) {
      if (kIsWeb && finalUrl.startsWith('http') && !finalUrl.contains('cors-anywhere')) {
        finalUrl = 'https://cors-anywhere-master-wyynhb4exq-uc.a.run.app/$finalUrl';
      }
      return Image.network(
        finalUrl,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return const Center(
            child: SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return Image.asset(
            'assets/person.png',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => const Icon(
              Icons.person,
              size: 45,
              color: Color(0xFF1E3A5F),
            ),
          );
        },
      );
    }
    return Image.asset(
      'assets/person.png',
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) => const Icon(
        Icons.person,
        size: 45,
        color: Color(0xFF1E3A5F),
      ),
    );
  }

  Widget _buildProfileUI(
    BuildContext context,
    CashierProfileProvider provider,
    CashierProfileModel profile,
  ) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Cashier Profile Details',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          ElevatedButton.icon(
            onPressed: () => provider.logout(context),
            icon: const Icon(Icons.logout, size: 18),
            label: const Text('Logout'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.red,
              elevation: 0,
              side: const BorderSide(color: Colors.red),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
          ),
          const SizedBox(width: 20),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Profile Card
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 650),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Colors.white, Color(0xFFEAF4FF)],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Avatar
                      Container(
                        width: 90,
                        height: 90,
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Color(0xFFD6E9FF),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 8,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: _buildProfileImage(profile.imageStr ?? ''),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        profile.displayName,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Divider(height: 32),
                      _infoTile(
                        icon: Icons.person_outline,
                        label: 'Full Name',
                        value: profile.fullName,
                      ),
                      const SizedBox(height: 16),
                      _infoTile(
                        icon: Icons.badge_outlined,
                        label: 'Emp ID',
                        value: profile.empId,
                      ),
                      const SizedBox(height: 16),
                      _infoTile(
                        icon: Icons.phone_android_outlined,
                        label: 'Login Number',
                        value: profile.loginNumber,
                      ),
                      const SizedBox(height: 16),
                      _infoTile(
                        icon: Icons.work_outline,
                        label: 'Designation',
                        value: profile.designation,
                      ),
                      const SizedBox(height: 16),
                      _infoTile(
                        icon: Icons.location_city_outlined,
                        label: 'Region Details',
                        value: profile.region,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoTile({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFFD6E9FF),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: const Color(0xFF1E3A5F), size: 20),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
