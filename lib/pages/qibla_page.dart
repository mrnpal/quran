import 'package:flutter/material.dart';
import 'package:flutter_qiblah/flutter_qiblah.dart';
import 'dart:math' as math; // Untuk rotasi

class QiblaPage extends StatelessWidget {
  QiblaPage({Key? key}) : super(key: key);

  // Stream untuk Qibla
  final _qiblahStream = FlutterQiblah.qiblahStream;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // [PENTING] Kita butuh AppBar di sini agar ada tombol back
      // saat QiblaPage dibuka dari dalam HomePage
      // Tapi karena ini di dalam tab, kita buat custom
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                "Arah Kiblat",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            // Konten Kompas
            Expanded(
              child: StreamBuilder(
                stream: _qiblahStream,
                builder: (context, AsyncSnapshot<QiblahDirection> snapshot) {
                  
                  // 1. Cek Connection State
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  }

                  // 2. Cek Error (misal: sensor tidak ada)
                  if (snapshot.hasError) {
                    return Center(
                      child: Text("Error: ${snapshot.error.toString()}"),
                    );
                  }

                  // 3. Cek Data (Sukses)
                  if (snapshot.hasData) {
                    final qiblahDirection = snapshot.data!;
                    
                    // Ambil derajat kiblat (qiblah) dan derajat kompas (direction)
                    final qiblahAngle = qiblahDirection.qiblah; // Arah kiblat
                    final compassAngle = qiblahDirection.direction; // Arah utara kompas

                    // Hitung rotasi untuk panah kiblat
                    // (qiblahAngle - compassAngle) 
                    // Kita butuh konversi dari derajat ke radian
                    final double qiblahRotation = (qiblahAngle - compassAngle) * (math.pi / 180);

                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Derajat Kiblat: ${qiblahAngle.toStringAsFixed(2)}°",
                          style: TextStyle(fontSize: 18),
                        ),
                        SizedBox(height: 20),
                        
                        // --- UI Kompas Sederhana ---
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            // Gambar Latar Kompas (Bisa diganti image asset)
                            Container(
                              width: 300,
                              height: 300,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.grey.shade200,
                                border: Border.all(color: Colors.grey.shade400, width: 4),
                              ),
                            ),
                            
                            // Jarum Kompas (yang nunjuk Utara)
                            // Diputar sesuai arah kompas (direction)
                            Transform.rotate(
                              angle: (compassAngle * (math.pi / 180) * -1), // Putar ke arah utara
                              child: Icon(
                                Icons.navigation_rounded, 
                                size: 280, 
                                color: Colors.blueAccent.withOpacity(0.7),
                              ),
                            ),
                            
                            // Jarum Kiblat (yang nunjuk Kiblat)
                            // Diputar sesuai arah kiblat (qiblah)
                            Transform.rotate(
                              angle: qiblahRotation, // Putar ke arah kiblat
                              child: Icon(
                                Icons.arrow_upward_rounded, 
                                size: 250, 
                                color: Colors.redAccent, // Merah biar jelas
                              ),
                            ),

                            // Penanda "N" untuk Utara
                            Positioned(
                              top: 10,
                              child: Text("N", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                            ),

                          ],
                        ),
                        SizedBox(height: 20),
                        Text(
                          "Posisikan panah merah lurus ke atas.",
                          style: TextStyle(fontSize: 16, color: Colors.black54),
                        ),
                      ],
                    );
                  }

                  // Fallback
                  return Center(child: Text("Memuat kompas..."));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
