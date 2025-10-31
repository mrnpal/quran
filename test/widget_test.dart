import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:quran_app/data/models/surah.dart';
void main() async{
  Uri url = Uri.parse('https://equran.id/api/v2/surat');
  var res = await http.get(url);

  List data = (json.decode(res.body) as Map<String, dynamic>)['data'];

  // print(data[11]['nama']);

  Datum surahAnnas = Datum.fromJson(data[113]);

  print(surahAnnas.namaLatin);
}