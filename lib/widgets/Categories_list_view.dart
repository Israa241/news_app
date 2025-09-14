import 'package:flutter/material.dart';
import 'package:news_app/models/Category_model.dart';
import 'package:news_app/widgets/Category_item.dart';

class CategoriesListView extends StatelessWidget {
  const CategoriesListView({super.key});

  final List<CategoryModel> Categories = const [
    CategoryModel(CategoryName: 'Health', img: 'assets/health.jpg'),
    CategoryModel(CategoryName: 'Technology', img: 'assets/technology.jpg'),
    CategoryModel(CategoryName: 'Sports', img: 'assets/sports.jpg'),
    CategoryModel(CategoryName: 'Business', img: 'assets/business.jpg'),
    CategoryModel(
      CategoryName: 'Entertainment',
      img: 'assets/entertaiment.jpg',
    ),
    CategoryModel(CategoryName: 'Science', img: 'assets/science.jpg'),
    CategoryModel(CategoryName: 'General', img: 'assets/general.jpg'),
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 85,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: Categories.length,
        itemBuilder: (item, index) {
          return CategoryCard(category: Categories[index]);
        },
      ),
    );
  }
}
