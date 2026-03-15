import 'package:flutter/material.dart';
import '../views/news_feed_view.dart';

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NewsFeedView(),
    );
  }
}