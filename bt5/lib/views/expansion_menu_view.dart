import 'package:flutter/material.dart';
import '../models/item_model.dart';

class ExpansionMenuView extends StatefulWidget {
  @override
  _ExpansionMenuViewState createState() => _ExpansionMenuViewState();
}

class _ExpansionMenuViewState extends State<ExpansionMenuView> {
  // 3 danh mục theo yêu cầu: Fruits, Vegetables, Drinks
  final List<CategoryItem> _data = [
    CategoryItem(headerValue: 'Fruits', expandedValues: ['🍎 Apple', '🍌 Banana', '🍊 Orange']),
    CategoryItem(headerValue: 'Vegetables', expandedValues: ['🥦 Broccoli', '🥕 Carrot', '🍅 Tomato']),
    CategoryItem(headerValue: 'Drinks', expandedValues: ['☕ Coffee', '🍵 Tea', '🥤 Soda']),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Category Menu - 6451071028"),
        backgroundColor: Colors.lightBlue,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text("Expansion Menu\nUsing ExpansionPanelList",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center),
            ),
            ExpansionPanelList(
              expansionCallback: (int index, bool isExpanded) {
                setState(() {
                  _data[index].isExpanded = !isExpanded;
                });
              },
              children: _data.map<ExpansionPanel>((CategoryItem item) {
                return ExpansionPanel(
                  headerBuilder: (BuildContext context, bool isExpanded) {
                    return ListTile(title: Text(item.headerValue, style: const TextStyle(fontWeight: FontWeight.bold)));
                  },
                  body: Column(
                    children: item.expandedValues.map((val) => ListTile(title: Text(val))).toList(),
                  ),
                  isExpanded: item.isExpanded,
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}