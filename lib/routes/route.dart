import 'package:get/get.dart';
import 'package:quran_app/pages/detail_surah_page.dart';
import 'package:quran_app/pages/home_page.dart';
import 'package:quran_app/pages/memorize/momerise_home.dart';
import 'package:quran_app/pages/murojaah/create_murojaah_room_page.dart';
import 'package:quran_app/pages/murojaah/murojaah_list_page.dart';

import 'package:quran_app/pages/murojaah/murojaah_room_page.dart';
import 'package:quran_app/pages/welcome_page.dart';

final routes = [
  GetPage(name: '/', page: () => WelcomePage()),

  GetPage(name: '/home', page: () => HomePage()),

  GetPage(name: '/detail', page: () => DetailSurahPage()),

  GetPage(name: '/memorise', page: () => MomeriseHome()),

  GetPage(name: '/murojaah-list', page: () => MurojaahRoomListPage()),

  GetPage(name: '/create-murojaah-room', page: () => CreateMurojaahRoomPage()),

  GetPage(name: '/murojaah-room', page: () => MurojaahRoomPage()),
];
