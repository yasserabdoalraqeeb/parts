import 'package:flutter/material.dart';

class AppSettingsScreen extends StatelessWidget {
  const AppSettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الإضافات والإعدادات')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildSettingsSection('إعدادات النظام', [
            _buildSettingsItem('إشعارات النظام', Icons.notifications, () {}),
            _buildSettingsItem('إعدادات الدفع', Icons.payment, () {}),
            _buildSettingsItem('النسخ الاحتياطي', Icons.backup, () {}),
          ]),
          const SizedBox(height: 20),
          _buildSettingsSection('الإضافات', [
            _buildSettingsItem('إضافة وسائل دفع', Icons.attach_money, () {}),
            _buildSettingsItem('التكامل مع منصات أخرى', Icons.link, () {}),
            _buildSettingsItem('تحليلات متقدمة', Icons.analytics, () {}),
          ]),
          const SizedBox(height: 20),
          _buildSettingsSection('الأمان', [
            _buildSettingsItem('إدارة الصلاحيات', Icons.security, () {}),
            _buildSettingsItem('سجل الأحداث', Icons.history, () {}),
            _buildSettingsItem('تغيير كلمة المرور', Icons.lock, () {}),
          ]),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(String title, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        Card(
          child: Column(children: items),
        ),
      ],
    );
  }

  Widget _buildSettingsItem(String title, IconData icon, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}