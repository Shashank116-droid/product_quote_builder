import 'package:flutter/material.dart';
import '../models/quote_model.dart';

class ClientInfoForm extends StatefulWidget {
  final ClientInfo clientInfo;
  final Function(ClientInfo) onChanged;

  const ClientInfoForm({
    super.key,
    required this.clientInfo,
    required this.onChanged,
  });

  @override
  State<ClientInfoForm> createState() => _ClientInfoFormState();
}

class _ClientInfoFormState extends State<ClientInfoForm> {
  final _nameController = TextEditingController();
  final _addressController = TextEditingController();
  final _referenceController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.clientInfo.name;
    _addressController.text = widget.clientInfo.address;
    _referenceController.text = widget.clientInfo.reference;
  }

  @override
  void didUpdateWidget(covariant ClientInfoForm oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.clientInfo.name != _nameController.text) {
      _nameController.text = widget.clientInfo.name;
    }
    if (widget.clientInfo.address != _addressController.text) {
      _addressController.text = widget.clientInfo.address;
    }
    if (widget.clientInfo.reference != _referenceController.text) {
      _referenceController.text = widget.clientInfo.reference;
    }
  }

  void _updateClientInfo() {
    widget.onChanged(ClientInfo(
      name: _nameController.text,
      address: _addressController.text,
      reference: _referenceController.text,
      quoteDate: widget.clientInfo.quoteDate,
    ));
  }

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
                Icon(Icons.business, color: Colors.blue),
                SizedBox(width: 8),
                Text(
                  'Client Information',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Client Name *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter client name';
                }
                return null;
              },
              onChanged: (value) => _updateClientInfo(),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _addressController,
              decoration: const InputDecoration(
                labelText: 'Address *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on),
              ),
              maxLines: 2,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter address';
                }
                return null;
              },
              onChanged: (value) => _updateClientInfo(),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _referenceController,
              decoration: const InputDecoration(
                labelText: 'Reference Number',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.numbers),
              ),
              onChanged: (value) => _updateClientInfo(),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _addressController.dispose();
    _referenceController.dispose();
    super.dispose();
  }
}
