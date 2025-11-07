import 'package:flutter/material.dart';
import 'submit_memorize_page.dart';

class ChooseSurahPage extends StatefulWidget {
  const ChooseSurahPage({Key? key}) : super(key: key);

  @override
  _ChooseSurahPageState createState() => _ChooseSurahPageState();
}

class _ChooseSurahPageState extends State<ChooseSurahPage> {
  int selectedSurah = 1;
  int startAyah = 1;
  int endAyah = 1;

  // For simplicity we're using hard-coded surah list. Replace with your data.
  final surahList = List.generate(
    114,
    (i) => {'number': i + 1, 'name': 'Surah ${i + 1}', 'ayahs': 7 + (i % 10)},
  );

  @override
  Widget build(BuildContext context) {
    final current = surahList.firstWhere((s) => s['number'] == selectedSurah);
    final ayahCount = current['ayahs'] as int;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DropdownButton<int>(
            value: selectedSurah,
            items: surahList
                .map(
                  (s) => DropdownMenuItem(
                    value: s['number'] as int,
                    child: Text('${s['number']}: ${s['name']}'),
                  ),
                )
                .toList(),
            onChanged: (v) => setState(() => selectedSurah = v ?? 1),
          ),

          SizedBox(height: 12),
          Text('Pilih range ayat'),
          Row(
            children: [
              DropdownButton<int>(
                value: startAyah,
                items: List.generate(ayahCount, (i) => i + 1)
                    .map((n) => DropdownMenuItem(value: n, child: Text('$n')))
                    .toList(),
                onChanged: (v) => setState(() => startAyah = v ?? 1),
              ),
              SizedBox(width: 8),
              Text('-'),
              SizedBox(width: 8),
              DropdownButton<int>(
                value: endAyah,
                items: List.generate(ayahCount, (i) => i + 1)
                    .map((n) => DropdownMenuItem(value: n, child: Text('$n')))
                    .toList(),
                onChanged: (v) => setState(() => endAyah = v ?? 1),
              ),
            ],
          ),

          Spacer(),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SubmitMemorizePage(
                    surahNumber: selectedSurah,
                    surahName: current['name'] as String,
                    startAyah: startAyah,
                    endAyah: endAyah,
                  ),
                ),
              );
            },
            child: Text('Setor Hafalan'),
          ),
        ],
      ),
    );
  }
}
