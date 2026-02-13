import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news/core/colors.dart';
import 'package:news/models/article_model.dart';
import 'package:news/services/news_service.dart';
import 'package:news/widgets/recommendation_card.dart';

class CategoryNewsScreen extends StatefulWidget {
  final String category;
  const CategoryNewsScreen({super.key, required this.category});

  @override
  State<CategoryNewsScreen> createState() => _CategoryNewsScreenState();
}

class _CategoryNewsScreenState extends State<CategoryNewsScreen> {
  late Future<List<Article>> _newsFuture;

  @override
  void initState() {
    super.initState();
    _newsFuture = NewsService().getNewsByCategory(
      widget.category.toLowerCase(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          widget.category,
          style: GoogleFonts.poppins(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: FutureBuilder<List<Article>>(
        future: _newsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text('failed to load news: ${snapshot.error}'),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text('No news found for this category.'),
            );
          }

          final articles = snapshot.data!;
          return ListView.builder(
            padding: EdgeInsets.all(16.w),
            itemCount: articles.length,
            itemBuilder: (context, index) {
              return RecommendationCard(
                news: {
                  "title": articles[index].title,
                  "author":
                      articles[index].author ??
                      articles[index].source ??
                      "Unknown",
                  "time": articles[index].publishedAt != null
                      ? DateFormat(
                          "dd/MM/yyyy",
                        ).format(DateTime.parse(articles[index].publishedAt!))
                      : "",
                  "imageUrl":
                      articles[index].urlToImage ??
                      "https://via.placeholder.com/150",
                  "content":
                      articles[index].content ??
                      articles[index].description ??
                      "",
                  "url": articles[index].url,
                  "category": widget.category,
                },
              );
            },
          );
        },
      ),
    );
  }
}
