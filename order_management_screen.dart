import 'package:flutter/material.dart';

class OrderManagementScreen extends StatelessWidget {
  const OrderManagementScreen({Key? key}) : super(key: key);

  final List<Map<String, dynamic>> orders = const [
    {
      'id': 'ORD-1001',
      'customer': 'أحمد محمد',
      'part': 'مساعد أمامي',
      'status': 'قيد المراجعة',
      'date': '2023-05-10',
      'amount': '450 ر.س'
    },
    // ... المزيد من الطلبات
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إدارة الطلبات'),
        actions: [
          IconButton(icon: const Icon(Icons.filter_alt), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                _buildOrderStat('الطلبات الجديدة', '24', Colors.blue),
                const SizedBox(width: 10),
                _buildOrderStat('قيد التنفيذ', '18', Colors.orange),
                const SizedBox(width: 10),
                _buildOrderStat('مكتملة', '156', Colors.green),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ExpansionTile(
                    title: Text('طلب #${order['id']}'),
                    subtitle: Text('العميل: ${order['customer']}'),
                    trailing: Chip(
                      label: Text(order['status']),
                      backgroundColor: _getStatusColor(order['status']),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            _buildOrderDetail('القطعة:', order['part']),
                            _buildOrderDetail('التاريخ:', order['date']),
                            _buildOrderDetail('المبلغ:', order['amount']),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                OutlinedButton(
                                  onPressed: () {},
                                  child: const Text('تفاصيل الطلب'),
                                ),
                                ElevatedButton(
                                  onPressed: () {},
                                  child: const Text('تغيير الحالة'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'قيد المراجعة':
        return Colors.blue[100]!;
      case 'قيد التنفيذ':
        return Colors.orange[100]!;
      case 'مكتملة':
        return Colors.green[100]!;
      default:
        return Colors.grey[100]!;
    }
  }

  Widget _buildOrderStat(String title, String count, Color color) {
    return Expanded(
      child: Card(
        color: color.withOpacity(0.1),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              Text(title, style: const TextStyle(fontSize: 12)),
              const SizedBox(height: 4),
              Text(count, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOrderDetail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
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