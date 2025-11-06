import 'package:flutter/material.dart';
import 'package:get/get.dart';

// Import "Perabotan" (Empat Halaman Tab)
import 'package:quran_app/pages/home_dashboard.dart';
import 'package:quran_app/pages/quran_page.dart';
import 'package:quran_app/pages/qibla_page.dart'; // <-- Halaman Kiblat
// import 'package:quran_app/pages/tasbih_page.dart'; // <-- Halaman Tasbih

// Import Kedua Controller
import 'package:quran_app/controllers/home_controller.dart';
import 'package:quran_app/controllers/home_dashboard_controller.dart';

class HomePage extends StatefulWidget {
  // [PENTING] Daftarkan kedua controller di sini.
  // Ini akan mendaftarkan mereka ke memori GetX
  final HomeController controller = Get.put(HomeController());
  final HomeDashboardController dashboardController = Get.put(HomeDashboardController());

  HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0; // 0=Home, 1=Quran, 2=Qibla, 3=Tasbih

  // [FIX] Ini adalah daftar halaman/widget untuk tiap tab
  static final List<Widget> _widgetOptions = <Widget>[
    HomeDashboard(), // Tab 0 (Home)
    QuranPage(),     // Tab 1 (Quran)
    QiblaPage(),     // Tab 2 (Qibla)
    // TasbihPage(),    // Tab 3 (Tasbih)
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // [PENTING] Body-nya adalah widget yang sesuai tab
      // Kita pakai IndexedStack agar state tiap halaman (posisi scroll, dll)
      // tetap terjaga saat ganti tab
      body: IndexedStack(
        index: _selectedIndex,
        children: _widgetOptions,
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book_outlined), // Ganti dengan ikon Quran jika ada
            label: 'Quran',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            label: 'Qibla',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.countertops_outlined), // Ganti ikon tasbih
            label: 'Tasbih',
          ),
        ],
        currentIndex: _selectedIndex,
        // [PENTING] Ini agar label & ikonnya tampil semua
        type: BottomNavigationBarType.fixed, 
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
      ),
    );
  }
}

