import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'register_screen.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Spacer(),
            // Rocket Logo
            const Icon(Icons.rocket_launch, size: 120, color: Colors.deepOrange),
            const SizedBox(height: 40),

            const Text(
              'Welcome to My App',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.normal),
            ),
            const SizedBox(height: 32),

            // Rounded Login Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32.0),
              child: SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    shape: const StadiumBorder(), // Makes the button fully rounded
                  ),
                  child: const Text('Login', style: TextStyle(fontSize: 16)),
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Create Account Link
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const RegisterScreen()),
                );
              },
              child: const Text(
                  'Create an account',
                  style: TextStyle(color: Colors.deepPurple, fontSize: 12)
              ),
            ),

            const Spacer(),

            // Developer Credit
            const Padding(
              padding: EdgeInsets.only(bottom: 24.0),
              child: Text(
                  'Developed by Jetsada Wijit',
                  style: TextStyle(color: Colors.black87, fontSize: 12)
              ),
            ),
          ],
        ),
      ),
    );
  }
}
