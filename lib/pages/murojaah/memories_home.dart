import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MurojaahHomePage extends StatelessWidget {
  final rooms = FirebaseFirestore.instance.collection("murojaah_rooms");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Murojaah Live")),

      body: StreamBuilder<QuerySnapshot>(
        stream: rooms.orderBy("created_at", descending: true).snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData)
            return Center(child: CircularProgressIndicator());

          final docs = snapshot.data!.docs;

          if (docs.isEmpty) {
            return Center(
              child: Text(
                "Belum ada room.\nBuat room pertama 😊",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            );
          }

          return ListView.builder(
            padding: EdgeInsets.all(12),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final data = docs[index].data() as Map<String, dynamic>;

              return Card(
                elevation: 2,
                margin: EdgeInsets.only(bottom: 12),
                child: ListTile(
                  title: Text(data["name"] ?? "-"),
                  subtitle: Text(
                    "${data["surah"]} • Ayat ${data["ayat_start"]}-${data["ayat_end"]}",
                  ),
                  trailing: Icon(Icons.arrow_forward_ios, size: 18),
                  onTap: () {
                    Get.toNamed("/murojaah-room", arguments: docs[index].id);
                  },
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed("/create-murojaah-room");
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
