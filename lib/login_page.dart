import 'package:flutter/material.dart';
import 'home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController usernameController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  int attempt = 0;

  bool blocked = false;

  void login() {
    String username = usernameController.text;

    String password = passwordController.text;

    if (blocked) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Login diblokir karena terlalu banyak percobaan'),
        ),
      );

      return;
    }

    if (password.length < 8) {
      attempt++;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Password minimal 8 karakter. Percobaan ke-$attempt'),
        ),
      );

      if (attempt >= 3) {
        blocked = true;

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Login diblokir')));
      }

      return;
    }

    if (username == "admin" && password == "admin123") {
      attempt = 0;

      Navigator.pushReplacement(
        context,

        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    } else {
      attempt++;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Login gagal ke-$attempt')));

      if (attempt >= 3) {
        blocked = true;

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Login diblokir')));
      }
    }
  }

  void resetLogin() {
    setState(() {
      attempt = 0;
      blocked = false;
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Login berhasil direset')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff0f2027), Color(0xff203a43), Color(0xff2c5364)],

            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: Center(
          child: SingleChildScrollView(
            child: Container(
              margin: const EdgeInsets.all(25),

              padding: const EdgeInsets.all(25),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(25),

                boxShadow: const [
                  BoxShadow(color: Colors.black26, blurRadius: 10),
                ],
              ),

              child: Column(
                mainAxisSize: MainAxisSize.min,

                children: [
                  const Icon(Icons.lock, size: 100, color: Colors.blue),

                  const SizedBox(height: 20),

                  const Text(
                    'Secure Notes',

                    style: TextStyle(fontSize: 38, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 40),

                  TextField(
                    controller: usernameController,

                    decoration: InputDecoration(
                      hintText: 'Username',

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  TextField(
                    controller: passwordController,

                    obscureText: true,

                    decoration: InputDecoration(
                      hintText: 'Password',

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: ElevatedButton(
                      onPressed: login,

                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),

                      child: const Text(
                        'LOGIN',

                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  SizedBox(
                    width: double.infinity,
                    height: 50,

                    child: OutlinedButton(
                      onPressed: resetLogin,

                      child: const Text('RESET LOGIN'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
