import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quran_app/controllers/home_controller.dart';
import 'package:quran_app/data/models/surah.dart'; // Pastikan import model Datum

class QuranPage extends StatelessWidget {
  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    // --- Palet Warna ---
    // Kita tentukan warna amber utama untuk konsistensi
    final Color primaryColor = Colors.amber;
    final Color darkAmberText = Colors.amber.shade800;
    final Color softGrey = Colors.grey.shade50;
    final Color textGrey = Colors.grey.shade600;

    return Scaffold(
      // Gunakan background abu-abu sangat muda agar Card putih terlihat 'pop-up'
      backgroundColor: softGrey,
      appBar: AppBar(
        title: Text(
          'Al-Qur\'an',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white, // Teks putih di appbar
          ),
        ),
        backgroundColor: primaryColor, // Appbar menggunakan warna amber
        elevation: 1.0, // Shadow tipis untuk kesan modern
        centerTitle: true,
      ),
      body: Column(
        children: [
          // --- Search Bar ---
          Padding(
            padding: const EdgeInsets.all(16.0), // Padding seragam
            child: TextField(
              controller: controller.searchController,
              decoration: InputDecoration(
                hintText: 'Cari surah (nama, nomor, atau arti)...',
                hintStyle: TextStyle(color: Colors.grey.shade500),
                prefixIcon: Icon(Icons.search, color: primaryColor), // Ikon amber
                
                // Border standar (abu-abu muda)
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide(color: Colors.grey.shade300, width: 1.0),
                ),
                // Border saat di-klik (warna amber)
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide(color: primaryColor, width: 2.0),
                ),
                
                filled: true,
                fillColor: Colors.white, // Background search bar putih bersih
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              ),
              onChanged: (value) {
                controller.filterSurah(value);
              },
            ),
          ),
          
          // --- List View ---
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return Center(
                  child: CircularProgressIndicator(
                    color: primaryColor, // Indikator loading juga warna amber
                  ),
                );
              }

              if (controller.filteredSurahList.isEmpty) {
                return Center(child: Text("Tidak ada data atau hasil tidak ditemukan"));
              }

              final surahList = controller.filteredSurahList;

              // Gunakan ListView.separated untuk memberi jarak antar Card
              return ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                itemCount: surahList.length,
                // Widget pemisah antar item
                separatorBuilder: (context, index) => SizedBox(height: 8), 
                
                itemBuilder: (context, index) {
                  final surah = surahList[index];

                  // Bungkus dengan Card untuk desain yang lebih clean
                  return Card(
                    elevation: 1.5, // Shadow sangat tipis
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: ListTile(
                      // Padding di dalam ListTile
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                      onTap: () {
                        Get.toNamed('/detail', arguments: surah.nomor);
                      },
                      // Lingkaran nomor surah dengan style amber
                      leading: CircleAvatar(
                        child: Text(
                          "${surah.nomor}",
                          style: TextStyle(
                            color: Colors.white, // Teks nomor jadi putih
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        backgroundColor: primaryColor, // Background amber
                      ),
                      // Nama Arab di kanan (trailing)
                      trailing: Text(
                        surah.nama,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: darkAmberText, // Warna teks arab (dark amber)
                          // Jika Anda punya font khusus Arab, tambahkan di sini:
                          // fontFamily: 'LPMQ', 
                        ),
                      ),
                      // Judul (Nama Latin)
                      title: Text(
                        surah.namaLatin,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      ),
                      // Subtitle (info)
                      subtitle: Text(
                        "${surah.jumlahAyat} ayat • ${surah.tempatTurun == TempatTurun.MEKAH ? 'Mekah' : 'Madinah'} • ${surah.arti}",
                        style: TextStyle(
                          fontSize: 12,
                          color: textGrey, // Warna abu-abu untuk info sekunder
                        ),
                      ),
                    ),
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