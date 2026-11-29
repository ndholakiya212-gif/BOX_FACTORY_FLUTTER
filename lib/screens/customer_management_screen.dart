import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class CustomerManagementScreen extends StatelessWidget {
  const CustomerManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Customer Management'),
        centerTitle: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add, size: 18),
              label: const Text('Add'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search customers...',
                prefixIcon: const Icon(Icons.search, color: AppColors.textGrey),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                fillColor: AppColors.surface,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // Customers List
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              children: [
                _buildCustomerCard(
                  initials: 'AE',
                  avatarColor: AppColors.primary,
                  name: 'ABC Electronics',
                  contact: '9876543210',
                  ordersCount: '1 orders',
                ),
                _buildCustomerCard(
                  initials: 'GT',
                  avatarColor: const Color(0xFF8D6E63),
                  name: 'Ganesh Traders',
                  contact: '9988776655',
                  ordersCount: '1 orders',
                ),
                _buildCustomerCard(
                  initials: 'SP',
                  avatarColor: AppColors.purple,
                  name: 'Shree Packaging',
                  contact: '9123456789',
                  ordersCount: '1 orders',
                ),
                _buildCustomerCard(
                  initials: 'RR',
                  avatarColor: AppColors.info,
                  name: 'Reliance Retail',
                  contact: '9000000001',
                  ordersCount: '1 orders',
                ),
                _buildCustomerCard(
                  initials: 'MI',
                  avatarColor: const Color(0xFF2563EB), // Blue
                  name: 'Mehta Industries',
                  contact: '9765432100',
                  ordersCount: '1 orders',
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerCard({
    required String initials,
    required Color avatarColor,
    required String name,
    required String contact,
    required String ordersCount,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: avatarColor,
            radius: 24,
            child: Text(
              initials,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 4),
                Text(
                  contact,
                  style: const TextStyle(color: AppColors.textGrey, fontSize: 13),
                ),
                const SizedBox(height: 4),
                Text(
                  ordersCount,
                  style: const TextStyle(color: AppColors.textGrey, fontSize: 13),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.primaryLight.withOpacity(0.5),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'Order',
              style: TextStyle(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
