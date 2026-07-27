import 'package:flutter/material.dart';
import '../../main.dart';
import 'package:alu_walla/core/models/action_log.dart';
import 'package:alu_walla/core/repositories/admin_repository.dart';

class ActionLogsScreen extends StatelessWidget {
  const ActionLogsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final adminRepo = AdminRepository(isar);

    return Scaffold(
      appBar: AppBar(
        title: const Text('System Audit Logs'),
        backgroundColor: Colors.deepOrange,
      ),
      body: FutureBuilder<List<ActionLog>>(
        // This triggers the fetch function we just wrote
        future: adminRepo.getAllLogs(),
        builder: (context, snapshot) {
          // 1. Show a loading spinner while fetching data
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          // 2. Handle any errors
          else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          // 3. Handle the empty state if no logs exist
          else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No logs found.'));
          }

          // 4. Build the list of logs
          final logs = snapshot.data!;
          return ListView.builder(
            itemCount: logs.length,
            itemBuilder: (context, index) {
              final log = logs[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: const Icon(Icons.security, color: Colors.deepOrange),
                  title: Text(
                    log.actionType.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text('${log.actorName} - ${log.notes}'),
                  trailing: Text(
                    '${log.timestamp.hour}:${log.timestamp.minute.toString().padLeft(2, '0')}',
                    style: const TextStyle(color: Colors.grey),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
