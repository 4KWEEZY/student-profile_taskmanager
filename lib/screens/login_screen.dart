import 'package:flutter/material.dart';
import 'profile_screen.dart'; // Ensure this matches your filename

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            TextField(
              controller: _emailController, 
              decoration: const InputDecoration(labelText: "Email")
            ),
            TextField(
              controller: _passwordController, 
              decoration: const InputDecoration(labelText: "Password"), 
              obscureText: true
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Part D-b requirement
                print("Email: ${_emailController.text}");
                print("Password: ${_passwordController.text}");
              },
              child: const Text("Sign In"),
            ),
            const SizedBox(height: 10),
            // Part D-c requirement
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProfileScreen()),
                );
              },
              child: const Text("Go to Profile"),
            ),
          ],
        ),
      ),
    );
  }
}