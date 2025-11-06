// detail_surah_controller.dart

import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:quran_app/data/models/detail_surah.dart';
// --- [IMPORT BARU] ---
import 'package:audioplayers/audioplayers.dart';

class DetailSurahController extends GetxController {

  // --- [LOGIKA AUDIO BARU] ---
  final AudioPlayer audioPlayer = AudioPlayer();

  // 0 = tidak ada yg play
  // -1 = audio full surah
  // 1, 2, 3... = nomor ayat
  final RxInt currentPlayingAyat = 0.obs;
  final RxBool isPlaying = false.obs;
  final Rx<PlayerState> playerState = PlayerState.stopped.obs;
  // --- [AKHIR LOGIKA AUDIO BARU] ---


  // --- Ini method getDetailSurah kamu yang sudah ada ---
  Future<DetailSurah> getDetailSurah(String nomor) async {
    Uri url = Uri.parse('https://equran.id/api/v2/surat/$nomor');
    var res = await http.get(url);

    if (res.statusCode != 200) {
      // Jika error, reset audio player (jika ada yg play)
      await audioPlayer.stop();
      currentPlayingAyat.value = 0;
      isPlaying.value = false;
      throw Exception("Gagal memuat detail surah");
    }

    Map<String, dynamic> jsonData = json.decode(res.body);

    DetailSurah detail = DetailSurah.fromJson(jsonData);

    return detail;
  }
  // --- Akhir method getDetailSurah ---


  // --- [METHOD BARU] ---
  @override
  void onInit() {
    super.onInit();
    // Monitor status player
    audioPlayer.onPlayerStateChanged.listen((state) {
      playerState.value = state;
      if (state == PlayerState.completed || state == PlayerState.stopped) {
        // Reset state jika sudah selesai atau di-stop
        isPlaying.value = false;
        currentPlayingAyat.value = 0;
      }
    });
  }

  @override
  void onClose() {
    // Pastikan player di-dispose saat controller ditutup
    audioPlayer.dispose();
    super.onClose();
  }

  /// Memainkan audio per ayat
  void playAudio(Ayat ayat) async {
    // URL audio dari model kamu. Kita ambil "05" (biasanya kualitas tinggi)
    // atau fallback ke audio pertama yang tersedia.
    String? audioUrl = ayat.audio["05"] ?? ayat.audio.values.firstOrNull;

    if (audioUrl == null) {
      Get.snackbar("Error", "Audio untuk ayat ini tidak ditemukan.");
      return;
    }

    // Jika ayat ini sedang di-play, maka pause
    if (currentPlayingAyat.value == ayat.nomorAyat && isPlaying.value) {
      await audioPlayer.pause();
      isPlaying.value = false;
    }
    // Jika ayat ini sedang di-pause, maka resume
    else if (currentPlayingAyat.value == ayat.nomorAyat && !isPlaying.value) {
      await audioPlayer.resume();
      isPlaying.value = true;
    }
    // Jika memainkan ayat baru
    else {
      await audioPlayer.stop(); // Stop audio sebelumnya (jika ada)
      await audioPlayer.play(UrlSource(audioUrl));
      isPlaying.value = true;
      currentPlayingAyat.value = ayat.nomorAyat; // Set ayat yg sedang di-play
    }
  }

  /// Memainkan audio satu surah penuh
  void playFullSurah(Map<String, String> audioFull) async {
    // Ambil URL, misal "05" (Abdullah Al-Juhany)
    String? audioUrl = audioFull["05"] ?? audioFull.values.firstOrNull;

    if (audioUrl == null) {
      Get.snackbar("Error", "Audio surah tidak ditemukan.");
      return;
    }

    // Jika audio surah sedang di-play, maka pause
    if (currentPlayingAyat.value == -1 && isPlaying.value) {
      await audioPlayer.pause();
      isPlaying.value = false;
    }
    // Jika audio surah sedang di-pause, maka resume
    else if (currentPlayingAyat.value == -1 && !isPlaying.value) {
      await audioPlayer.resume();
      isPlaying.value = true;
    }
    // Jika memainkan audio surah baru
    else {
      await audioPlayer.stop(); // Stop audio sebelumnya (jika ada)
      await audioPlayer.play(UrlSource(audioUrl));
      isPlaying.value = true;
      currentPlayingAyat.value = -1; // -1 tandanya audio full surah
    }
  }
  // --- [AKHIR METHOD BARU] ---
}