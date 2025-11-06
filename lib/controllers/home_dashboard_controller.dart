import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
// [BARU] Import package geocoding
import 'package:geocoding/geocoding.dart' as geo; 
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:quran_app/data/models/waktu_sholat.dart' as pt;

class HomeDashboardController extends GetxController {
  // --- STATE UNTUK UI ---
  final RxString currentTime = "".obs;
  final RxString currentDate = "".obs;
  final RxString locationName = "Memuat...".obs;
  final RxString remainingTime = "Memuat...".obs;
  final RxString nextPrayerName = "".obs;
  final RxBool isLoading = true.obs;

  // State untuk menyimpan waktu sholat
  final RxMap<String, String> prayerTimes = <String, String>{}.obs;

  Timer? _timer;
  pt.Timings? _timings;
  String _timezone = "Asia/Jakarta"; // Default

  @override
  void onInit() {
    super.onInit();
    // Mulai jam digital
    _startTimer();
    // Ambil data lokasi & waktu sholat
    _fetchData();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  // --- 1. METHOD UTAMA PENGAMBIL DATA ---
  Future<void> _fetchData() async {
    try {
      isLoading.value = true;
      // 1. Ambil Lokasi (Lat/Long)
      Position position = await _getCurrentLocation();

      // [MODIFIKASI]
      // 2. Ambil Waktu Sholat dan Nama Lokasi secara BERSAMAAN
      // Ini lebih cepat daripada satu per satu
      await Future.wait([
        _fetchPrayerTimes(position.latitude, position.longitude),
        _getPlacemark(position), // Panggil fungsi baru
      ]);

    } catch (e) {
      Get.snackbar("Error", "Gagal memuat data: ${e.toString()}",
          backgroundColor: Colors.red, colorText: Colors.white);
      locationName.value = "Gagal memuat lokasi";
    } finally {
      isLoading.value = false;
    }
  }

  // --- 2. LOGIKA JAM DIGITAL & COUNTDOWN ---
  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      final now = DateTime.now();
      // Format jam (e.g., "18:36")
      currentTime.value = DateFormat('HH:mm').format(now);
      // Format tanggal (e.g., "5 NOVEMBER, 2025")
      currentDate.value =
          DateFormat('d MMMM, yyyy', 'id_ID').format(now).toUpperCase();
      
      // Update countdown jika data waktu sholat sudah ada
      if (_timings != null) {
        _updateCountdown(now);
      }
    });
  }

  void _updateCountdown(DateTime now) {
    if (_timings == null) return;

    // Ubah waktu sholat (string) ke (DateTime)
    final Map<String, DateTime> todayPrayerTimes =
        _parsePrayerTimes(now, _timings!);

    // Cari sholat berikutnya
    String nextPrayer = "";
    DateTime? nextPrayerTime;

    // Urutan sholat
    final prayerOrder = ['Fajr', 'Dhuhr', 'Asr', 'Maghrib', 'Isha'];

    for (var prayerName in prayerOrder) {
      final prayerTime = todayPrayerTimes[prayerName];
      if (prayerTime != null && prayerTime.isAfter(now)) {
        nextPrayer = prayerName;
        nextPrayerTime = prayerTime;
        break; // Ketemu sholat berikutnya
      }
    }

    // Jika semua sholat hari ini lewat, sholat berikutnya adalah Subuh besok
    if (nextPrayerTime == null) {
      final fajrTomorrow = todayPrayerTimes['Fajr']!.add(Duration(days: 1));
      nextPrayer = "Fajr";
      nextPrayerTime = fajrTomorrow;
    }

    // Hitung mundur
    final Duration difference = nextPrayerTime.difference(now);
    
    // Format countdown (e.g., "Fajr 01:23:45")
    final hours = difference.inHours.toString().padLeft(2, '0');
    final minutes = (difference.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (difference.inSeconds % 60).toString().padLeft(2, '0');

    nextPrayerName.value = nextPrayer;
    remainingTime.value = "$nextPrayer $hours:$minutes:$seconds";
  }

  Map<String, DateTime> _parsePrayerTimes(DateTime now, pt.Timings timings) {
    final year = now.year;
    final month = now.month;
    final day = now.day;

    // Helper untuk parse "HH:mm" -> DateTime
    DateTime parseTime(String time) {
      final parts = time.split(':');
      return DateTime(year, month, day, int.parse(parts[0]), int.parse(parts[1]));
    }

    return {
      'Fajr': parseTime(timings.fajr),
      'Dhuhr': parseTime(timings.dhuhr),
      'Asr': parseTime(timings.asr),
      'Maghrib': parseTime(timings.maghrib),
      'Isha': parseTime(timings.isha),
    };
  }


  // --- 3. HELPER LOKASI & API ---
  Future<Position> _getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }

    return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
  }

  Future<void> _fetchPrayerTimes(double latitude, double longitude) async {
    // Kita pakai API Al-Adhan (gratis)
    // Metode 2 = Kemenag, ISNA
    final uri = Uri.parse(
        'http://api.aladhan.com/v1/timings?latitude=$latitude&longitude=$longitude&method=2');
    
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final pt.PrayerTimes prayerData = pt.prayerTimesFromJson(response.body);
      _timings = prayerData.data.timings;
      _timezone = prayerData.data.meta.timezone; // Simpan timezone

      // Update state prayerTimes untuk UI
      prayerTimes.value = {
        'Fajr': _timings!.fajr,
        'Dhuhr': _timings!.dhuhr,
        'Asr': _timings!.asr,
        'Maghrib': _timings!.maghrib,
        'Isha': _timings!.isha,
      };
    } else {
      throw Exception('Gagal memuat waktu sholat');
    }
  }

  // [FUNGSI BARU] Mengambil nama kota dari Lat/Long
  Future<void> _getPlacemark(Position position) async {
    try {
      // Minta data lokasi dalam bahasa Indonesia
      List<geo.Placemark> placemarks = await geo.placemarkFromCoordinates(
        position.latitude,
        position.longitude,
         
      );

      if (placemarks.isNotEmpty) {
        geo.Placemark place = placemarks[0];
        
        // Dapatkan Kota (locality) atau Sub-wilayah (subAdministrativeArea)
        String city = place.locality ?? place.subAdministrativeArea ?? "Lokasi";
        String country = place.country ?? "Tidak Dikenal";
        
        // Set state (e.g., "Jakarta, Indonesia")
        locationName.value = "$city, $country";
      } else {
        locationName.value = "Nama Lokasi Tidak Ditemukan";
      }
    } catch (e) {
      // Jika geocoding gagal, pakai timezone sebagai fallback
      locationName.value = _timezone.replaceAll('_', ' ');
    }
  }

}

