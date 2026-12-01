import 'package:flutter/material.dart';
import '../store.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = Store.i;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('المحفظة', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Card(
          elevation: 0,
          color: Theme.of(context).colorScheme.primaryContainer,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('رصيدك'),
              Text('${s.coins} عملة',
                  style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('أرباح الرسائل المدفوعة: ${s.earned} عملة'),
            ]),
          ),
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: () => s.topUp(100),
          icon: const Icon(Icons.add),
          label: const Text('شحن 100 عملة (تجريبي)'),
        ),
        const SizedBox(height: 24),
        const Text('سعر رسالتك', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const Text('المبلغ الذي يدفعه الآخرون ليراسلوك. التطبيق يأخذ عمولة ${Store.feePercent}%.'),
        Slider(
          value: s.me.price.toDouble(),
          min: 0,
          max: 500,
          divisions: 50,
          label: s.me.price == 0 ? 'مجاني' : '${s.me.price}',
          onChanged: (v) => s.setMyPrice(v.round()),
        ),
        Center(child: Text(s.me.price == 0 ? 'رسائلك مجانية' : '${s.me.price} عملة لكل رسالة')),
        const SizedBox(height: 12),
        OutlinedButton(
          onPressed: s.me.price == 0 ? null : s.simulateIncoming,
          child: const Text('محاكاة استلام رسالة مدفوعة'),
        ),
      ],
    );
  }
}
