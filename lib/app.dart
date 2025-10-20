import 'package:flutter/material.dart';
import 'package:multipractice_app/apps/json_conversions/screens/users.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Homepage')),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (c) => JsonToDartManualConversion(),
                  ),
                );
              },
              child: Text('Json to Dart Manual'),
            ),
          ],
        ),
      ),
    );
  }
}
