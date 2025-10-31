import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:quran_app/data/models/detail_surah.dart';

class DetailSurahController extends GetxController {
  Future<DetailSurah> getDetailSurah(String nomor) async {
    Uri url = Uri.parse('https://equran.id/api/v2/surat/$nomor');
    var res = await http.get(url);

    if (res.statusCode != 200) {
      throw Exception("Gagal memuat detail surah");
    }

    // ✅ Ambil JSON -> Map
    Map<String, dynamic> jsonData = json.decode(res.body);

    // ✅ Convert MAP -> DetailSurah (model kamu)
    DetailSurah detail = DetailSurah.fromJson(jsonData);

    return detail; // ✅ return model, bukan Map
  }
}
