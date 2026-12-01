import 'package:flutter/material.dart';
import '../store.dart';
import 'chat_screen.dart';

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = Store.i;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('الرسائل', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        for (final u in s.users)
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ListTile(
              leading: CircleAvatar(child: Text(u.name.characters.first)),
              title: Text(u.name),
              subtitle: Text(u.price == 0 ? 'رسائل مجانية' : 'رسالة مدفوعة: ${u.price} عملة'),
              trailing: u.price == 0
                  ? null
                  : const Icon(Icons.monetization_on, color: Colors.amber),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ChatScreen(user: u)),
              ),
            ),
          ),
      ],
    );
  }
}
