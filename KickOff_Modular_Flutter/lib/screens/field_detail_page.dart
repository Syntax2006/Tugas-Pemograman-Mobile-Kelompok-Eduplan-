import 'package:flutter/material.dart';
import '../models/field.dart';
import '../theme/app_theme.dart';
import '../widgets/facility_chip.dart';
import '../widgets/field_art.dart';

class FieldDetailPage extends StatelessWidget {
  final SoccerField field;
  final VoidCallback onBook;

  const FieldDetailPage({
    super.key,
    required this.field,
    required this.onBook,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Lapangan')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const FieldArt(height: 220),
          const SizedBox(height: 17),
          Text(field.name, style: const TextStyle(
            fontSize: 23, fontWeight: FontWeight.w900,
          )),
          Text('★ ${field.rating} • ${field.surface}',
            style: const TextStyle(color: AppColors.muted),
          ),
          const SizedBox(height: 9),
          Text('Rp ${field.price} / jam', style: const TextStyle(
            color: AppColors.orange, fontWeight: FontWeight.w900,
            fontSize: 21,
          )),
          const Divider(height: 30),
          const Text('Fasilitas venue', style: TextStyle(
            fontSize: 17, fontWeight: FontWeight.w900,
          )),
          const SizedBox(height: 10),
          const Wrap(
            spacing: 9,
            runSpacing: 9,
            children: [
              FacilityChip(icon: Icons.local_parking, label: 'Parkir'),
              FacilityChip(icon: Icons.wc, label: 'Toilet'),
              FacilityChip(icon: Icons.shower, label: 'Kamar mandi'),
              FacilityChip(icon: Icons.lightbulb_outline, label: 'Lampu malam'),
              FacilityChip(icon: Icons.chair_alt, label: 'Area tunggu'),
            ],
          ),
          const SizedBox(height: 22),
          const Text('Lokasi', style: TextStyle(
            fontSize: 17, fontWeight: FontWeight.w900,
          )),
          Text(field.location, style: const TextStyle(
            color: AppColors.muted,
          )),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: onBook,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.orange,
              padding: const EdgeInsets.all(16),
            ),
            child: const Text('Booking lapangan'),
          ),
        ],
      ),
    );
  }
}
