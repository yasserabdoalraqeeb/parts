import 'package:flutter/material.dart';

class PerformanceDashboard extends StatelessWidget {
  const PerformanceDashboard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('لوحة مراقبة الأداء')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text('إحصائيات الأداء', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              childAspectRatio: 1.5,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: [
                _buildPerformanceCard(Icons.shopping_cart, 'إجمالي الطلبات', '1,248', Colors.blue),
                _buildPerformanceCard(Icons.attach_money, 'إجمالي المبيعات', '245,800 ر.س', Colors.green),
                _buildPerformanceCard(Icons.people, 'عدد العملاء', '428', Colors.purple),
                _buildPerformanceCard(Icons.store, 'عدد التجار', '76', Colors.orange),
              ],
            ),
            const SizedBox(height: 20),
            const Text('أحدث الطلبات', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            _buildRecentOrdersTable(),
            const SizedBox(height: 20),
            const Text('أداء النظام', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            _buildSystemPerformanceChart(),
          ],
        ),
      ),
    );
  }

  Widget _buildPerformanceCard(IconData icon, String title, String value, Color color) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(height: 10),
            Text(title, style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 5),
            Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentOrdersTable() {
    return DataTable(
      columns: const [
        DataColumn(label: Text('رقم الطلب')),
        DataColumn(label: Text('التاريخ')),
        DataColumn(label: Text('المبلغ')),
        DataColumn(label: Text('الحالة')),
      ],
      rows: const [
        DataRow(cells: [
          DataCell(Text('ORD-1042')),
          DataCell(Text('2023-06-15')),
          DataCell(Text('720 ر.س')),
          DataCell(Chip(label: Text('مكتمل'))),
        ]),
        // يمكن إضافة المزيد من الصفوف
      ],
    );
  }

  Widget _buildSystemPerformanceChart() {
    return Container(
      height: 200,
      margin: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Center(
        child: Text('رسم بياني لأداء النظام', style: TextStyle(color: Colors.grey)),
      ),
    );
  }
}