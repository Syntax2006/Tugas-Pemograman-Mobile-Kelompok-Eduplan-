import 'package:flutter/material.dart';
import '../data/sample_fields.dart';
import '../models/field.dart';
import '../theme/app_theme.dart';
import '../widgets/field_card.dart';
import '../widgets/feature_card.dart';

class HomePage extends StatelessWidget {
  final ValueChanged<SoccerField> onOpenField;
  final VoidCallback onSeeAll;

  const HomePage({
    super.key,
    required this.onOpenField,
    required this.onSeeAll,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 24),
      children: [
        Row(
          children: [
            const CircleAvatar(
              backgroundColor: AppColors.navy,
              child: Icon(Icons.sports_soccer, color: AppColors.orange),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('LOKASI KAMU', style: TextStyle(
                    color: AppColors.muted, fontSize: 10,
                    fontWeight: FontWeight.bold,
                  )),
                  Text('Batam, Indonesia', style: TextStyle(
                    fontWeight: FontWeight.w800,
                  )),
                ],
              ),
            ),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_none),
            ),
          ],
        ),
        const SizedBox(height: 22),
        const Text(
          'Saatnya turun ke lapangan! ⚽',
          style: TextStyle(
            fontSize: 23, fontWeight: FontWeight.w900,
            color: AppColors.navy,
          ),
        ),
        const SizedBox(height: 5),
        const Text(
          'Cari lapangan mini soccer dan booking dengan mudah.',
          style: TextStyle(color: AppColors.muted),
        ),
        const SizedBox(height: 17),
        TextField(
          decoration: InputDecoration(
            hintText: 'Cari lapangan atau lokasi...',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(19),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: const LinearGradient(
              colors: [AppColors.navy, Color(0xFF344A5E)],
            ),
          ),
          child: const Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('LET’S PLAY!', style: TextStyle(
                      color: AppColors.orange,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.2,
                    )),
                    SizedBox(height: 7),
                    Text('Satu lapangan,\nbanyak cerita.',
                      style: TextStyle(
                        color: Colors.white, fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text('Booking jadwal mainmu sekarang.',
                      style: TextStyle(color: Colors.white70, fontSize: 11),
                    ),
                  ],
                ),
              ),
              Icon(Icons.sports_soccer, size: 76, color: AppColors.orange),
            ],
          ),
        ),
        const SizedBox(height: 23),
        Row(
          children: [
            const Expanded(child: Text('Lapangan pilihan', style: TextStyle(
              fontSize: 18, fontWeight: FontWeight.w900,
            ))),
            TextButton(
              onPressed: onSeeAll,
              child: const Text('Lihat semua', style: TextStyle(
                color: AppColors.orange,
              )),
            ),
          ],
        ),
        SizedBox(
          height: 220,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: sampleFields.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final field = sampleFields[index];
              return SizedBox(
                width: 215,
                child: FieldCard(
                  field: field,
                  onTap: () => onOpenField(field),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 22),
        const Text('Booking tanpa ribet', style: TextStyle(
          fontSize: 17, fontWeight: FontWeight.w900,
        )),
        const SizedBox(height: 10),
        const Row(
          children: [
            FeatureCard(
              icon: Icons.calendar_month,
              title: 'Pilih jadwal',
              description: 'Atur tanggal & jam',
            ),
            SizedBox(width: 9),
            FeatureCard(
              icon: Icons.payments_outlined,
              title: 'Bayar mudah',
              description: 'Pilih metode bayar',
            ),
            SizedBox(width: 9),
            FeatureCard(
              icon: Icons.confirmation_number_outlined,
              title: 'Konfirmasi',
              description: 'Pesanan tercatat',
            ),
          ],
        ),
      ],
    );
  }
}
