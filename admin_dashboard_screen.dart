import 'package:flutter/material.dart';
import 'user_management_screen.dart';
import 'order_management_screen.dart';
import 'offers_management_screen.dart';
import 'performance_dashboard.dart';
import 'app_settings_screen.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({Key? key}) : super(key: key);

  void _navigateTo(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Colors.indigo;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('لوحة مدير التطبيق'),
          backgroundColor: primaryColor,
          centerTitle: true,
          elevation: 4,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            children: [
              _buildDashboardCard(
                icon: Icons.people,
                label: 'إدارة المستخدمين',
                color: Colors.blue,
                onTap: () => _navigateTo(context, const UserManagementScreen()),
              ),
              _buildDashboardCard(
                icon: Icons.shopping_cart,
                label: 'إدارة الطلبات',
                color: Colors.green,
                onTap: () => _navigateTo(context, const OrderManagementScreen()),
              ),
              _buildDashboardCard(
                icon: Icons.local_offer,
                label: 'إدارة العروض',
                color: Colors.orange,
                onTap: () => _navigateTo(context, const OffersManagementScreen()),
              ),
              _buildDashboardCard(
                icon: Icons.bar_chart,
                label: 'مراقبة الأداء',
                color: Colors.purple,
                onTap: () => _navigateTo(context, const PerformanceDashboard()),
              ),
              _buildDashboardCard(
                icon: Icons.settings,
                label: 'الإعدادات',
                color: Colors.grey,
                onTap: () => _navigateTo(context, const AppSettingsScreen()),
              ),
            ],
          ),
        ),
        drawer: _buildDrawer(context, primaryColor),
      ),
    );
  }

  Widget _buildDashboardCard({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 5,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.white,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: color),
              const SizedBox(height: 12),
              Text(
                label,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context, Color primaryColor) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: primaryColor),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.admin_panel_settings, size: 40, color: Colors.indigo),
                ),
                SizedBox(height: 10),
                Text('مدير النظام', style: TextStyle(color: Colors.white, fontSize: 18)),
                Text('admin@app.com', style: TextStyle(color: Colors.white70, fontSize: 14)),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.dashboard),
            title: const Text('الرئيسية'),
            onTap: () => Navigator.pop(context),
          ),
          ListTile(
            leading: const Icon(Icons.people),
            title: const Text('إدارة المستخدمين'),
            onTap: () => _navigateTo(context, const UserManagementScreen()),
          ),
          ListTile(
            leading: const Icon(Icons.shopping_cart),
            title: const Text('إدارة الطلبات'),
            onTap: () => _navigateTo(context, const OrderManagementScreen()),
          ),
          ListTile(
            leading: const Icon(Icons.local_offer),
            title: const Text('إدارة العروض'),
            onTap: () => _navigateTo(context, const OffersManagementScreen()),
          ),
          ListTile(
            leading: const Icon(Icons.bar_chart),
            title: const Text('مراقبة الأداء'),
            onTap: () => _navigateTo(context, const PerformanceDashboard()),
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('الإعدادات'),
            onTap: () => _navigateTo(context, const AppSettingsScreen()),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('تسجيل الخروج', style: TextStyle(color: Colors.red)),
            onTap: () {
              Navigator.pushReplacementNamed(context, '/loginAdmin');
            },
          ),
        ],
      ),
    );
  }
}