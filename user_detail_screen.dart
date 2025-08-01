import 'package:flutter/material.dart';

class UserDetailScreen extends StatelessWidget {
  final Map<String, dynamic> user;

  const UserDetailScreen({required this.user, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('تفاصيل المستخدم: ${user['name']}')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailRow('الاسم:', user['name']),
            _buildDetailRow('البريد الإلكتروني:', user['email']),
            _buildDetailRow('الدور:', user['role']),
            _buildDetailRow('الحالة:', user['status']),
            _buildDetailRow('تاريخ الانضمام:', user['joinDate']),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              child: const Text('تعديل المعلومات'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(width: 10),
          Text(value),
        ],
      ),
    );
  }
}