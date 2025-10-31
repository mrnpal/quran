import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
// import 'package:quran_app/views/Home.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Al-Qur'an App", 
            style: TextStyle(
              fontSize: 25, 
              fontWeight: FontWeight.bold
              )
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                textAlign: TextAlign.center,
                "Sesibuk itukah kamu sampai belum membaca Al-Quran?",
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
            ),    
            SizedBox(height: 20),
            Container(
              child: Lottie.asset("assets/lottie/animasi-quran.json",
                width: 300,
                height: 300,
                // fit: BoxFit.fill,
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              
              onPressed: () => Get.offAllNamed('/home'),

              child: Text("Mulai"))
          ],
        ),
      )
    );
  }
}