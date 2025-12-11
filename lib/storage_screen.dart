import 'package:flutter/material.dart';

class StorageScreen extends StatefulWidget {
  static List<Map<String, dynamic>> products = [];
  final int? initialIndex;

  StorageScreen({this.initialIndex});

  @override
  _StorageScreenState createState() => _StorageScreenState();
}

class _StorageScreenState extends State<StorageScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.initialIndex != null) {
      Future.delayed(Duration.zero, () {
        _showExportDialog(widget.initialIndex!);
      });
    }
  }

  void _showExportDialog(int index) {
    TextEditingController quantityController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Xuất hàng"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Tên: ${StorageScreen.products[index]['name']}"),
            TextField(
              controller: quantityController,
              decoration: InputDecoration(labelText: "Số lượng xuất"),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(child: Text("Hủy"), onPressed: () => Navigator.pop(context)),
          TextButton(
            child: Text("Xuất"),
            onPressed: () {
              int exportQuantity = int.tryParse(quantityController.text) ?? 0;
              if (exportQuantity > 0 && exportQuantity <= StorageScreen.products[index]['quantity']) {
                setState(() {
                  StorageScreen.products[index]['quantity'] -= exportQuantity;
                  if (StorageScreen.products[index]['quantity'] == 0) {
                    StorageScreen.products.removeAt(index);
                  }
                });
                Navigator.pop(context);
              }
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Kho hàng')),
      body: StorageScreen.products.isEmpty
          ? Center(child: Text("Chưa có sản phẩm nào"))
          : ListView.builder(
        itemCount: StorageScreen.products.length,
        itemBuilder: (context, index) {
          final product = StorageScreen.products[index];
          return ListTile(
            title: Text(product['name']),
            subtitle: Text("Mã: ${product['code']} | Số lượng: ${product['quantity']}"),
            onTap: () => _showExportDialog(index),
          );
        },
      ),
    );
  }
}
