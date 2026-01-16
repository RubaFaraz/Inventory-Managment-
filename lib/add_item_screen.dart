import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddItemScreen extends StatefulWidget {
  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => AddItemScreenState();
}

class AddItemScreenState extends State<AddItemScreen> {
  final nameCtrl = TextEditingController();
  final catCtrl = TextEditingController();
  final qtyCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  final formKey = GlobalKey<FormState>();

  Future<void> saveItem() async {
    if (!formKey.currentState!.validate()) return;

    final data = {
      'name': nameCtrl.text.trim(),
      'category': catCtrl.text.trim(),
      'quantity': int.parse(qtyCtrl.text.trim()),
      'price': double.parse(priceCtrl.text.trim()),
    };

    await FirebaseFirestore.instance.collection('items').add(data);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Item Added')),
    );

    // Clear fields but don't navigate away
    nameCtrl.clear();
    catCtrl.clear();
    qtyCtrl.clear();
    priceCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Light background
      appBar: AppBar(
        title: const Text('Add New Item'),
        backgroundColor: const Color(0xFF004D40), // Dark Teal
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            elevation: 8,
            shadowColor: Colors.teal.shade100,
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Enter Item Details',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF004D40), // Dark Teal
                      ),
                    ),
                    const SizedBox(height: 24),
                    TextFormField(
                      controller: nameCtrl,
                      decoration: inputDecoration('Item Name'),
                      validator: (val) => val!.isEmpty ? 'Enter item name' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: catCtrl,
                      decoration: inputDecoration('Category'),
                      validator: (val) => val!.isEmpty ? 'Enter category' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: qtyCtrl,
                      keyboardType: TextInputType.number,
                      decoration: inputDecoration('Quantity'),
                      validator: (val) => int.tryParse(val!) == null
                          ? 'Enter valid quantity'
                          : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: priceCtrl,
                      keyboardType: TextInputType.number,
                      decoration: inputDecoration('Price'),
                      validator: (val) => double.tryParse(val!) == null
                          ? 'Enter valid price'
                          : null,
                    ),
                    const SizedBox(height: 30),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: saveItem,
                        icon: const Icon(Icons.save),
                        label: const Text('Save Item'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF004D40), // Dark Teal
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          textStyle: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.teal.shade50, // Light teal background
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Color(0xFF004D40), width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}
