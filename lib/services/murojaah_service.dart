import 'package:cloud_firestore/cloud_firestore.dart';

class MurojaahService {
  final CollectionReference rooms = FirebaseFirestore.instance.collection(
    'murojaah_rooms',
  );

  /// ✅ Membuat room baru
  Future<String> createRoom({
    required String name,
    required String createdBy,
    required String surah,
    required int ayatStart,
    required int ayatEnd,
  }) async {
    final roomData = {
      'name': name,
      'createdBy': createdBy,
      'surah': surah,
      'ayat_start': ayatStart,
      'ayat_end': ayatEnd,
      'activeReader': null,
      'isLive': true,
      'participants': [createdBy],
      'created_at': FieldValue.serverTimestamp(),
    };

    final docRef = await rooms.add(roomData);

    return docRef.id; // ✅ return roomId
  }

  /// ✅ Join room
  Future<void> joinRoom(String roomId, String uid) async {
    final docRef = rooms.doc(roomId);

    await docRef.update({
      'participants': FieldValue.arrayUnion([uid]),
    });
  }

  /// ✅ Leave room
  Future<void> leaveRoom(String roomId, String uid) async {
    final docRef = rooms.doc(roomId);

    await docRef.update({
      'participants': FieldValue.arrayRemove([uid]),
    });
  }
}
