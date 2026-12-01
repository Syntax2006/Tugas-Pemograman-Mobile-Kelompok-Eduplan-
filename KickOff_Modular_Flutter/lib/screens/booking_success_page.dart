import 'package:flutter/material.dart';
import '../models/field.dart';
import '../theme/app_theme.dart';

class BookingSuccessPage extends StatelessWidget {
  final SoccerField field;
  final String date;
  final String time;

  const BookingSuccessPage({
    super.key,
    required this.field,
    required this.date,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 42,
                  backgroundColor: Color(0xFF20B66B),
                  child: Icon(Icons.check, color: Colors.white, size: 46),
                ),
                const SizedBox(height: 20),
                const Text('Booking Berhasil!', style: TextStyle(
                  fontSize: 25, fontWeight: FontWeight.w900,
                )),
                const SizedBox(height: 7),
                const Text(
                  'Jadwal main kamu sudah tercatat.',
                  style: TextStyle(color: AppColors.muted),
                ),
                const SizedBox(height: 22),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(17),
                  ),
                  child: Column(
                    children: [
                      const Text('KODE BOOKING', style: TextStyle(
                        color: AppColors.muted, fontSize: 11,
                      )),
                      const SizedBox(height: 5),
                      const Text('KS-DEMO-001', style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.w900,
                      )),
                      const Divider(height: 25),
                      Text(field.name, style: const TextStyle(
                        fontWeight: FontWeight.w900,
                      )),
                      Text('$date • $time', style: const TextStyle(
                        color: AppColors.muted,
                      )),
                      Text('Rp ${field.price}', style: const TextStyle(
                        color: AppColors.orange,
                        fontWeight: FontWeight.w900,
                      )),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => Navigator.popUntil(
                      context,
                      (route) => route.isFirst,
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.orange,
                      padding: const EdgeInsets.all(15),
                    ),
                    child: const Text('Kembali ke beranda'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
