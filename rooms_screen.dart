import 'package:flutter/material.dart';
import '../store.dart';

class RoomsScreen extends StatelessWidget {
  const RoomsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final rooms = Store.i.rooms;
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: rooms.length + 1,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (_, i) {
        if (i == 0) {
          return const Text('الغرف الشائعة',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold));
        }
        final r = rooms[i - 1];
        return Card(
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: ListTile(
            contentPadding: const EdgeInsets.all(14),
            leading: CircleAvatar(
              radius: 28,
              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
              child: const Icon(Icons.mic),
            ),
            title: Text(r.title, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text('المضيف: ${r.host}  •  Lv.${r.level}'),
            trailing: Row(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.graphic_eq, size: 18),
              const SizedBox(width: 4),
              Text('${r.listeners}'),
            ]),
            onTap: () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('الصوت المباشر يُضاف لاحقاً (Agora / LiveKit)')),
            ),
          ),
        );
      },
    );
  }
}
