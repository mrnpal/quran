import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quran_app/controllers/home_controller.dart';
import 'package:quran_app/data/models/surah.dart'; // Pastikan import model Datum

// Ini adalah halaman home_page.dart kamu yang lama,
// sekarang kita pindah jadi quran_page.dart

class QuranPage extends StatelessWidget {
  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Al-Qur\'an'),
      ),
      body: Column(
        
        children: [
          // --- Search Bar ---
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: TextField(
              controller: controller.searchController,
              decoration: InputDecoration(
                hintText: 'Cari surah (nama, nomor, atau arti)...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
                filled: true,
                fillColor: Colors.grey[100],
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
              onChanged: (value) {
                controller.filterSurah(value);
              },
            ),
          ),
          // --- [AKHIR BARU] ---

          // --- List View ---
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return Center(child: CircularProgressIndicator());
              }

              if (controller.filteredSurahList.isEmpty) {
                return Center(child: Text("Tidak ada data atau hasil tidak ditemukan"));
              }

              final surahList = controller.filteredSurahList;

              return ListView.builder(
                padding: EdgeInsets.zero, // Hapus padding atas
                itemCount: surahList.length,
                itemBuilder: (context, index) {
                  final surah = surahList[index];

                  return ListTile(
                    onTap: () {
                      Get.toNamed('/detail', arguments: surah.nomor);
                    },
                    leading: CircleAvatar(
                      child: Text("${surah.nomor}"),
                      backgroundColor: Colors.grey.shade200,
                    ),
                    trailing: Text(surah.nama, style: TextStyle(fontSize: 16)),
                    title: Text(surah.namaLatin, style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(
                        "${surah.jumlahAyat} ayat • ${surah.tempatTurun == TempatTurun.MEKAH ? 'Mekah' : 'Madinah'} • ${surah.arti}"),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
