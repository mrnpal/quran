import 'package:flutter/material.dart';
import '../../services/memorize_service.dart';

class SubmitMemorizePage extends StatefulWidget {
  final int surahNumber;
  final String surahName;
  final int startAyah;
  final int endAyah;

  const SubmitMemorizePage({
    Key? key,
    required this.surahNumber,
    required this.surahName,
    required this.startAyah,
    required this.endAyah,
  }) : super(key: key);

  @override
  _SubmitMemorizePageState createState() => _SubmitMemorizePageState();
}

class _SubmitMemorizePageState extends State<SubmitMemorizePage> {
  final _noteC = TextEditingController();
  bool _loading = false;

  // TODO: Replace with your auth user id & name
  String get userId => 'demoUserId';
  String get userName => 'Demo User';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Konfirmasi Setoran')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text('Surah: ${widget.surahNumber} — ${widget.surahName}'),
            SizedBox(height: 8),
            Text('Ayat: ${widget.startAyah} - ${widget.endAyah}'),

            SizedBox(height: 12),
            TextField(
              controller: _noteC,
              decoration: InputDecoration(labelText: 'Catatan (opsional)'),
            ),

            Spacer(),

            _loading
                ? CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: () async {
                      setState(() => _loading = true);
                      try {
                        await MemorizeService().addMemorizeRequest(
                          userId: userId,
                          userName: userName,
                          surah: widget.surahNumber,
                          surahName: widget.surahName,
                          startAyah: widget.startAyah,
                          endAyah: widget.endAyah,
                        );

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Setoran dikirim. Menunggu persetujuan.',
                            ),
                          ),
                        );
                        Navigator.pop(context);
                      } catch (e) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text('Gagal: $e')));
                      } finally {
                        if (mounted) setState(() => _loading = false);
                      }
                    },
                    child: Text('Kirim Setoran'),
                  ),
          ],
        ),
      ),
    );
  }
}
