class Memorize {
  String id;
  int surah;
  String surahName;
  int startAyah;
  int endAyah;
  String status; // pending, approved, rejected
  String userId;
  String userName; // optional cached
  String note; // admin note
  int timestamp;


Memorize({
  required this.id,
  required this.surah,
  required this.surahName,
  required this.startAyah,
  required this.endAyah,
  required this.status,
  required this.userId,
  required this.userName,
  required this.note,
  required this.timestamp,
});


factory Memorize.fromMap(String id, Map<String, dynamic> m) {
return Memorize(
  id: id,
  surah: (m['surah'] ?? 0) as int,
  surahName: m['surahName'] ?? '',
  startAyah: (m['startAyah'] ?? 0) as int,
  endAyah: (m['endAyah'] ?? 0) as int,
  status: m['status'] ?? 'pending',
  userId: m['userId'] ?? '',
  userName: m['userName'] ?? '',
  note: m['note'] ?? '',
  timestamp: (m['timestamp'] ?? 0) as int,
  );
}


Map<String, dynamic> toMap() => {
'surah': surah,
'surahName': surahName,
'startAyah': startAyah,
'endAyah': endAyah,
'status': status,
'userId': userId,
'userName': userName,
'note': note,
'timestamp': timestamp,
};
}