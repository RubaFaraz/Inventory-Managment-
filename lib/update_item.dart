import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UpdateItemScreen extends StatefulWidget {
  final DocumentSnapshot item;
  const UpdateItemScreen({super.key, required this.item});

  @override
  State<UpdateItemScreen> createState() => UpdateItemScreenState();
}

class UpdateItemScreenState extends State<UpdateItemScreen> {
  late TextEditingController nameCtrl;
  late TextEditingController catCtrl;
  late TextEditingController qtyCtrl;
  late TextEditingController priceCtrl;

  @override
  void initState() {
    super.initState();
    nameCtrl = TextEditingController(text: widget.item['name']);
    catCtrl = TextEditingController(text: widget.item['category']);
    qtyCtrl = TextEditingController(text: widget.item['quantity'].toString());
    priceCtrl = TextEditingController(text: widget.item['price'].toString());
  }

  Future<void> updateItem() async {
    final data = {
      'name': nameCtrl.text.trim(),
      'category': catCtrl.text.trim(),
      'quantity': int.parse(qtyCtrl.text.trim()),
      'price': double.parse(priceCtrl.text.trim()),
    };

    await FirebaseFirestore.instance
        .collection('items')
        .doc(widget.item.id)
        .update(data);

    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Item Updated')));
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Update Item')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextFormField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Item Name'),
            ),
            TextFormField(
              controller: catCtrl,
              decoration: const InputDecoration(labelText: 'Category'),
            ),
            TextFormField(
              controller: qtyCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Quantity'),
            ),
            TextFormField(
              controller: priceCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Price'),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: updateItem,
              icon: const Icon(Icons.update),
              label: const Text('Update Item'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.lightBlue,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
