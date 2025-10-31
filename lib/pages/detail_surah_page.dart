import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quran_app/controllers/detail_surah_controller.dart';
import 'package:quran_app/data/models/detail_surah.dart';


class DetailPage extends StatelessWidget {
  final DetailSurahController controller = Get.put(DetailSurahController());

  @override
  Widget build(BuildContext context) {
    final int nomor = Get.arguments;

    return Scaffold(
      appBar: AppBar(
        title: Text('Surah $nomor'),
      ),
      body: FutureBuilder<DetailSurah>(
        future: controller.getDetailSurah(nomor.toString()),
        builder: (context, snapshot) {
          
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData) {
            return const Center(child: Text("Gagal memuat data"));
          }

          final detail = snapshot.data!.data;

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              // ✅ Nama Surah
              Text(
                detail.namaLatin,
                style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),

              // ✅ Arti
              Text(
                detail.arti,
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 16),

              // ✅ Deskripsi (HTML sudah bersih biasanya)
              Text(
                detail.deskripsi.replaceAll(RegExp(r'<[^>]*>'), ''),
                textAlign: TextAlign.justify,
                style: const TextStyle(fontSize: 14),
              ),

              const SizedBox(height: 20),

              // ✅ Daftar Ayat
              ...detail.ayat.map((Ayat ayat) {
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // ✅ Ayat arab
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

                        // ✅ Latin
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

                        // ✅ Terjemahan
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
                );
              }).toList(),
            ],
          );
        },
      ),
    );
  }
}
