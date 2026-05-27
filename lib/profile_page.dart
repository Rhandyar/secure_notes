import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              ClipOval(
                child: Image.asset(
                  'assets/rhandy.jpeg',

                  width: 140,
                  height: 140,

                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Rhandy Arkan',

                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              const Text('1002240022', style: TextStyle(fontSize: 20)),

              const SizedBox(height: 10),

              const Text('Teknologi Informasi', style: TextStyle(fontSize: 20)),

              const SizedBox(height: 10),

              const Text(
                'Secure Notes App',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
