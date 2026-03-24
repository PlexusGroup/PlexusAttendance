import 'package:flutter/material.dart';

import 'screens/registration_screen.dart';
import 'services/api_service.dart';

void main() {
  runApp(const ZamIdApp());
}

class ZamIdApp extends StatelessWidget {
  const ZamIdApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ZamID Prototype',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.green, useMaterial3: true),
      home: RegistrationScreen(
        apiService: ApiService(baseUrl: 'http://10.0.2.2:4000'),
      ),
    );
  }
}
