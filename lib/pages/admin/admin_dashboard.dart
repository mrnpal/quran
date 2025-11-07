import 'package:flutter/material.dart';
import '../../services/memorize_service.dart';
import 'package:quran_app/data/models/memorize.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Admin — Verifikasi Setoran')),
      body: StreamBuilder<List<Memorize>>(
        stream: MemorizeService().streamPendingRequests(),
        builder: (context, snapshot) {
          if (!snapshot.hasData)
            return Center(child: CircularProgressIndicator());
          final list = snapshot.data!;
          if (list.isEmpty)
            return Center(child: Text('Tidak ada permintaan baru'));

          return ListView.builder(
            itemCount: list.length,
            itemBuilder: (context, i) {
              final m = list[i];

              return Card(
                margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: ListTile(
                  title: Text(
                    '${m.userName} — ${m.surahName} ${m.startAyah}-${m.endAyah}',
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('User ID: ${m.userId}'),
                      Text(
                        'Waktu: ${DateTime.fromMillisecondsSinceEpoch(m.timestamp)}',
                      ),
                    ],
                  ),
                  isThreeLine: true,
                  trailing: PopupMenuButton<String>(
                    onSelected: (value) async {
                      if (value == 'approve') {
                        // important: memorize id belongs to subcollection; we need both userId and id
                        await MemorizeService().approveRequest(
                          userId: m.userId,
                          memorizeId: m.id,
                          adminNote: 'Bagus, lanjutkan',
                        );
                      } else if (value == 'reject') {
                        await MemorizeService().rejectRequest(
                          userId: m.userId,
                          memorizeId: m.id,
                          adminNote: 'Perbaiki tajwid',
                        );
                      }
                    },
                    itemBuilder: (_) => [
                      PopupMenuItem(value: 'approve', child: Text('Approve')),
                      PopupMenuItem(value: 'reject', child: Text('Reject')),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
