import 'package:flutter/material.dart';
import 'offer_detail_screen.dart';

class OffersManagementScreen extends StatelessWidget {
  const OffersManagementScreen({Key? key}) : super(key: key);

  final List<Map<String, dynamic>> offers = const [
    {
      'id': 'OFF-5001',
      'orderId': 'ORD-1001',
      'seller': 'شركة الأجزاء الممتازة',
      'price': '450 ر.س',
      'status': 'مقبول',
      'date': '2023-05-12'
    },
    // ... المزيد من العروض
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إدارة العروض'),
        actions: [
          IconButton(icon: const Icon(Icons.download), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                _buildOfferStat('العروض الجديدة', '15', Colors.blue),
                const SizedBox(width: 10),
                _buildOfferStat('المقبولة', '32', Colors.green),
                const SizedBox(width: 10),
                _buildOfferStat('المرفوضة', '8', Colors.red),
              ],
            ),
          ),
          Expanded(
            child: DataTable(
              columns: const [
                DataColumn(label: Text('رقم العرض')),
                DataColumn(label: Text('رقم الطلب')),
                DataColumn(label: Text('التاجر')),
                DataColumn(label: Text('السعر')),
                DataColumn(label: Text('الحالة')),
              ],
              rows: offers.map((offer) {
                return DataRow(
                  cells: [
                    DataCell(Text(offer['id'])),
                    DataCell(Text(offer['orderId'])),
                    DataCell(Text(offer['seller'])),
                    DataCell(Text(offer['price'])),
                    DataCell(
                      Chip(
                        label: Text(offer['status']),
                        backgroundColor: _getOfferStatusColor(offer['status']),
                      ),
                    ),
                  ],
                  onSelectChanged: (selected) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => OfferDetailScreen(offer: offer),
                      ),
                    );
                  },
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Color _getOfferStatusColor(String status) {
    switch (status) {
      case 'مقبول':
        return Colors.green[100]!;
      case 'مرفوض':
        return Colors.red[100]!;
      case 'بانتظار الرد':
        return Colors.blue[100]!;
      default:
        return Colors.grey[100]!;
    }
  }

  Widget _buildOfferStat(String title, String count, Color color) {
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
}