import 'package:flutter/material.dart';
import '../models/quote_model.dart';

class QuoteItemsTable extends StatelessWidget {
  final List<QuoteItem> items;
  final Function onAddItem;
  final Function(int) onRemoveItem;
  final Function(int, QuoteItem) onUpdateItem;
  final bool isTaxInclusive;

  const QuoteItemsTable({
    super.key,
    required this.items,
    required this.onAddItem,
    required this.onRemoveItem,
    required this.onUpdateItem,
    required this.isTaxInclusive,
  });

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
                Icon(Icons.list_alt, color: Colors.blue),
                SizedBox(width: 8),
                Text(
                  'Quote Items',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minWidth: MediaQuery.of(context).size.width - 32,
                ),
                child: DataTable(
                  headingRowColor: WidgetStateProperty.all(Colors.grey[100]),
                  columns: const [
                    DataColumn(label: Text('Product/Service')),
                    DataColumn(label: Text('Qty'), numeric: true),
                    DataColumn(label: Text('Rate'), numeric: true),
                    DataColumn(label: Text('Discount'), numeric: true),
                    DataColumn(label: Text('Tax %'), numeric: true),
                    DataColumn(label: Text('Total'), numeric: true),
                    DataColumn(label: Text('Action')),
                  ],
                  rows: items.asMap().entries.map((entry) {
                    final index = entry.key;
                    final item = entry.value;
                    return DataRow(cells: [
                      DataCell(
                        SizedBox(
                          width: 150,
                          child: TextFormField(
                            initialValue: item.productName,
                            decoration: const InputDecoration(
                              hintText: 'Product name',
                              border: OutlineInputBorder(),
                              contentPadding: EdgeInsets.symmetric(horizontal: 8),
                            ),
                            onChanged: (value) {
                              onUpdateItem(index, item.copyWith(productName: value));
                            },
                          ),
                        ),
                      ),
                      DataCell(
                        SizedBox(
                          width: 80,
                          child: TextFormField(
                            initialValue: item.quantity.toString(),
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              contentPadding: EdgeInsets.symmetric(horizontal: 8),
                            ),
                            onChanged: (value) {
                              final qty = int.tryParse(value) ?? 1;
                              onUpdateItem(index, item.copyWith(quantity: qty));
                            },
                          ),
                        ),
                      ),
                      DataCell(
                        SizedBox(
                          width: 100,
                          child: TextFormField(
                            initialValue: _formatCurrency(item.rate),
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              prefixText: '₹ ',  // Changed to rupee symbol
                              border: OutlineInputBorder(),
                              contentPadding: EdgeInsets.symmetric(horizontal: 8),
                            ),
                            onChanged: (value) {
                              final rate = double.tryParse(value) ?? 0.0;
                              onUpdateItem(index, item.copyWith(rate: rate));
                            },
                          ),
                        ),
                      ),
                      DataCell(
                        SizedBox(
                          width: 100,
                          child: TextFormField(
                            initialValue: _formatCurrency(item.discount),
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              prefixText: '₹ ',  // Changed to rupee symbol
                              border: OutlineInputBorder(),
                              contentPadding: EdgeInsets.symmetric(horizontal: 8),
                            ),
                            onChanged: (value) {
                              final discount = double.tryParse(value) ?? 0.0;
                              onUpdateItem(index, item.copyWith(discount: discount));
                            },
                          ),
                        ),
                      ),
                      DataCell(
                        SizedBox(
                          width: 80,
                          child: TextFormField(
                            initialValue: item.taxPercent.toStringAsFixed(1),
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              suffixText: '%',
                              border: OutlineInputBorder(),
                              contentPadding: EdgeInsets.symmetric(horizontal: 8),
                            ),
                            onChanged: (value) {
                              final tax = double.tryParse(value) ?? 0.0;
                              onUpdateItem(index, item.copyWith(taxPercent: tax));
                            },
                          ),
                        ),
                      ),
                      DataCell(
                        Text(
                          _formatCurrency(item.itemTotal),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      DataCell(
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => onRemoveItem(index),
                          tooltip: 'Remove item',
                        ),
                      ),
                    ]);
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: FilledButton.icon(
                icon: const Icon(Icons.add),
                label: const Text('Add Item'),
                onPressed: () => onAddItem(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatCurrency(double amount) {
    return amount.toStringAsFixed(2); // Remove $ symbol since we have prefix
  }
}

extension QuoteItemCopyWith on QuoteItem {
  QuoteItem copyWith({
    String? productName,
    int? quantity,
    double? rate,
    double? discount,
    double? taxPercent,
    bool? isTaxInclusive,
  }) {
    return QuoteItem(
      productName: productName ?? this.productName,
      quantity: quantity ?? this.quantity,
      rate: rate ?? this.rate,
      discount: discount ?? this.discount,
      taxPercent: taxPercent ?? this.taxPercent,
      isTaxInclusive: isTaxInclusive ?? this.isTaxInclusive,
    );
  }
}