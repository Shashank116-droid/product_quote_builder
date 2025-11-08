import 'package:flutter/material.dart';
import '../models/quote_model.dart';

class TotalSummary extends StatelessWidget {
  final Quote quote;

  const TotalSummary({super.key, required this.quote});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.calculate, color: Colors.blue),
                SizedBox(width: 8),
                Text(
                  'Quote Summary',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildSummaryRow('Subtotal:', _formatCurrency(quote.subtotal)),
            _buildSummaryRow('Tax (${_calculateAverageTax()}%):', _formatCurrency(quote.totalTax)),
            const Divider(),
            _buildSummaryRow(
              'Grand Total:',
              _formatCurrency(quote.grandTotal),
              isTotal: true,
            ),
            const SizedBox(height: 8),
            Chip(
              label: Text(
                'Status: ${_formatStatus(quote.status)}',
                style: const TextStyle(color: Colors.white),
              ),
              backgroundColor: _getStatusColor(quote.status),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              fontSize: isTotal ? 16 : 14,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              fontSize: isTotal ? 18 : 14,
              color: isTotal ? Colors.green : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  String _formatCurrency(double amount) {
    return '₹${amount.toStringAsFixed(2)}';  // Changed to rupee symbol
  }

  String _formatStatus(QuoteStatus status) {
    return status.toString().split('.').last.toUpperCase();
  }

  Color _getStatusColor(QuoteStatus status) {
    switch (status) {
      case QuoteStatus.draft:
        return Colors.orange;
      case QuoteStatus.sent:
        return Colors.blue;
      case QuoteStatus.accepted:
        return Colors.green;
    }
  }

  double _calculateAverageTax() {
    if (quote.items.isEmpty) return 0.0;
    final totalTaxableAmount = quote.items.fold(0.0, (sum, item) => sum + item.itemSubtotal);
    if (totalTaxableAmount == 0) return 0.0;
    return (quote.totalTax / totalTaxableAmount * 100);
  }
}