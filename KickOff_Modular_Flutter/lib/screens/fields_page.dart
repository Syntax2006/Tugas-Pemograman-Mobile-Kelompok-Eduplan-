import 'package:flutter/material.dart';
import '../data/sample_fields.dart';
import '../models/field.dart';
import '../theme/app_theme.dart';
import '../widgets/field_art.dart';

class FieldsPage extends StatelessWidget {
  final ValueChanged<SoccerField> onOpenField;

  const FieldsPage({super.key, required this.onOpenField});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text('Cari Lapangan', style: TextStyle(
          fontSize: 24, fontWeight: FontWeight.w900,
        )),
        const Text(
          'Temukan venue mini soccer favoritmu.',
          style: TextStyle(color: AppColors.muted),
        ),
        const SizedBox(height: 15),
        TextField(
          decoration: InputDecoration(
            hintText: 'Nama lapangan atau area',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 15),
        ...sampleFields.map((field) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              onTap: () => onOpenField(field),
              borderRadius: BorderRadius.circular(17),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(17),
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 112, child: FieldArt(height: 100)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(field.name, style: const TextStyle(
                            fontWeight: FontWeight.w900,
                          )),
                          Text(field.location, style: const TextStyle(
                            color: AppColors.muted, fontSize: 11,
                          )),
                          Text(
                            '★ ${field.rating} • ${field.surface}',
                            style: const TextStyle(
                              color: AppColors.muted, fontSize: 11,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text('Rp ${field.price} / jam',
                            style: const TextStyle(
                              color: AppColors.orange,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: AppColors.muted),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
