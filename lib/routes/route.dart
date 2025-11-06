import 'package:get/get.dart';
// [PENTING] Import HomePage, yang ada Scaffold + BottomNav
// import 'package:quran_app/pages/home_dashboard.dart'; 
import 'package:quran_app/pages/detail_surah_page.dart';
import 'package:quran_app/pages/home_page.dart';
import 'package:quran_app/pages/welcome_page.dart';
// Hapus import home_dashboard.dart dan quran_page.dart,
// karena mereka dipanggil DARI DALAM home_page.dart

final routes = [
  GetPage(name: '/', page: () => WelcomePage()),
  
  // [FIX] Ganti ini untuk menunjuk ke "rumah" yang benar
  GetPage(name: '/home', page: () => HomePage()), 
  
  GetPage(name: '/detail', page: () => DetailSurahPage()),

  // Hapus GetPage(name: '/quran', ...), karena QuranPage sudah jadi 
  // tab di dalam HomePage
];