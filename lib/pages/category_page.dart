import 'package:flutter/material.dart';
import 'package:news_app/widgets/news_list_view_builder.dart';

class categoryPage extends StatelessWidget {
  const categoryPage({super.key, required this.category});
  final String category;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: CustomScrollView(
          slivers: [NewsListViewBuilder(category: category)],
        ),
      ),
    );
  }
}
