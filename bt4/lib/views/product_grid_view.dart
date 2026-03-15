import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../widgets/product_tile.dart';

class ProductGridView extends StatelessWidget {
  final List<Product> products = [
    Product(name: "Giày Chạy Bộ Nam", price: "950,000 đ", imageUrl: "https://picsum.photos/id/21/200/200"),
    Product(name: "Áo Thun Tập Luyện", price: "320,000 đ", imageUrl: "https://picsum.photos/id/250/200/200"),
    Product(name: "Bóng Đá Thế Thao", price: "510,000 đ", imageUrl: "https://picsum.photos/id/1050/200/200"),
    Product(name: "Túi Đựng Đồ Gym", price: "415,000 đ", imageUrl: "https://picsum.photos/id/488/200/200"),
    Product(name: "Mũ Lưỡi Trai", price: "185,000 đ", imageUrl: "https://picsum.photos/id/668/200/200"),
    Product(name: "Vớ Thể Thao Cao Cấp", price: "95,000 đ", imageUrl: "https://picsum.photos/id/103/200/200"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cửa Hàng Thể Thao - 6451071028"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        // Sử dụng GridView.count theo gợi ý
        child: GridView.count(
          crossAxisCount: 2, // Hiển thị 2 cột
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 0.8, // Điều chỉnh tỷ lệ khung hình cho đẹp
          children: products.map((p) => ProductTile(product: p)).toList(),
        ),
      ),
    );
  }
}