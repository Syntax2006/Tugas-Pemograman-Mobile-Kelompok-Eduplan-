import 'package:flutter/material.dart';
import '../models/field.dart';
import '../theme/app_theme.dart';
import '../widgets/field_art.dart';
import 'booking_success_page.dart';

class BookingPage extends StatefulWidget {
  final SoccerField field;
  final void Function(String date, String time, String payment) onConfirm;

  const BookingPage({
    super.key,
    required this.field,
    required this.onConfirm,
  });

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  DateTime _date = DateTime.now().add(const Duration(days: 1));
  String _slot = '08.00 - 09.00';
  String _payment = 'E-Wallet';

  final List<String> _slots = [
    '08.00 - 09.00',
    '09.00 - 10.00',
    '10.00 - 11.00',
    '13.00 - 14.00',
    '14.00 - 15.00',
    '19.00 - 20.00',
    '20.00 - 21.00',
    '21.00 - 22.00',
  ];

  String get _dateText =>
      '${_date.day.toString().padLeft(2, '0')}/'
      '${_date.month.toString().padLeft(2, '0')}/${_date.year}';

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
    );
    if (picked != null) {
      setState(() => _date = picked);
    }
  }

  void _confirmBooking() {
    widget.onConfirm(_dateText, _slot, _payment);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => BookingSuccessPage(
          field: widget.field,
          date: _dateText,
          time: _slot,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Booking Jadwal')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                const SizedBox(width: 85, child: FieldArt(height: 75)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(widget.field.name, style: const TextStyle(
                        fontWeight: FontWeight.w900,
                      )),
                      Text(widget.field.location, style: const TextStyle(
                        color: AppColors.muted, fontSize: 11,
                      )),
                      Text('Rp ${widget.field.price}/jam',
                        style: const TextStyle(
                          color: AppColors.orange,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text('Pilih tanggal', style: TextStyle(
            fontWeight: FontWeight.w900,
          )),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: _pickDate,
            icon: const Icon(Icons.calendar_month),
            label: Text(_dateText),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.all(14),
              foregroundColor: AppColors.navy,
              backgroundColor: Colors.white,
            ),
          ),
          const SizedBox(height: 19),
          const Text('Pilih jam bermain', style: TextStyle(
            fontWeight: FontWeight.w900,
          )),
          const SizedBox(height: 9),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _slots.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 9,
              crossAxisSpacing: 9,
              childAspectRatio: 2.8,
            ),
            itemBuilder: (context, index) {
              final slot = _slots[index];
              final isSelected = _slot == slot;
              return OutlinedButton(
                onPressed: () => setState(() => _slot = slot),
                style: OutlinedButton.styleFrom(
                  backgroundColor: isSelected ? AppColors.orange : Colors.white,
                  foregroundColor: isSelected ? Colors.white : AppColors.navy,
                  side: BorderSide(
                    color: isSelected
                        ? AppColors.orange
                        : const Color(0xFFE0E4E8),
                  ),
                ),
                child: Text(slot),
              );
            },
          ),
          const SizedBox(height: 19),
          const Text('Metode pembayaran', style: TextStyle(
            fontWeight: FontWeight.w900,
          )),
          ...['E-Wallet', 'Transfer Bank', 'Bayar di tempat'].map((method) {
            return RadioListTile<String>(
              value: method,
              groupValue: _payment,
              activeColor: AppColors.orange,
              title: Text(method, style: const TextStyle(fontSize: 14)),
              contentPadding: EdgeInsets.zero,
              onChanged: (value) {
                if (value != null) setState(() => _payment = value);
              },
            );
          }),
          const Divider(height: 25),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total (1 jam)', style: TextStyle(
                fontWeight: FontWeight.bold,
              )),
              Text('Rp ${widget.field.price}', style: const TextStyle(
                color: AppColors.orange,
                fontWeight: FontWeight.w900,
                fontSize: 20,
              )),
            ],
          ),
          const SizedBox(height: 17),
          FilledButton(
            onPressed: _confirmBooking,
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.orange,
              padding: const EdgeInsets.all(16),
            ),
            child: const Text('Konfirmasi booking'),
          ),
          const SizedBox(height: 8),
          const Text(
            'Demo UI: pembayaran belum memproses transaksi sungguhan.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.muted, fontSize: 10),
          ),
        ],
      ),
    );
  }
}
