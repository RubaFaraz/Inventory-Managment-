import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class EditItemScreen extends StatefulWidget {
  final String docId;
  final Map<String, dynamic> item;

  const EditItemScreen({super.key, required this.docId, required this.item});

  @override
  State<EditItemScreen> createState() => EditItemScreenState();
}

class EditItemScreenState extends State<EditItemScreen> {
  late TextEditingController nameController;
  late TextEditingController categoryController;
  late TextEditingController quantityController;
  late TextEditingController priceController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.item['name']);
    categoryController = TextEditingController(text: widget.item['category']);
    quantityController = TextEditingController(text: widget.item['quantity'].toString());
    priceController = TextEditingController(text: widget.item['price'].toString());
  }

  void updateItem() async {
    try {
      await FirebaseFirestore.instance.collection('items').doc(widget.docId).update({
        'name': nameController.text.trim(),
        'category': categoryController.text.trim(),
        'quantity': int.tryParse(quantityController.text.trim()) ?? 0,
        'price': double.tryParse(priceController.text.trim()) ?? 0.0,
      });

      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Item updated successfully!')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to update item.')),
      );
    }
  }

  Widget buildField(String label, TextEditingController controller, TextInputType type, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        keyboardType: type,
        style: const TextStyle(color: Colors.black),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.green.shade900),
          labelText: label,
          labelStyle: TextStyle(color: Colors.green.shade900),
          filled: true,
          fillColor: Colors.white,
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.green, width: 2),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Edit Item",
          style: TextStyle(fontSize: 26, letterSpacing: 1.2),
        ),
        backgroundColor: Colors.green,
        elevation: 4,
      ),
      body: SingleChildScrollView(
        child: Align(
          alignment: const Alignment(0, -0.3),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Card(
              color: const Color(0xFFccffcc), // light green background
              elevation: 10,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Edit Item Details",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.green.shade900,
                        decoration: TextDecoration.underline,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 20),
                    buildField("Item Name", nameController, TextInputType.text, Icons.inventory),
                    buildField("Category", categoryController, TextInputType.text, Icons.category),
                    buildField("Quantity", quantityController, TextInputType.number, Icons.numbers),
                    buildField("Price", priceController, TextInputType.number, Icons.price_change),
                    const SizedBox(height: 25),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: updateItem,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green.shade700,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 6,
                        ),
                        child: const Text(
                          "Save Changes",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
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
}
