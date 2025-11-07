import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MurojaahRoomPage extends StatelessWidget {
  // nullable, aman dari error null
  final String? roomId = Get.arguments as String?;

  final currentUser = "uid123"; // TODO: ganti dengan FirebaseAuth

  MurojaahRoomPage({super.key});

  @override
  Widget build(BuildContext context) {
    if (roomId == null) {
      return Scaffold(
        appBar: AppBar(title: Text("Murojaah Live")),
        body: Center(child: Text("Room ID tidak ditemukan!")),
      );
    }

    final CollectionReference rooms = FirebaseFirestore.instance.collection(
      'murojaah_rooms',
    );

    return StreamBuilder<DocumentSnapshot>(
      stream: rooms.doc(roomId).snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData)
          return Scaffold(body: Center(child: CircularProgressIndicator()));

        if (!snapshot.data!.exists) {
          return Scaffold(body: Center(child: Text("Room tidak ditemukan")));
        }

        final data = snapshot.data!.data() as Map<String, dynamic>? ?? {};

        final participants = List<String>.from(data['participants'] ?? []);
        final String? activeReader = data['activeReader'] as String?;
        final String surah = data['surah'] as String? ?? "Unknown Surah";
        final int ayatStart = data['ayat_start'] as int? ?? 1;
        final int ayatEnd = data['ayat_end'] as int? ?? 1;

        final bool isActiveReader = activeReader == currentUser;

        return Scaffold(
          appBar: AppBar(title: Text("Murojaah Live - $surah")),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Info room
              Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Surah: $surah",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text("Ayat $ayatStart - $ayatEnd"),
                  ],
                ),
              ),

              // Tombol join jika belum gabung
              if (!participants.contains(currentUser))
                Padding(
                  padding: EdgeInsets.all(16),
                  child: ElevatedButton(
                    onPressed: () async {
                      await rooms.doc(roomId).update({
                        'participants': FieldValue.arrayUnion([currentUser]),
                      });
                    },
                    child: Text("Join Room"),
                  ),
                ),

              // List peserta
              Container(
                height: 80,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: participants.map((uid) {
                    return Container(
                      margin: EdgeInsets.symmetric(horizontal: 10),
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: uid == activeReader
                            ? Colors.orange[200]
                            : Colors.grey[200],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.person, size: 26),
                          Text(
                            uid == activeReader ? "$uid (Setor)" : uid,
                            style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),

              Divider(),

              // Tampilan ayat
              Expanded(
                child: isActiveReader
                    ? Center(
                        child: Text(
                          "🔒 Anda sedang setor\nAyat disembunyikan",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 18, color: Colors.grey),
                        ),
                      )
                    : _buildAyatBox(surah, ayatStart, ayatEnd),
              ),

              Divider(),

              // Tombol kontrol setor
              _buildControlButtons(rooms, activeReader),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAyatBox(String surah, int start, int end) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.amber[50],
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          "Ayat $start - $end\n\n(Tampilkan dari API Quran kamu)",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }

  Widget _buildControlButtons(CollectionReference rooms, String? activeReader) {
    final doc = rooms.doc(roomId);

    // Sedang setor → tombol selesai
    if (activeReader == currentUser) {
      return Padding(
        padding: EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: () async {
            await doc.update({'activeReader': null});
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.redAccent,
            minimumSize: Size.fromHeight(50),
          ),
          child: Text("Selesai Setor"),
        ),
      );
    }

    // Tidak ada yang setor → mulai setor
    if (activeReader == null) {
      return Padding(
        padding: EdgeInsets.all(16),
        child: ElevatedButton(
          onPressed: () async {
            await doc.update({'activeReader': currentUser});
          },
          style: ElevatedButton.styleFrom(minimumSize: Size.fromHeight(50)),
          child: Text("Mulai Setor"),
        ),
      );
    }

    // Ada yang sedang setor → disabled
    return Padding(
      padding: EdgeInsets.all(16),
      child: ElevatedButton(
        onPressed: null,
        style: ElevatedButton.styleFrom(minimumSize: Size.fromHeight(50)),
        child: Text("$activeReader sedang setor..."),
      ),
    );
  }
}
