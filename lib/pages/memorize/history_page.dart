import 'package:flutter/material.dart';
import '../../services/memorize_service.dart';
import '../../data/models/memorize.dart';

class HistoryPage extends StatelessWidget {
  // TODO: replace demo user id
  final String userId = 'demoUserId';

  HistoryPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Memorize>>(
      stream: MemorizeService().streamUserMemorizes(userId),
      builder: (context, snapshot) {
        if (!snapshot.hasData)
          return Center(child: CircularProgressIndicator());
        final list = snapshot.data!;

        if (list.isEmpty) return Center(child: Text('Belum ada setoran'));

        return ListView.builder(
          itemCount: list.length,
          itemBuilder: (context, i) {
            final m = list[i];
            return ListTile(
              title: Text('${m.surahName} — ${m.startAyah}-${m.endAyah}'),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Status: ${m.status}'),
                  if (m.note.isNotEmpty) Text('Catatan: ${m.note}'),
                ],
              ),
              trailing: Text(
                DateTime.fromMillisecondsSinceEpoch(
                  m.timestamp,
                ).toString().substring(0, 10),
              ),
            );
          },
        );
      },
    );
  }
}
