// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:quran_app/controllers/tasbih_controller.dart';

// class TasbihPage extends StatelessWidget {
//   TasbihPage({Key? key}) : super(key: key);

//   // Daftarkan controller-nya
//   final TasbihController controller = Get.put(TasbihController());

//   @override
//   Widget build(BuildContext context) {
//     final Color primaryColor = Theme.of(context).primaryColor;

//     return Scaffold(
//       body: SafeArea(
//         child: Column(
//           children: [
//             // Header
//             Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Text(
//                 "Tasbih Digital",
//                 style: TextStyle(
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black87,
//                 ),
//               ),
//             ),

//             // Konten Utama
//             Expanded(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   // Tampilan Angka
//                   Container(
//                     width: 200,
//                     height: 100,
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(16),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.grey.withOpacity(0.1),
//                           blurRadius: 10,
//                           offset: Offset(0, 5),
//                         ),
//                       ],
//                       border: Border.all(color: primaryColor.withOpacity(0.3)),
//                     ),
//                     child: Center(
//                       child: Obx(() => Text(
//                             "${controller.count.value}",
//                             style: TextStyle(
//                               fontSize: 64,
//                               fontWeight: FontWeight.w600,
//                               color: Colors.black87,
//                             ),
//                           )),
//                     ),
//                   ),

//                   SizedBox(height: 48),

//                   // Tombol TAP Utama
//                   GestureDetector(
//                     onTap: controller.increment,
//                     child: Container(
//                       width: 200,
//                       height: 200,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         gradient: LinearGradient(
//                           begin: Alignment.topLeft,
//                           end: Alignment.bottomRight,
//                           colors: [
//                             primaryColor.withOpacity(0.8),
//                             primaryColor,
//                           ],
//                         ),
//                         boxShadow: [
//                           BoxShadow(
//                             color: primaryColor.withOpacity(0.4),
//                             blurRadius: 20,
//                             offset: Offset(0, 10),
//                           ),
//                         ],
//                       ),
//                       child: Center(
//                         child: Text(
//                           "TAP",
//                           style: TextStyle(
//                             fontSize: 32,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.white,
//                             letterSpacing: 2,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),

//                   SizedBox(height: 48),

//                   // Tombol Reset
//                   IconButton(
//                     icon: Icon(Icons.refresh_rounded),
//                     iconSize: 32,
//                     color: Colors.grey,
//                     onPressed: controller.reset,
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

