import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CreateMurojaahRoomPage extends StatefulWidget {
  const CreateMurojaahRoomPage({super.key});

  @override
  State<CreateMurojaahRoomPage> createState() => _CreateMurojaahRoomPageState();
}

class _CreateMurojaahRoomPageState extends State<CreateMurojaahRoomPage> {
  final TextEditingController nameC = TextEditingController();
  final TextEditingController surahC = TextEditingController();
  final TextEditingController ayatStartC = TextEditingController();
  final TextEditingController ayatEndC = TextEditingController();

  bool isLoading = false;

  final rooms = FirebaseFirestore.instance.collection('murojaah_rooms');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Buat Room Murojaah"), centerTitle: true),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameC,
              decoration: InputDecoration(
                labelText: "Nama Room",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 12),

            TextField(
              controller: surahC,
              decoration: InputDecoration(
                labelText: "Surah (contoh: Al-Baqarah)",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 12),

            TextField(
              controller: ayatStartC,
              decoration: InputDecoration(
                labelText: "Ayat Mulai",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 12),

            TextField(
              controller: ayatEndC,
              decoration: InputDecoration(
                labelText: "Ayat Akhir",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: isLoading ? null : _createRoom,
                child: isLoading
                    ? CircularProgressIndicator(color: Colors.white)
                    : Text("Buat Room"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _createRoom() async {
    if (nameC.text.isEmpty ||
        surahC.text.isEmpty ||
        ayatStartC.text.isEmpty ||
        ayatEndC.text.isEmpty) {
      Get.snackbar("Error", "Semua field harus diisi!");
      return;
    }

    setState(() => isLoading = true);

    try {
      final uid = "uid123"; // TODO: ambil dari FirebaseAuth user sekarang

      final room = await rooms.add({
        "name": nameC.text,
        "createdBy": uid,
        "surah": surahC.text,
        "ayat_start": int.parse(ayatStartC.text),
        "ayat_end": int.parse(ayatEndC.text),
        "activeReader": null,
        "isLive": true,
        "participants": [uid], // pembuat masuk otomatis
        "created_at": FieldValue.serverTimestamp(),
      });

      // pindah ke halaman room
      Get.offNamed("/murojaah-room", arguments: room.id);
    } catch (e) {
      Get.snackbar("Error", e.toString());
    }

    setState(() => isLoading = false);
  }
}
