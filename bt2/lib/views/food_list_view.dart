import 'package:flutter/material.dart';
import '../models/food_model.dart';
import '../widgets/food_item.dart';

class FoodListView extends StatelessWidget {
  final List<Food> foods = [
    Food(name: "Phở Bò", description: "Phở Bò Đặc Biệt", price: "65,000 VNĐ", imageUrl: "https://via.placeholder.com/150"),
    Food(name: "Bún Chả", description: "Bún Chả Hà Nội", price: "55,000 VNĐ", imageUrl: "https://via.placeholder.com/150"),
    Food(name: "Cơm Tấm", description: "Cơm Tấm Sườn Bì Chả", price: "50,000 VNĐ", imageUrl: "https://via.placeholder.com/150"),
    Food(name: "Bánh Mì", description: "Bánh Mì Thịt Nướng", price: "35,000 VNĐ", imageUrl: "https://via.placeholder.com/150"),
    Food(name: "Gỏi Cuốn", description: "Gỏi Cuốn Tôm Thịt", price: "40,000 VNĐ", imageUrl: "https://via.placeholder.com/150"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Hiển thị MSSV ngay tiêu đề để chấm điểm
        title: const Text("DANH SÁCH MÓN ĂN - 6451071028"),
        backgroundColor: Colors.indigo,
        centerTitle: true,
      ),
      body: ListView.builder( // Yêu cầu sử dụng ListView
        itemCount: foods.length,
        itemBuilder: (context, index) {
          return FoodItem(food: foods[index]);
        },
      ),
    );
  }
}