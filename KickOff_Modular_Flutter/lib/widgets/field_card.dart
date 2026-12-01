import 'package:flutter/material.dart';
import '../models/field.dart';
import '../theme/app_theme.dart';
import 'field_art.dart';

class FieldCard extends StatelessWidget {
  final SoccerField field;
  final VoidCallback onTap;

  const FieldCard({
    super.key,
    required this.field,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox.shrink(),
            FieldArt(height: 112),
            const SizedBox(height: 8),
            Text(
              field.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w900),
            ),
            Row(
              children: [
                const Icon(Icons.star, color: AppColors.orange, size: 15),
                Text(
                  ' ${field.rating} • ${field.surface}',
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              'Rp ${field.price} / jam',
              style: const TextStyle(
                color: AppColors.orange,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
