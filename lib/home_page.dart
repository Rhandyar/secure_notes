import 'package:flutter/material.dart';

import 'encryption_helper.dart';
import 'profile_page.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController noteController = TextEditingController();

  String encryptedText = '';

  void encryptNote() {
    String note = noteController.text;

    if (note.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Catatan tidak boleh kosong')),
      );

      return;
    }

    String result = EncryptionHelper.encryptText(note);

    setState(() {
      encryptedText = result;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Catatan berhasil dienkripsi')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Secure Notes'),

        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,

                MaterialPageRoute(builder: (context) => const ProfilePage()),
              );
            },

            icon: const Icon(Icons.person),
          ),

          IconButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,

                MaterialPageRoute(builder: (context) => const LoginPage()),

                (route) => false,
              );
            },

            icon: const Icon(Icons.logout),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: noteController,

              maxLines: 4,

              decoration: InputDecoration(
                hintText: 'Masukkan catatan rahasia',

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: encryptNote,

                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),

                child: const Text('ENKRIPSI CATATAN'),
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'Hasil Enkripsi',

              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.grey.shade200,

                borderRadius: BorderRadius.circular(15),
              ),

              child: Text(encryptedText),
            ),
          ],
        ),
      ),
    );
  }
}
