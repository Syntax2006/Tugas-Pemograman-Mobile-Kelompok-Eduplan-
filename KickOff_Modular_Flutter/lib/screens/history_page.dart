import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/field_art.dart';

class HistoryPage extends StatelessWidget {
  final List<Map<String, String>> bookings;

  const HistoryPage({super.key, required this.bookings});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Text('Pesanan Saya', style: TextStyle(
          fontSize: 24, fontWeight: FontWeight.w900,
        )),
        const Text('Riwayat booking lapanganmu.',
          style: TextStyle(color: AppColors.muted),
        ),
        const SizedBox(height: 18),
        if (bookings.isEmpty)
          Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              children: [
                Icon(Icons.event_note, color: AppColors.orange, size: 48),
                SizedBox(height: 10),
                Text('Belum ada pesanan', style: TextStyle(
                  fontWeight: FontWeight.w900,
                )),
                Text('Booking lapangan pertamamu yuk!',
                  style: TextStyle(color: AppColors.muted),
                ),
              ],
            ),
          )
        else
          ...bookings.map((booking) {
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 82, child: FieldArt(height: 75)),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(booking['name'] ?? '',
                          style: const TextStyle(fontWeight: FontWeight.w900),
                        ),
                        Text(
                          '${booking['date']} • ${booking['time']}',
                          style: const TextStyle(
                            color: AppColors.muted, fontSize: 11,
                          ),
                        ),
                        Text('Rp ${booking['price']}',
                          style: const TextStyle(
                            color: AppColors.orange,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Chip(
                    label: Text('Aktif'),
                    side: BorderSide.none,
                    backgroundColor: Color(0xFFDDF7E8),
                  ),
                ],
              ),
            );
          }),
      ],
    );
  }
}
