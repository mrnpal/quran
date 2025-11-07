import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:quran_app/data/models/memorize.dart';

class MemorizeService {
  final _db = FirebaseFirestore.instance;

  CollectionReference userMemorizes(String userId) =>
      _db.collection('users').doc(userId).collection('memorize');

  CollectionReference get allMemorizes => _db.collection('memorize');

  Future<void> addMemorizeRequest({
    required String userId,
    required String userName,
    required int surah,
    required String surahName,
    required int startAyah,
    required int endAyah,
  }) async {
    final data = {
      'surah': surah,
      'surahName': surahName,
      'startAyah': startAyah,
      'endAyah': endAyah,
      'status': 'pending',
      'userId': userId,
      'userName': userName,
      'note': '',
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    };
    await userMemorizes(userId).add(data);
  }

  Stream<List<Memorize>> streamUserMemorizes(String userId) {
    return userMemorizes(userId)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map(
          (snap) => snap.docs
              .map(
                (d) => Memorize.fromMap(d.id, d.data() as Map<String, dynamic>),
              )
              .toList(),
        );
  }

  // Stream pending requests for admins (collection group query)
  Stream<List<Memorize>> streamPendingRequests() {
    return _db
        .collectionGroup('memorize')
        .where('status', isEqualTo: 'pending')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map(
          (snap) =>
              snap.docs.map((d) => Memorize.fromMap(d.id, d.data())).toList(),
        );
  }

  // Approve request
  Future<void> approveRequest({
    required String userId,
    required String memorizeId,
    String adminNote = '',
  }) async {
    final ref = _db
        .collection('users')
        .doc(userId)
        .collection('memorize')
        .doc(memorizeId);

    await ref.update({'status': 'approved', 'note': adminNote});
  }

  // Reject request
  Future<void> rejectRequest({
    required String userId,
    required String memorizeId,
    String adminNote = '',
  }) async {
    final ref = _db
        .collection('users')
        .doc(userId)
        .collection('memorize')
        .doc(memorizeId);

    await ref.update({'status': 'rejected', 'note': adminNote});
  }

  // Helper: update note
  Future<void> addAdminNote({
    required String userId,
    required String memorizeId,
    required String note,
  }) async {
    final ref = _db
        .collection('users')
        .doc(userId)
        .collection('memorize')
        .doc(memorizeId);

    await ref.update({'note': note});
  }
}
