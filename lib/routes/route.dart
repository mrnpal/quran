import 'package:get/get.dart';
import 'package:quran_app/pages/home_page.dart';
import 'package:quran_app/pages/detail_surah_page.dart';
import 'package:quran_app/pages/welcome_page.dart';


final routes = [
  GetPage(name: '/', page: () => WelcomePage()),
  GetPage(name: '/home', page: () => HomePage()),
  GetPage(name: '/detail', page: () => DetailPage()),
];
