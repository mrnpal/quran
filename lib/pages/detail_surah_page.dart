import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quran_app/controllers/detail_surah_controller.dart';
import 'package:quran_app/data/models/detail_surah.dart';

          
class DetailSurahPage extends StatelessWidget {
  // Controller tetap di-init di sini, ini sudah benar
  final DetailSurahController controller = Get.put(DetailSurahController());

  @override
  Widget build(BuildContext context) {
    final int nomor = Get.arguments;

    return FutureBuilder<DetailSurah>(
      future: controller.getDetailSurah(nomor.toString()),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Memuat...'),
            ),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        if (!snapshot.hasData || snapshot.hasError) {
          return Scaffold(
            backgroundColor: Colors.white,
            appBar: AppBar(
              title: const Text('Gagal Memuat'),
            ),
            body: Center(child: Text("Gagal memuat data: ${snapshot.error}")),
          );
        }

        final detail = snapshot.data!.data;

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            title: Text(('Surah ${detail.namaLatin}')),
            // --- [BARU] TOMBOL PLAY SURAH PENUH ---
            actions: [
              Obx(() {
                // Cek apakah audio surah penuh (-1) yang sedang play
                bool isFullSurahPlaying =
                    controller.currentPlayingAyat.value == -1 &&
                        controller.isPlaying.value;

                return IconButton(
                  icon: Icon(
                    isFullSurahPlaying
                        ? Icons.pause_circle_filled
                        : Icons.play_circle_fill,
                    size: 28,
                  ),
                  onPressed: () {
                    // Panggil method playFullSurah
                    controller.playFullSurah(detail.audioFull);
                  },
                );
              }),
              const SizedBox(width: 8),
            ],
            // --- [AKHIR BARU] ---
          ),
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                detail.namaLatin,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '(${detail.arti})',
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 20),
              ...detail.ayat.asMap().entries.map((entry) {
                // final index = entry.key; // tidak perlu 'index', pakai 'ayat.nomorAyat'
                final Ayat ayat = entry.value;

                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    // --- [MODIFIKASI] Gunakan Column agar bisa tambah tombol play di bawah ---
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.grey.shade200,
                              child: Text(
                                // Gunakan nomorAyat dari data, lebih aman
                                '${ayat.nomorAyat}',
                                style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    ayat.teksArab,
                                    textAlign: TextAlign.right,
                                    style: const TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      height: 2,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      ayat.teksLatin,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      ayat.teksIndonesia,
                                      style: const TextStyle(fontSize: 14),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        // --- [BARU] TOMBOL PLAY PER AYAT ---
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Obx(() {
                              // Cek apakah ayat INI yang sedang play
                              bool isThisAyatPlaying =
                                  controller.currentPlayingAyat.value ==
                                          ayat.nomorAyat &&
                                      controller.isPlaying.value;

                              return IconButton(
                                icon: Icon(
                                  isThisAyatPlaying
                                      ? Icons.pause_circle_filled
                                      : Icons.play_circle_fill,
                                  color: Theme.of(context).primaryColor,
                                  size: 30,
                                ),
                                onPressed: () {
                                  // Panggil method playAudio
                                  controller.playAudio(ayat);
                                },
                              );
                            }),
                          ],
                        ),
                        // --- [AKHIR BARU] ---
                      ],
                    ),
                  ),
                );
              }).toList(),
            ],
          ),
        );
      },
    );
  }
}