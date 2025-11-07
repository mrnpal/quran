import 'package:flutter/material.dart';
import 'choose_surah_page.dart';
import 'history_page.dart';
import 'progress_page.dart';

class MomeriseHome extends StatelessWidget {
  const MomeriseHome({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Momerise — Setoran Hafalan'),
          bottom: TabBar(
            tabs: [
              Tab(text: 'Setor'),
              Tab(text: 'Riwayat'),
              Tab(text: 'Progress'),
            ],
          ),
        ),
        body: TabBarView(
          children: [ChooseSurahPage(), HistoryPage(), ProgressPage()],
        ),
      ),
    );
  }
}
