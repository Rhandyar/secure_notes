import 'package:flutter/material.dart';
import 'login_page.dart';

void main() {
  runApp(const SecureNotesApp());
}

class SecureNotesApp extends StatelessWidget {
  const SecureNotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Secure Notes',

      theme: ThemeData(primarySwatch: Colors.deepPurple),

      home: const LoginPage(),
    );
  }
}
