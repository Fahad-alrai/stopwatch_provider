import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'stopwatch_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => StopwatchProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stopwatch with Provider',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: StopwatchScreen(),
    );
  }
}

class StopwatchScreen extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();

  StopwatchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stopwatchProvider = Provider.of<StopwatchProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Stopwatch')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              stopwatchProvider.elapsedTime,
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: stopwatchProvider.start,
                  child: const Text("Start"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: stopwatchProvider.pause,
                  child: const Text("Pause"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: stopwatchProvider.reset,
                  child: const Text("Reset"),
                ),
              ],
            ),
            const SizedBox(height: 20),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Record Name",
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.isNotEmpty) {
                  stopwatchProvider.saveRecord(nameController.text);
                  nameController.clear();
                }
              },
              child: const Text("Save Record"),
            ),
            const SizedBox(height: 20),
            const Text(
              "Saved Records",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: stopwatchProvider.records.length,
                itemBuilder: (context, index) {
                  final record = stopwatchProvider.records[index];
                  return ListTile(
                    title: Text(record.name),
                    subtitle: Text(record.time),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
