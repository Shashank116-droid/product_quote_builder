import 'package:flutter/material.dart';
import '../models/quote_model.dart';
import '../widgets/client_info_form.dart';
import '../widgets/quote_items_table.dart';
import '../widgets/total_summary.dart';
import 'quote_preview_screen.dart';

class QuoteFormScreen extends StatefulWidget {
  const QuoteFormScreen({super.key});

  @override
  State<QuoteFormScreen> createState() => _QuoteFormScreenState();
}

class _QuoteFormScreenState extends State<QuoteFormScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late Quote _quote;

  @override
  void initState() {
    super.initState();
    _quote = Quote(
      clientInfo: ClientInfo.empty(),
      items: [
        QuoteItem(
          productName: '',
          quantity: 1,
          rate: 0.0,
          discount: 0.0,
          taxPercent: 0.0,
        ),
      ],
    );
  }

  void _addQuoteItem() {
    setState(() {
      _quote.items.add(QuoteItem(
        productName: '',
        quantity: 1,
        rate: 0.0,
        discount: 0.0,
        taxPercent: 0.0,
        isTaxInclusive: _quote.isTaxInclusive,
      ));
    });
  }

  void _removeQuoteItem(int index) {
    if (_quote.items.length > 1) {
      setState(() {
        _quote.items.removeAt(index);
      });
    }
  }

  void _updateQuoteItem(int index, QuoteItem item) {
    setState(() {
      _quote.items[index] = item;
    });
  }

  void _updateClientInfo(ClientInfo clientInfo) {
    setState(() {
      _quote.clientInfo = clientInfo;
    });
  }

  void _toggleTaxMode(bool? value) {
    if (value != null) {
      setState(() {
        _quote.isTaxInclusive = value;
        for (var item in _quote.items) {
          item.isTaxInclusive = value;
        }
      });
    }
  }

  void _showPreview() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => QuotePreviewScreen(quote: _quote),
        ),
      );
    }
  }

  void _saveAsDraft() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      setState(() {
        _quote.status = QuoteStatus.draft;
      });
      _showSnackBar('Quote saved as draft');
    }
  }

  void _sendQuote() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      setState(() {
        _quote.status = QuoteStatus.sent;
      });
      _showSnackBar('Quote sent successfully!');
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Quote Builder'),
        actions: [
          IconButton(
            icon: const Icon(Icons.preview),
            onPressed: _showPreview,
            tooltip: 'Preview Quote',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Tax Mode Toggle
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      const Icon(Icons.calculate, color: Colors.blue),
                      const SizedBox(width: 8),
                      const Text(
                        'Tax Calculation Mode:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 16),
                      Switch(
                        value: _quote.isTaxInclusive,
                        onChanged: _toggleTaxMode,
                      ),
                      Text(
                        _quote.isTaxInclusive
                            ? 'Tax Inclusive'
                            : 'Tax Exclusive',
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Client Information
              ClientInfoForm(
                clientInfo: _quote.clientInfo,
                onChanged: _updateClientInfo,
              ),

              const SizedBox(height: 24),

              // Quote Items Table
              QuoteItemsTable(
                items: _quote.items,
                onAddItem: _addQuoteItem,
                onRemoveItem: _removeQuoteItem,
                onUpdateItem: _updateQuoteItem,
                isTaxInclusive: _quote.isTaxInclusive,
              ),

              const SizedBox(height: 24),

              // Total Summary
              TotalSummary(quote: _quote),

              const SizedBox(height: 32),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.save),
                      label: const Text('Save Draft'),
                      onPressed: _saveAsDraft,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: FilledButton.icon(
                      icon: const Icon(Icons.send),
                      label: const Text('Send Quote'),
                      onPressed: _sendQuote,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
