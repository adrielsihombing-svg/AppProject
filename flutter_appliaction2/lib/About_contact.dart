import 'package:flutter/material.dart';

class AboutContact extends StatelessWidget {
  const AboutContact({super.key});

  @override
  Widget build(BuildContext context) {
    return new Container(
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(padding: EdgeInsets.all(8.0)),
            Text(
              "This is the About Contact page.",
              style: TextStyle(fontSize: 18.0),
            ),
            Padding(padding: EdgeInsets.all(8.0)),
            Icon(Icons.contact_phone, size: 50.0, color: Colors.blue),
          ],
        ),
      ),
    );
  }
}
