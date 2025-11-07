import 'package:flutter/material.dart';
import 'package:get/get.dart';
// [HAPUS] Lottie tidak dipakai di versi ini
// import 'package:lottie/lottie.dart';
// [BARU] Import controller
import 'package:quran_app/controllers/home_dashboard_controller.dart';

class HomeDashboard extends StatelessWidget {
  // [BARU] Hapus const
  HomeDashboard({Key? key}) : super(key: key);

  // [BARU] Panggil controller
  // Gunakan Get.find() karena controllernya sudah di-Get.put() di home_page.dart
  final HomeDashboardController controller =
      Get.find<HomeDashboardController>();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      // [BARU] Ganti warna background body agar tidak putih polos
      // tapi senada dengan header
      child: Container(
        color: Colors.white, // Warna krem sangat muda
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Panggil _buildHeader dengan controller
            _buildHeader(context, controller),
            // [BARU] Beri jarak antara header dan kotak menu
            SizedBox(height: 16),
            _buildMenuGrid(context),
            // [BARU] Beri jarak antara kotak menu dan prayer times
            SizedBox(height: 24),
            // Panggil _buildPrayerTimes dengan controller
            _buildPrayerTimes(context, controller),
            SizedBox(height: 20), // Spasi di bawah
          ],
        ),
      ),
    );
  }

  // Widget untuk Header (Waktu, Tanggal, Lokasi)
  Widget _buildHeader(
    BuildContext context,
    HomeDashboardController controller,
  ) {
    return Container(
      height: 350, // Tinggi header
      width: double.infinity,
      decoration: BoxDecoration(
        // Kita pakai gradient untuk meniru gambar
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFFDEBCB), // Warna kuning muda
            Color(0xFFFFF6E5), // Warna krem
          ],
        ),
        // [BARU] Tambahkan rounded corner di bawah header
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
      ),

      child: Stack(
        children: [
          Positioned.fill(
            child: Opacity(
              opacity: 0.90,
              // [SESUAI KODE KAMU] Pakai Image.asset
              child: Image.asset('assets/images/masjid.jpg', fit: BoxFit.cover),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 20),
                  // [MODIFIKASI] Data Real-time dari Controller
                  Obx(
                    () => Text(
                      controller.currentTime.value, // Data dari controller
                      style: TextStyle(
                        fontSize: 64,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF5B4A34), // Coklat tua
                      ),
                    ),
                  ),
                  SizedBox(height: 80),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "REMAINING TIME",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.black54,
                            ),
                          ),
                          // [MODIFIKASI] Data Real-time dari Controller
                          Obx(
                            () => Text(
                              controller
                                  .remainingTime
                                  .value, // Data dari controller
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          // [MODIFIKASI] Data Real-time dari Controller
                          Obx(
                            () => Text(
                              controller
                                  .currentDate
                                  .value, // Data dari controller
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.black54,
                              ),
                            ),
                          ),
                          // [MODIFIKASI] Data Real-time dari Controller
                          Obx(
                            () => Text(
                              controller
                                  .locationName
                                  .value, // Data dari controller
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget untuk Grid Menu (Reminder, Memorize, dll)
  // [MODIFIKASI TOTAL] - Sekarang di dalam "Kotak"
  // ————————————————
  // HANYA BAGIAN MENU YANG BERUBAH
  // ————————————————

  Widget _buildMenuGrid(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.amber[50],
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 15,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildMenuIcon(context, Icons.alarm, "Reminder"),
            _buildMenuIcon(context, Icons.lightbulb_outline, "Memorize"),
            _buildMenuIcon(context, Icons.science_outlined, "Ruqiyah"),
            _buildMenuIcon(context, Icons.question_answer_outlined, "Dua Q&A"),
            _buildMenuIcon(context, Icons.book_outlined, "Books"),

            // ✅ DIGANTI DARI DONATE → MUROJAAH
            _buildMenuIcon(context, Icons.mic, "Murojaah"),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuIcon(BuildContext context, IconData icon, String label) {
    final color = Theme.of(context).primaryColor;

    return InkWell(
      onTap: () {
        if (label == "Memorize") {
          Get.toNamed('/memorise');
        }

        // ✅ MENU BARU MUROJAAH
        if (label == "Murojaah") {
          Get.toNamed('/murojaah-room');
        }
      },
      borderRadius: BorderRadius.circular(50),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 30, color: color),
          ),
          SizedBox(height: 10),
          Text(label, style: TextStyle(fontSize: 14, color: Colors.black87)),
        ],
      ),
    );
  }

  // Widget untuk Waktu Sholat (Horizontal)
  // [MODIFIKASI] - Rapikan padding dan style
  Widget _buildPrayerTimes(
    BuildContext context,
    HomeDashboardController controller,
  ) {
    // Daftar ikon untuk mapping
    final Map<String, IconData> prayerIcons = {
      'Fajr': Icons.wb_sunny_outlined,
      'Dhuhr': Icons.wb_sunny,
      'Asr': Icons.brightness_5_outlined,
      'Maghrib': Icons.nightlight_round,
      'Isha': Icons.nightlight,
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Prayer Times",
            // [BARU] Style teks lebih tebal dan jelas
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87, // Sedikit lebih soft dari hitam pekat
            ),
          ),
          SizedBox(height: 16), // Jarak ke card
          Container(
            height: 120, // Tinggi card
            // [MODIFIKASI] Gunakan Obx untuk rebuild saat data siap
            child: Obx(() {
              // Tampilkan loading jika controller sedang bekerja
              if (controller.isLoading.value) {
                return Center(child: CircularProgressIndicator());
              }
              // Tampilkan pesan jika data kosong
              if (controller.prayerTimes.isEmpty) {
                return Center(child: Text("Data waktu sholat tidak ditemukan"));
              }

              // Tampilkan data dari controller
              return ListView(
                scrollDirection: Axis.horizontal,
                // [BARU] Agar shadow tidak terpotong
                clipBehavior: Clip.none,
                children: controller.prayerTimes.entries.map((entry) {
                  final name = entry.key;
                  final time = entry.value;
                  final icon = prayerIcons[name] ?? Icons.timer; // Ambil ikon

                  return _buildPrayerCard(
                    context,
                    name,
                    time,
                    icon,
                    Color(0xFFFFF6E5),
                  );
                }).toList(),
              );
            }),
          ),
        ],
      ),
    );
  }

  // Helper untuk 1 card waktu sholat
  // [MODIFIKASI] - Rapikan card
  Widget _buildPrayerCard(
    BuildContext context,
    String name,
    String time,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 0,
      color: color,
      // [BARU] Bikin lebih rounded
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      // [BARU] Beri jarak antar card
      margin: const EdgeInsets.only(right: 12, bottom: 4, top: 4),
      child: Container(
        width: 100,
        padding: const EdgeInsets.all(12),
        child: Column(
          // [BARU] Ratakan jarak antar item di dalam card
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text(name, style: TextStyle(fontSize: 14, color: Colors.black54)),
            Icon(icon, size: 28, color: Color(0xFFE89F4B)), // Warna ikon
            Text(
              time,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
