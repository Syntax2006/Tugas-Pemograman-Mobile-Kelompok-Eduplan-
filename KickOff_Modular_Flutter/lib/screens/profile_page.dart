import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/profile_tile.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text('Profil', style: TextStyle(
          fontSize: 24, fontWeight: FontWeight.w900,
        )),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(17),
          ),
          child: const Row(
            children: [
              CircleAvatar(
                radius: 29,
                backgroundColor: Color(0xFFFFE5D4),
                child: Icon(Icons.person, color: AppColors.orange, size: 34),
              ),
              SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Mini Soccer Player', style: TextStyle(
                    fontWeight: FontWeight.w900, fontSize: 16,
                  )),
                  Text('player@kickoff.id', style: TextStyle(
                    color: AppColors.muted, fontSize: 11,
                  )),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 15),
        const ProfileTile(icon: Icons.receipt_long, title: 'Pesanan Saya'),
        const ProfileTile(
          icon: Icons.account_balance_wallet_outlined,
          title: 'Metode Pembayaran',
        ),
        const ProfileTile(
          icon: Icons.notifications_none,
          title: 'Notifikasi',
        ),
        const ProfileTile(icon: Icons.help_outline, title: 'Bantuan'),
        const ProfileTile(icon: Icons.info_outline, title: 'Tentang KickOff'),
        const SizedBox(height: 20),
        const Center(
          child: Text(
            'KickOff • Demo UI v1.0.0',
            style: TextStyle(color: AppColors.muted, fontSize: 11),
          ),
        ),
      ],
    );
  }
}
