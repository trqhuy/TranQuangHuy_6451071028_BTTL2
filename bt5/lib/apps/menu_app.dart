import 'package:flutter/material.dart';
import '../views/expansion_menu_view.dart';

class MenuApp extends StatelessWidget {
  const MenuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ExpansionMenuView(),
    );
  }
}