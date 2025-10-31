import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:quran_app/controllers/home_controller.dart';
import 'package:quran_app/data/models/surah.dart';

class HomePage extends StatelessWidget {
  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Daftar Surah')),
      body: FutureBuilder<List<Datum>>(
        future: controller.getAllSurah(),
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text("Tidak ada data"));
          }

          final surahList = snapshot.data!;

          return ListView.builder(
            itemCount: surahList.length,
            itemBuilder: (context, index) {
              final surah = surahList[index];

              return ListTile(
                onTap: () {
                  Get.toNamed('/detail', arguments: surah.nomor);
                },
                leading: CircleAvatar(child: Text("${surah.nomor}")),
                trailing: Text(surah.nama),
                title: Text(surah.namaLatin),
                subtitle: Text(
                  "${surah.jumlahAyat} ayat • ${surah.tempatTurun == TempatTurun.MEKAH ? 'Mekah' : 'Madinah'}"
                ),
              );
            },
          );
        },
      ),
    );
  }
}
