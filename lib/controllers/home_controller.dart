import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:quran_app/data/models/surah.dart';

class HomeController extends GetxController {
  Future<List<Datum>> getAllSurah() async {
    Uri url = Uri.parse('https://equran.id/api/v2/surat');
    var res = await http.get(url);

    if (res.statusCode != 200) {
      return [];
    }

    final jsonData = json.decode(res.body);
    Surah surah = Surah.fromJson(jsonData);

    return surah.data; 
  }
}
