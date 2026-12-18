import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/user_info.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userBox = Hive.box<UserInfo>('userBox');
    final user = userBox.isNotEmpty ? userBox.getAt(0)! : null;

    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: user == null
            ? const Text('No user info found.')
            : Text(
                'Welcome, ${user.firstName} ${user.lastName}!\nCurrency: ${user.currency}',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18),
              ),
      ),
    );
  }
}
