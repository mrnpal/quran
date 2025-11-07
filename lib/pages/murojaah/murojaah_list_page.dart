import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MurojaahRoomListPage extends StatelessWidget {
  final CollectionReference rooms = FirebaseFirestore.instance.collection(
    'murojaah_rooms',
  );

  final currentUser =
      "uid123"; // TODO: ganti FirebaseAuth.instance.currentUser!.uid

  MurojaahRoomListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Murojaah Live Rooms")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed('/murojaah-create');
        },
        child: Icon(Icons.add),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: rooms.orderBy('created_at', descending: true).snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData)
            return Center(child: CircularProgressIndicator());

          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return Center(child: Text("Belum ada room"));
          }

          return ListView(
            children: docs.map((doc) => _buildRoomItem(doc)).toList(),
          );
        },
      ),
    );
  }

  // ✅ Item card room + tombol Join/Masuk
  Widget _buildRoomItem(QueryDocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    final roomId = doc.id;

    final participants = List<String>.from(data['participants'] ?? []);
    final bool alreadyJoined = participants.contains(currentUser);

    return Card(
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: ListTile(
        title: Text("Surah: ${data['surah']}"),
        subtitle: Text("Ayat ${data['ayat_start']} - ${data['ayat_end']}"),
        trailing: ElevatedButton(
          onPressed: () async {
            if (!alreadyJoined) {
              await rooms.doc(roomId).update({
                'participants': FieldValue.arrayUnion([currentUser]),
              });
            }

            Get.toNamed('/murojaah-room', arguments: roomId);
          },
          child: Text(alreadyJoined ? "Masuk" : "Join"),
        ),
      ),
    );
  }
}
