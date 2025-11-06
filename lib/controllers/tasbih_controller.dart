import 'package:get/get.dart';
import 'package:vibration/vibration.dart';

class TasbihController extends GetxController {
  
  final RxInt count = 0.obs;
  RxBool canVibrate = false.obs;

  @override
  void onInit() async {
    super.onInit();
    // Cek sekali pas controller nyala, apakah HP-nya bisa getar
    canVibrate.value = await Vibration.hasVibrator();
  }

  // Fungsi untuk nambah hitungan
  void increment() {
    count.value++;
    // Kasih getar ringan pas nambah
    if (canVibrate.value) {
      Vibration.vibrate(duration: 50); // Getar 50 milidetik
    }
  }

  // Fungsi untuk reset hitungan
  void reset() {
    count.value = 0;
    // Kasih getar lebih lama pas reset
    if (canVibrate.value) {
      Vibration.vibrate(duration: 200); // Getar 200 milidetik
    }
  }
}
