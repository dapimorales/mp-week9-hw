import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:mp_week9_hw/fcm_token_card.dart';

class UserInfoScreen extends StatelessWidget {
  final User user;
  const UserInfoScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard User'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => FirebaseAuth.instance.signOut(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const Icon(Icons.verified_user, size: 72, color: Colors.blue),
              const SizedBox(height: 12),
              const Text(
                'Login Berhasil!',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.email),
                  title: Text(user.email ?? '-'),
                  subtitle: Text('UID: ${user.uid}'),
                ),
              ),
              const SizedBox(height: 16),
              const FcmTokenCard(),
            ],
          ),
        ),
      ),
    );
  }
}