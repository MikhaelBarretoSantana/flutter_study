import 'package:flutter/material.dart';
import 'package:flutter_plugin_lab/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyApp2 extends StatefulWidget {
  const MyApp2({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp2> {
  TextEditingController _controller = TextEditingController();
  String _storedValue = "";

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Flutter Plugin Lab",
      home: Scaffold(
        appBar: AppBar(title: const Text("Explore Plugins in Flutter")),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: _controller,
                decoration: const InputDecoration(labelText: "Enter some text"),
              ),
              const SizedBox(
                height: 16,
              ), // Adds Space between TextField And Save Button
              ElevatedButton(
                onPressed: _saveData,
                child: const Text("Save Data"),
              ),
              const SizedBox(
                height: 16,
              ), // Adds space between Save and Load button
              ElevatedButton(
                onPressed: _loadData,
                child: const Text("Load Data"),
              ),
              const SizedBox(
                height: 16,
              ), // Adds space between load button and text
              Text("Stored Value: $_storedValue"),
            ],
          ),
        ),
      ),
    );
  }

  void _saveData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString("myKey", _controller.text);
  }

  void _loadData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _storedValue = prefs.getString("myKey") ?? "No Data";
    });
  }
}
