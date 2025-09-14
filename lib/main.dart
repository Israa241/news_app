import 'package:flutter/material.dart';
import 'package:news_app/pages/home_page.dart';
import 'package:dio/dio.dart';
import 'package:news_app/services/news_service.dart';

void main() {
  runApp(newsApp());
}

class newsApp extends StatelessWidget {
  const newsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: homePage());
  }
}
