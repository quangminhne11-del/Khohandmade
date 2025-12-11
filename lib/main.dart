import 'package:flutter/material.dart';
import 'qr_scanner.dart';
import 'storage_screen.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: HomeScreen(),
  ));
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Quản lý sản phẩm')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: Text('Quét mã'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => QRScannerScreen()),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text('Lưu trữ'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => StorageScreen()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
