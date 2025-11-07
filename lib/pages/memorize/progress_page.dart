import 'package:flutter/material.dart';
import '../../services/memorize_service.dart';

class ProgressPage extends StatelessWidget {
  // TODO: replace demo user id
  final String userId = 'demoUserId';

  ProgressPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // For demo we compute simple progress: count approved / total requests
    return StreamBuilder(
      stream: MemorizeService().streamUserMemorizes(userId),
      builder: (context, AsyncSnapshot snapshot) {
        if (!snapshot.hasData)
          return Center(child: CircularProgressIndicator());
        final list = snapshot.data as List;
        final total = list.length;
        final approved = list.where((m) => m.status == 'approved').length;
        final percent = total == 0 ? 0.0 : (approved / total) * 100;

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text('Progress Hafalan'),
              SizedBox(height: 12),
              Text('Approved: $approved / $total'),
              SizedBox(height: 12),
              LinearProgressIndicator(value: total == 0 ? 0 : approved / total),
              SizedBox(height: 8),
              Text('${percent.toStringAsFixed(1)}%'),
            ],
          ),
        );
      },
    );
  }
}
