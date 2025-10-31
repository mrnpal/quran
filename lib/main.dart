import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:quran_app/pages/Home.dart';
// import 'package:quran_app/pages/welcome_page.dart';
import 'package:quran_app/routes/route.dart';

void main() {
  runApp(
    GetMaterialApp(
      initialRoute: '/',
      getPages: routes,
    ),
  );
}
