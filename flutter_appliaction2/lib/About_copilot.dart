import 'package:flutter/material.dart';

class AboutCopilot extends StatelessWidget {
  const AboutCopilot({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Copilot", style: new TextStyle(color: Colors.white)),
        backgroundColor:  const Color.fromARGB(255, 112, 152, 212),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(padding: EdgeInsets.all(8.0)),
            Text(
              "This is the About Copilot page.",
              style: TextStyle(fontSize: 18.0),
            ),
            Padding(padding: EdgeInsets.all(8.0)),
            Icon(Icons.adb, size: 50.0, color: Colors.blue),
          ],
        ),
      ),
    );
  }
}
