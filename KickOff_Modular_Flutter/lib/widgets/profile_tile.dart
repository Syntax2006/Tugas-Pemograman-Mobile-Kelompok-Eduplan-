import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProfileTile extends StatelessWidget {
  final IconData icon;
  final String title;

  const ProfileTile({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
      ),
      child: ListTile(
        leading: Icon(icon, color: AppColors.orange),
        title: Text(title, style: const TextStyle(
          fontSize: 14, fontWeight: FontWeight.w600,
        )),
        trailing: const Icon(Icons.chevron_right, color: AppColors.muted),
        onTap: () {},
      ),
    );
  }
}
