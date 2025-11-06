import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quran_app/routes/route.dart';
// [BARU] Import untuk inisialisasi tanggal
import 'package:intl/date_symbol_data_local.dart';

void main() async { // [BARU] Tambahkan async
  
  // [BARU] Pastikan Flutter binding siap
  WidgetsFlutterBinding.ensureInitialized();
  
  // [BARU] Daftarkan locale Indonesia (id_ID)
  // Ini harus ditunggu (await) sebelum runApp()
  await initializeDateFormatting('id_ID', null);

  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false, // (Disarankan)
      
      // [SESUAI KODE KAMU]
      initialRoute: '/',
      getPages: routes,

      // [OPSIONAL] Kamu bisa tambahkan theme di sini
      theme: ThemeData(
        primaryColor: Color(0xFFE89F4B), // Contoh warna oranye
        primarySwatch: Colors.amber, // Warna dasar
      ),
    ),
  );
}
