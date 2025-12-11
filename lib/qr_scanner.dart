import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'storage_screen.dart';

class QRScannerScreen extends StatefulWidget {
  @override
  _QRScannerScreenState createState() => _QRScannerScreenState();
}

class _QRScannerScreenState extends State<QRScannerScreen> {
  MobileScannerController cameraController = MobileScannerController();
  bool isScanning = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Quét mã sản phẩm')),
      body: Stack(
        children: [
          MobileScanner(
            controller: cameraController,
            onDetect: (capture) {
              if (!isScanning) return;
              isScanning = false;
              final barcode = capture.barcodes.first;
              if (barcode.rawValue != null) {
                String scannedData = barcode.rawValue!;
                cameraController.stop();
                _handleScannedCode(scannedData);
              }
            },
          ),
        ],
      ),
    );
  }

  void _handleScannedCode(String code) {
    int existingIndex = StorageScreen.products.indexWhere((product) => product['code'] == code);

    if (existingIndex != -1) {
      // Mã đã tồn tại -> Hiện hộp thoại xác nhận
      _showExistingProductDialog(existingIndex);
    } else {
      // Mã mới -> Yêu cầu nhập thông tin sản phẩm
      _showSaveDialog(code);
    }
  }

  void _showExistingProductDialog(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Sản phẩm đã tồn tại"),
        content: Text("Bạn muốn làm gì?"),
        actions: [
          TextButton(
            child: Text("Hủy"),
            onPressed: () {
              Navigator.pop(context);
              isScanning = true; // Cho phép quét tiếp
            },
          ),
          TextButton(
            child: Text("Xuất hàng"),
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context); // Quay lại màn hình chính
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => StorageScreen(initialIndex: index)),
              );
            },
          ),
        ],
      ),
    );
  }

  void _showSaveDialog(String code) {
    TextEditingController nameController = TextEditingController();
    TextEditingController quantityController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Lưu sản phẩm"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Mã: $code"),
            TextField(controller: nameController, decoration: InputDecoration(labelText: "Tên sản phẩm")),
            TextField(controller: quantityController, decoration: InputDecoration(labelText: "Số lượng"), keyboardType: TextInputType.number),
          ],
        ),
        actions: [
          TextButton(
            child: Text("Hủy"),
            onPressed: () {
              Navigator.pop(context);
              isScanning = true; // Cho phép quét tiếp
            },
          ),
          TextButton(
            child: Text("Lưu"),
            onPressed: () {
              int quantity = int.tryParse(quantityController.text) ?? 0;
              if (nameController.text.isNotEmpty && quantity > 0) {
                StorageScreen.products.add({
                  'code': code,
                  'name': nameController.text,
                  'quantity': quantity,
                });
                Navigator.pop(context);
                Navigator.pop(context);
              }
            },
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    cameraController.dispose();
    super.dispose();
  }
}
