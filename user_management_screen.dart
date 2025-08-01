import 'package:flutter/material.dart';
import 'user_detail_screen.dart';

class UserManagementScreen extends StatelessWidget {
  const UserManagementScreen({Key? key}) : super(key: key);

  final List<Map<String, dynamic>> users = const [
    {
      'id': '001',
      'name': 'أحمد محمد',
      'email': 'ahmed@example.com',
      'role': 'عميل',
      'status': 'نشط',
      'joinDate': '2023-01-15'
    },
    {
      'id': '002',
      'name': 'شركة الأجزاء الممتازة',
      'email': 'parts@example.com',
      'role': 'تاجر',
      'status': 'معلق',
      'joinDate': '2023-02-20'
    },
    // ... المزيد من المستخدمين
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إدارة المستخدمين'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.filter_list), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                _buildStatCard('إجمالي المستخدمين', '248', Colors.blue),
                const SizedBox(width: 10),
                _buildStatCard('التجار', '56', Colors.green),
                const SizedBox(width: 10),
                _buildStatCard('المعلقين', '12', Colors.orange),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text(user['name'][0]),
                    ),
                    title: Text(user['name']),
                    subtitle: Text('${user['email']} - ${user['role']}'),
                    trailing: PopupMenuButton(
                      itemBuilder: (context) => [
                        const PopupMenuItem(child: Text('تفعيل الحساب')),
                        const PopupMenuItem(child: Text('تعطيل الحساب')),
                        const PopupMenuItem(child: Text('تعديل الصلاحيات')),
                        const PopupMenuItem(child: Text('عرض التفاصيل')),
                      ],
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => UserDetailScreen(user: user),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          // إضافة مستخدم جديد
        },
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Expanded(
      child: Card(
        color: color.withOpacity(0.1),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 12)),
              const SizedBox(height: 4),
              Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
            ],
          ),
        ),
      ),
    );
  }
}