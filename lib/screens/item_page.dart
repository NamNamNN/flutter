import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/item.dart';
import '../models/supplier.dart';
import '../services/item_service.dart';
import '../services/supplier_service.dart';

class ItemPage extends StatelessWidget {
  const ItemPage({super.key});

  @override
  Widget build(BuildContext context) {
    final itemService = context.watch<ItemService>();
    final supplierService = context.read<SupplierService>();
    final Color mainBlue = Colors.blueAccent;

    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: itemService.items.length,
        itemBuilder: (context, index) {
          final item = itemService.items[index];
          final supplier = supplierService.suppliers.firstWhere(
                (s) => s.id == item.supplierId,
            orElse: () => Supplier(
              id: 'unknown',
              name: 'Unknown',
              address: '',
              phone: '',
            ),
          );

          final supplierName = supplier.name;

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            elevation: 3,
            child: ListTile(
              title: Text(item.name),
              subtitle: Text(
                  'Nhà cung cấp: $supplierName\nSố lượng: ${item.quantity} - Đơn giá: ${item.price}'),
              isThreeLine: true,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.orange),
                    onPressed: () => _showEditDialog(context, item),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: () => itemService.removeItem(item.id),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: mainBlue,
        child: const Icon(Icons.add),
        onPressed: () => _showAddDialog(context),
      ),
    );
  }

  // Dialog thêm mới
  void _showAddDialog(BuildContext context) {
    final idController = TextEditingController();
    final nameController = TextEditingController();
    final quantityController = TextEditingController();
    final priceController = TextEditingController();
    final supplierService = context.read<SupplierService>();
    String selectedSupplierId =
    supplierService.suppliers.isNotEmpty ? supplierService.suppliers[0].id : 'unknown';

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Thêm hàng hóa'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: idController,
                  decoration: const InputDecoration(labelText: 'Mã hàng'),
                  keyboardType: TextInputType.text,
                ),
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Tên hàng'),
                  keyboardType: TextInputType.text,
                ),
                DropdownButtonFormField<String>(
                  value: selectedSupplierId,
                  decoration: const InputDecoration(labelText: 'Nhà cung cấp'),
                  items: [
                    ...supplierService.suppliers.map(
                          (s) => DropdownMenuItem(
                        value: s.id,
                        child: Text(s.name),
                      ),
                    ),
                    const DropdownMenuItem(
                      value: 'unknown',
                      child: Text('Unknown'),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedSupplierId = value!;
                    });
                  },
                ),
                TextField(
                  controller: quantityController,
                  decoration: const InputDecoration(labelText: 'Số lượng'),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: priceController,
                  decoration: const InputDecoration(labelText: 'Đơn giá'),
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Hủy')),
            ElevatedButton(
              onPressed: () {
                final item = Item(
                  id: idController.text.trim(),
                  name: nameController.text.trim(),
                  supplierId: selectedSupplierId,
                  quantity: int.tryParse(quantityController.text.trim()) ?? 0,
                  price: double.tryParse(priceController.text.trim()) ?? 0,
                );
                context.read<ItemService>().addItem(item);
                Navigator.pop(context);
              },
              child: const Text('Thêm'),
            ),
          ],
        ),
      ),
    );
  }

  // Dialog sửa
  void _showEditDialog(BuildContext context, Item item) {
    final nameController = TextEditingController(text: item.name);
    final quantityController = TextEditingController(text: item.quantity.toString());
    final priceController = TextEditingController(text: item.price.toString());
    final supplierService = context.read<SupplierService>();
    String selectedSupplierId = item.supplierId;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Sửa hàng hóa'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Tên hàng'),
                  keyboardType: TextInputType.text,
                ),
                DropdownButtonFormField<String>(
                  value: selectedSupplierId,
                  decoration: const InputDecoration(labelText: 'Nhà cung cấp'),
                  items: [
                    ...supplierService.suppliers.map(
                          (s) => DropdownMenuItem(
                        value: s.id,
                        child: Text(s.name),
                      ),
                    ),
                    const DropdownMenuItem(
                      value: 'unknown',
                      child: Text('Unknown'),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      selectedSupplierId = value!;
                    });
                  },
                ),
                TextField(
                  controller: quantityController,
                  decoration: const InputDecoration(labelText: 'Số lượng'),
                  keyboardType: TextInputType.number,
                ),
                TextField(
                  controller: priceController,
                  decoration: const InputDecoration(labelText: 'Đơn giá'),
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Hủy')),
            ElevatedButton(
              onPressed: () {
                final updated = item.copyWith(
                  name: nameController.text.trim(),
                  supplierId: selectedSupplierId,
                  quantity: int.tryParse(quantityController.text.trim()),
                  price: double.tryParse(priceController.text.trim()),
                );
                context.read<ItemService>().updateItem(updated);
                Navigator.pop(context);
              },
              child: const Text('Lưu'),
            ),
          ],
        ),
      ),
    );
  }
}
