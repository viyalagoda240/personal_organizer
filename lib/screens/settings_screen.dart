import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/user_info.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  String _currency = 'USD';
  String _themeMode = 'system'; // system, light, dark, colorful

  @override
  void initState() {
    super.initState();
    final userBox = Hive.box<UserInfo>('userBox');
    if (userBox.isNotEmpty) {
      final user = userBox.getAt(0)!;
      _firstNameController.text = user.firstName;
      _lastNameController.text = user.lastName;
      _currency = user.currency;
    }
  }

  Future<void> _saveChanges() async {
    if (_formKey.currentState!.validate()) {
      final userBox = Hive.box<UserInfo>('userBox');
      final user = userBox.getAt(0)!;
      user.firstName = _firstNameController.text;
      user.lastName = _lastNameController.text;
      user.currency = _currency;
      await user.save();

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Settings updated successfully!'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  Widget _buildCard({required Widget child}) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(vertical: 10),
      shadowColor: Colors.deepPurple.shade100,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: child,
      ),
    );
  }

  Widget _buildThemeButton({
    required IconData icon,
    required String value,
    required Color color,
  }) {
    final bool isSelected = _themeMode == value;
    return GestureDetector(
      onTap: () {
        setState(() => _themeMode = value);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Theme changed to ${_themeMode.toUpperCase()} mode',
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected ? color.withOpacity(0.15) : Colors.grey.shade200,
          border: Border.all(
            color: isSelected ? color : Colors.grey.shade400,
            width: isSelected ? 2.5 : 1,
          ),
        ),
        child: Icon(icon, color: color, size: 26),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple.shade400,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple.shade50, Colors.white],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                // Profile info section
                _buildCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: const [
                          Icon(Icons.person, color: Colors.deepPurple),
                          SizedBox(width: 8),
                          Text(
                            'Profile Info',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.deepPurple,
                            ),
                          ),
                        ],
                      ),
                      const Divider(),
                      TextFormField(
                        controller: _firstNameController,
                        decoration: const InputDecoration(
                          labelText: 'First Name',
                          prefixIcon: Icon(Icons.badge_outlined),
                        ),
                        validator: (val) =>
                            val == null || val.isEmpty ? 'Enter first name' : null,
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: _lastNameController,
                        decoration: const InputDecoration(
                          labelText: 'Last Name',
                          prefixIcon: Icon(Icons.account_circle_outlined),
                        ),
                        validator: (val) =>
                            val == null || val.isEmpty ? 'Enter last name' : null,
                      ),
                      const SizedBox(height: 10),
                      DropdownButtonFormField<String>(
                        initialValue: _currency,
                        items: const [
                          DropdownMenuItem(value: 'USD', child: Text('USD')),
                          DropdownMenuItem(value: 'EUR', child: Text('EUR')),
                          DropdownMenuItem(value: 'LKR', child: Text('LKR')),
                          DropdownMenuItem(value: 'INR', child: Text('INR')),
                        ],
                        onChanged: (val) => setState(() => _currency = val!),
                        decoration: const InputDecoration(
                          labelText: 'Currency',
                          prefixIcon: Icon(Icons.attach_money_outlined),
                        ),
                      ),
                    ],
                  ),
                ),

                // Theme selection section
                _buildCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: const [
                          Icon(Icons.color_lens, color: Colors.deepPurple),
                          SizedBox(width: 8),
                          Text(
                            'Theme Mode',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.deepPurple,
                            ),
                          ),
                        ],
                      ),
                      const Divider(),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildThemeButton(
                              icon: Icons.light_mode_rounded,
                              value: 'light',
                              color: Colors.orangeAccent),
                          _buildThemeButton(
                              icon: Icons.dark_mode_rounded,
                              value: 'dark',
                              color: Colors.indigo),
                          _buildThemeButton(
                              icon: Icons.settings_suggest_rounded,
                              value: 'system',
                              color: Colors.grey),
                          _buildThemeButton(
                              icon: Icons.palette_rounded,
                              value: 'colorful',
                              color: Colors.purpleAccent),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),
                ElevatedButton.icon(
                  onPressed: _saveChanges,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.save),
                  label: const Text(
                    'Save Changes',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
