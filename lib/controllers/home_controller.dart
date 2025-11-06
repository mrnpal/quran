import 'dart:convert';
import 'package:flutter/material.dart'; // Untuk TextEditingController
import 'package:get/get.dart';
import 'package:quran_app/data/models/surah.dart';
import 'package:http/http.dart' as http;

class HomeController extends GetxController {
  
  // --- State Variables ---
  final RxBool isLoading = true.obs;
  
  // List master, jangan diubah setelah di-fetch
  final RxList<Datum> _allSurahList = <Datum>[].obs;
  
  // List yang akan tampil di UI (hasil filter)
  final RxList<Datum> filteredSurahList = <Datum>[].obs;

  // Controller untuk text field search
  final TextEditingController searchController = TextEditingController();

  // --- Lifecycle ---
  @override
  void onInit() {
    super.onInit();
    // Panggil method fetch data saat controller pertama kali di-init
    fetchAllSurah();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  // --- Methods ---

  // 1. Fetch data dari API
  Future<void> fetchAllSurah() async {
    try {
      isLoading.value = true;
      
      Uri url = Uri.parse('https://equran.id/api/v2/surat');
      var res = await http.get(url);

      if (res.statusCode != 200) {
        throw Exception("Gagal memuat daftar surah");
      }

      // Gunakan model Surah.dart
      Map<String, dynamic> jsonData = json.decode(res.body);
      Surah surahData = Surah.fromJson(jsonData);
      
      // Simpan datanya di state controller
      _allSurahList.assignAll(surahData.data);
      filteredSurahList.assignAll(surahData.data); // Awalnya, tampilkan semua

    } catch (e) {
      Get.snackbar("Error", "Gagal memuat data: ${e.toString()}");
      // Kamu bisa tambahkan state error di sini
    } finally {
      isLoading.value = false;
    }
  }

  // 2. Fungsi Filter (dipanggil dari UI)
  void filterSurah(String query) {
    if (query.isEmpty) {
      // Jika search kosong, tampilkan semua surah
      filteredSurahList.assignAll(_allSurahList);
    } else {
      String lowerQuery = query.toLowerCase();
      
      // Filter list master berdasarkan query
      List<Datum> results = _allSurahList.where((surah) {
        // Cek nama latin (e.g., "Al-Fatihah")
        bool nameLatinMatch = surah.namaLatin.toLowerCase().contains(lowerQuery);
        // Cek arti (e.g., "Pembukaan")
        bool artiMatch = surah.arti.toLowerCase().contains(lowerQuery);
        // Cek nomor (e.g., "1")
        bool nomorMatch = surah.nomor.toString().contains(lowerQuery);

        return nameLatinMatch || artiMatch || nomorMatch;
      }).toList();

      filteredSurahList.assignAll(results);
    }
  }
}

