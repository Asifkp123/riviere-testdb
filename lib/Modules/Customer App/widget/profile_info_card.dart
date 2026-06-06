import 'package:flutter/material.dart';

class ProfileField {
  final String title;
  final String value;

  const ProfileField({
    required this.title,
    required this.value,
  });
}

class ProfileCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<ProfileField> fields;

  const ProfileCard({
    super.key,
    required this.title,
    required this.icon,
    required this.fields,
  });

  @override
  Widget build(BuildContext context) {
    // final validFields = fields
    //     .where(
    //       (e) => e.title.trim().isNotEmpty && e.value.trim().isNotEmpty,
    //     )
    //     .toList();
    final validFields = fields.where((e) => e.title.trim().isNotEmpty).toList();
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            spreadRadius: 2,
            offset: const Offset(0, 0),
          ),
        ],
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          childrenPadding: const EdgeInsets.fromLTRB(
            16,
            0,
            16,
            20,
          ),
          leading: Container(
            height: 40,
            width: 40,
            decoration: const BoxDecoration(
              color: Color(0xFFF2F7FC),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: const Color(0xFF0284C7),
              size: 20,
            ),
          ),
          title: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          children: [
            for (int i = 0; i < validFields.length; i += 2)
              Padding(
                padding: EdgeInsets.only(
                  bottom: i + 2 < validFields.length ? 20 : 0,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _InfoItem(
                        title: validFields[i].title,
                        value: validFields[i].value,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: i + 1 < validFields.length
                          ? _InfoItem(
                              title: validFields[i + 1].title,
                              value: validFields[i + 1].value,
                            )
                          : const SizedBox(),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final String title;
  final String value;

  const _InfoItem({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            color: Color(0xFF737373),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
