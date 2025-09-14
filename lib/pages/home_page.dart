import 'package:flutter/material.dart';
import 'package:news_app/models/Article_model.dart';
import 'package:news_app/services/news_service.dart';
import 'package:news_app/widgets/Categories_list_view.dart';
import 'package:news_app/widgets/Category_item.dart';
import 'package:news_app/widgets/news_list_view.dart';
import 'package:news_app/widgets/news_list_view_builder.dart';
import 'package:news_app/widgets/news_tile.dart';

class homePage extends StatelessWidget {
  const homePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        elevation: 0,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('News', style: TextStyle(color: Colors.black, fontSize: 22)),
            Text('Cloud', style: TextStyle(color: Colors.orange, fontSize: 22)),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: CategoriesListView()),
            SliverToBoxAdapter(child: SizedBox(height: 32)),
            NewsListViewBuilder(category: 'general',),
          ],
        ),
      ),
    );
  }
}
