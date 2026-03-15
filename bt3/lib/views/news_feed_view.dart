import 'package:flutter/material.dart';
import '../models/news_model.dart';
import '../widgets/news_card.dart';

class NewsFeedView extends StatelessWidget {
  final List<NewsArticle> articles = [
    NewsArticle(
      title: "Article Title 1: Flutter is awesome!",
      description: "Learn about cross-platform development with the latest news on Flutter framework updates.",
      imageUrl: "https://picsum.photos/id/1/400/200",
    ),
    NewsArticle(
      title: "Article Title 2: Local Coffee Shop Opens",
      description: "The cozy new cafe, 'The Daily Grind,' offers local brews and a relaxing atmosphere.",
      imageUrl: "https://picsum.photos/id/42/400/200",
    ),
    NewsArticle(
      title: "Article Title 3: New Tech Gadgets",
      description: "Discover the newest smartphones, smartwatches, and innovative devices hitting the market.",
      imageUrl: "https://picsum.photos/id/60/400/200",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("News - 6451071028"), // MSSV của bạn
        backgroundColor: Colors.blueAccent,
      ),
      // Sử dụng SingleChildScrollView theo gợi ý đề bài
      body: SingleChildScrollView(
        child: Column(
          children: articles.map((item) => NewsCard(article: item)).toList(),
        ),
      ),
    );
  }
}