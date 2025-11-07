import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quran_app/routes/route.dart';
import 'package:intl/date_symbol_data_local.dart';

// ✅ Tambahkan import Firebase
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // Wajib kalau pakai FlutterFire CLI

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Inisialisasi Firebase dulu
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // ✅ Baru inisialisasi format tanggal
  await initializeDateFormatting('id_ID', null);

  // ✅ Baru jalankan aplikasi
  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      getPages: routes,
      theme: ThemeData(
        primaryColor: const Color(0xFFE89F4B),
        primarySwatch: Colors.amber,
      ),
    ),
  );
}
