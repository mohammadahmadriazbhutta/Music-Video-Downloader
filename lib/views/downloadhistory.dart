import 'package:flutter/material.dart';

class DownloadHistoryPage extends StatelessWidget {
  final List<String> history;
  final Function(String) onDelete;

  const DownloadHistoryPage({
    super.key,
    required this.history,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("📂 Download History"),
        centerTitle: true,
      ),
      body: history.isEmpty
          ? const Center(child: Text("No downloads yet 😕"))
          : ListView.builder(
              itemCount: history.length,
              itemBuilder: (context, index) {
                final item = history[index];
                return ListTile(
                  leading: const Icon(Icons.music_note, color: Colors.green),
                  title: Text(item),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => onDelete(item),
                  ),
                );
              },
            ),
    );
  }
}
