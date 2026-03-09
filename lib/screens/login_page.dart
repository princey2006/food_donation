import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    String userType = 'Donor';

    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: passwordController,
              decoration: const InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            DropdownButton<String>(
              value: userType,
              items: const [
                DropdownMenuItem(value: 'Donor', child: Text('Donor')),
                DropdownMenuItem(value: 'Receiver', child: Text('Receiver')),
              ],
              onChanged: (val) {
                if (val != null) userType = val;
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (userType == 'Donor') {
                  Navigator.pushNamed(context, '/donor');
                } else {
                  Navigator.pushNamed(context, '/receiver');
                }
              },
              child: const Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}
