import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import 'customer_place_order_screen.dart';

class CustomerCatalogScreen extends StatelessWidget {
  const CustomerCatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F6F4),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textDark,
        elevation: 0,
        title: const Text('Box Catalog', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Search
            TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: 'Search box type or ply...',
                hintStyle: const TextStyle(color: AppColors.textGrey, fontSize: 14),
                prefixIcon: const Icon(Icons.search, color: AppColors.textGrey, size: 20),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFEBEBEB))),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFEBEBEB))),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.primary)),
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
            const SizedBox(height: 16),

            // Alert
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFDF6D5),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Icon(Icons.lightbulb_outline, color: Color(0xFFD97706), size: 16),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'All boxes are custom-made to your dimensions. Prices shown are base rates per box (excl. GST).',
                      style: TextStyle(color: Color(0xFF8D5524), fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Catalog Items
            _buildCatalogItem(
              context,
              color: const Color(0xFF16A34A),
              title: 'Standard 3-Ply Box',
              price: '₹4.50',
              subtitle: '3-Ply · 120 GSM · Any up to 40x30x30 cm',
              minQty: 'Min qty: 500 boxes',
            ),
            const SizedBox(height: 16),
            _buildCatalogItem(
              context,
              color: const Color(0xFFD97706),
              title: 'Heavy Duty 5-Ply Box',
              price: '₹7.80',
              subtitle: '5-Ply · 180 GSM · Any up to 60x50x50 cm',
              minQty: 'Min qty: 200 boxes',
              isPopular: true,
            ),
            const SizedBox(height: 16),
            _buildCatalogItem(
              context,
              color: const Color(0xFF2563EB),
              title: 'Export Grade 7-Ply Box',
              price: '₹13.50',
              subtitle: '7-Ply · 200 GSM · Any up to 80x60x60 cm',
              minQty: 'Min qty: 100 boxes',
            ),
            const SizedBox(height: 16),
            _buildCatalogItem(
              context,
              color: const Color(0xFF8D5524),
              title: 'Printed Colour Box',
              price: '₹11.00',
              subtitle: '5-Ply · 160 GSM · Any up to 50x40x40 cm',
              minQty: 'Min qty: 500 boxes',
              isPopular: true,
            ),
            const SizedBox(height: 16),
            _buildCatalogItem(
              context,
              color: const Color(0xFF8B5CF6),
              title: 'Die-Cut Display Box',
              price: '₹9.20',
              subtitle: '3-Ply · 140 GSM · Custom die cut design',
              minQty: 'Min qty: 1,000 boxes',
            ),
            const SizedBox(height: 16),
            _buildCatalogItem(
              context,
              color: const Color(0xFF78350F),
              title: 'Telescopic Master Box',
              price: '₹16.00',
              subtitle: '5-Ply · 180 GSM · Outer + inner tray set',
              minQty: 'Min qty: 50 boxes',
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildCatalogItem(
    BuildContext context, {
    required Color color,
    required String title,
    required String price,
    required String subtitle,
    required String minQty,
    bool isPopular = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEBEBEB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Top color bar
          Container(
            height: 6,
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isPopular) ...[
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFDF6ED),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.star, color: Color(0xFFD97706), size: 12),
                        SizedBox(width: 4),
                        Text('Popular', style: TextStyle(color: Color(0xFFD97706), fontSize: 10, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppColors.textDark)),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(price, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: color)),
                        const Text('per box', style: TextStyle(color: AppColors.textGrey, fontSize: 10)),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: AppColors.textGrey, fontSize: 11)),
                const SizedBox(height: 16),
                const Divider(color: Color(0xFFEBEBEB), height: 1),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(minQty, style: const TextStyle(color: AppColors.textGrey, fontSize: 11)),
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const CustomerPlaceOrderScreen()));
                      },
                      icon: const Icon(Icons.add, size: 14),
                      label: const Text('Order Now', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: color,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        elevation: 0,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
