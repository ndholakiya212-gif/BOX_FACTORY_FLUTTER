import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';

class CustomerPlaceOrderScreen extends StatefulWidget {
  const CustomerPlaceOrderScreen({super.key});

  @override
  State<CustomerPlaceOrderScreen> createState() => _CustomerPlaceOrderScreenState();
}

class _CustomerPlaceOrderScreenState extends State<CustomerPlaceOrderScreen> {
  String _selectedBoxType = 'Standard 3-Ply Box';
  String _selectedPrinting = 'None';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F6F4),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: AppColors.textDark,
        elevation: 0,
        title: const Text('Place Order', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Box Type', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textDark)),
            const SizedBox(height: 12),
            _buildBoxTypeCard('Standard 3-Ply Box', '₹4.50', '3-Ply · 120 GSM', 'min 500'),
            const SizedBox(height: 8),
            _buildBoxTypeCard('Heavy Duty 5-Ply Box', '₹7.80', '5-Ply · 180 GSM', 'min 200'),
            const SizedBox(height: 8),
            _buildBoxTypeCard('Export Grade 7-Ply Box', '₹13.50', '7-Ply · 200 GSM', 'min 100'),
            const SizedBox(height: 8),
            _buildBoxTypeCard('Printed Colour Box', '₹11.00', '5-Ply · 160 GSM', 'min 500'),
            const SizedBox(height: 24),

            const Text('Box Dimensions (cm)', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.textDark)),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _buildDimensionField('Length', '30')),
                const SizedBox(width: 12),
                Expanded(child: _buildDimensionField('Width', '20')),
                const SizedBox(width: 12),
                Expanded(child: _buildDimensionField('Height', '15')),
              ],
            ),
            const SizedBox(height: 24),

            RichText(
              text: const TextSpan(
                text: 'Quantity (boxes)',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textGrey),
                children: [
                  TextSpan(text: ' *', style: TextStyle(color: AppColors.error)),
                ],
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: TextEditingController(text: '500'),
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFEBEBEB))),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFEBEBEB))),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.primary)),
              ),
            ),
            const SizedBox(height: 24),

            const Text('Printing', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textGrey)),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildPrintingChip('None'),
                  const SizedBox(width: 8),
                  _buildPrintingChip('1-colour'),
                  const SizedBox(width: 8),
                  _buildPrintingChip('2-colour'),
                  const SizedBox(width: 8),
                  _buildPrintingChip('Full colour'),
                ],
              ),
            ),
            const SizedBox(height: 24),

            const Text('Special Instructions (optional)', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.textGrey)),
            const SizedBox(height: 8),
            TextField(
              maxLines: 3,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: 'e.g. Need logo print, fragile sticker, specific GSM...',
                hintStyle: const TextStyle(color: AppColors.textGrey, fontSize: 13),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFEBEBEB))),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFEBEBEB))),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.primary)),
              ),
            ),
            const SizedBox(height: 24),

            // Estimated Quote Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFAD6428),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Estimated Quote', style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  _buildQuoteRow('Rate/box', '₹29.91'),
                  const SizedBox(height: 8),
                  _buildQuoteRow('Subtotal (500 boxes)', '₹14,955.52'),
                  const SizedBox(height: 8),
                  _buildQuoteRow('GST @ 18%', '₹2,691.994'),
                  const SizedBox(height: 16),
                  const Divider(color: Colors.white30),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('Total Estimate', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                      Text('₹17,647.514', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text('* Final price confirmed after factory review', style: TextStyle(color: Colors.white70, fontSize: 10)),
                ],
              ),
            ),
            const SizedBox(height: 24),

            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.check),
              label: const Text('Submit Order Request', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFFD97706),
                backgroundColor: Colors.white,
                side: const BorderSide(color: Color(0xFFD97706)),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildBoxTypeCard(String title, String price, String subtitle1, String subtitle2) {
    final isSelected = _selectedBoxType == title;
    return InkWell(
      onTap: () => setState(() => _selectedBoxType = title),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFDF6ED) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? const Color(0xFFD97706) : const Color(0xFFEBEBEB)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.textDark)),
                    const SizedBox(width: 8),
                    Text(price, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFFD97706))),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(subtitle1, style: const TextStyle(fontSize: 11, color: AppColors.textGrey)),
                    const SizedBox(width: 24),
                    Text(subtitle2, style: const TextStyle(fontSize: 11, color: AppColors.textGrey)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDimensionField(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textGrey)),
        const SizedBox(height: 4),
        TextField(
          controller: TextEditingController(text: value),
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFEBEBEB))),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFEBEBEB))),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: AppColors.primary)),
          ),
        ),
      ],
    );
  }

  Widget _buildPrintingChip(String label) {
    final isSelected = _selectedPrinting == label;
    return InkWell(
      onTap: () => setState(() => _selectedPrinting = label),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFD97706) : const Color(0xFFF3F4F6),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.textGrey,
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildQuoteRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 13)),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 13)),
      ],
    );
  }
}
