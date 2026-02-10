import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news/core/colors.dart';
import 'package:news/models/article_model.dart';
import 'package:news/screens/settings_screen.dart';
import 'package:news/services/news_service.dart';
import 'package:news/widgets/breaking_news_card.dart';
import 'package:news/widgets/recommendation_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Article>> _breakingNewsFuture;
  late Future<List<Article>> _recommendationNewsFuture;

  @override
  void initState() {
    super.initState();
    _breakingNewsFuture = NewsService().getTopHeadlines();
    _recommendationNewsFuture = NewsService().getAllNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        automaticallyImplyLeading: false, // Hide back button
        leading: Container(
          margin: EdgeInsets.only(left: 16.w),
          decoration: const BoxDecoration(
            color: Color(0xFFF5F5F5),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () {
              // Open drawer or settings
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),
        ),
        actions: [
          Container(
            margin: EdgeInsets.only(right: 16.w),
            decoration: const BoxDecoration(
              color: Color(0xFFF5F5F5),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.search, color: Colors.black),
              onPressed: () {},
            ),
          ),
          Container(
            margin: EdgeInsets.only(right: 16.w),
            decoration: const BoxDecoration(
              color: Color(0xFFF5F5F5),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.notifications_none, color: Colors.black),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20.h),
              // Breaking News Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Breaking News",
                    style: GoogleFonts.poppins(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    "View All",
                    style: GoogleFonts.poppins(
                      fontSize: 12.sp,
                      color: AppColors.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              // Breaking News Carousel
              SizedBox(
                height: 250.h, // Adjusted height for better visibility
                child: FutureBuilder<List<Article>>(
                  future: _breakingNewsFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                      );
                    } else if (snapshot.hasError) {
                      return Center(
                        child: Text("Error loading news: ${snapshot.error}"),
                      );
                    } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return const Center(
                        child: Text("No breaking news available"),
                      );
                    }

                    final articles = snapshot.data!;
                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: articles.length,
                      itemBuilder: (context, index) {
                        return BreakingNewsCard(
                          // Mapping Article to Map for widget compatibility
                          news: {
                            "title": articles[index].title,
                            "author":
                                articles[index].author ??
                                articles[index].source ??
                                "Unknown",
                            "time": articles[index].publishedAt ?? "",
                            "imageUrl":
                                articles[index].urlToImage ??
                                "https://via.placeholder.com/300",
                            "content": articles[index].content ?? "",
                            "url": articles[index].url,
                            "category": "Top Headlines",
                          },
                        );
                      },
                    );
                  },
                ),
              ),
              SizedBox(height: 24.h),
              // Recommendation Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Recommendation",
                    style: GoogleFonts.poppins(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    "View All",
                    style: GoogleFonts.poppins(
                      fontSize: 12.sp,
                      color: AppColors.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              // Recommendation List
              FutureBuilder<List<Article>>(
                future: _recommendationNewsFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    );
                  } else if (snapshot.hasError) {
                    return Center(child: Text("Error loading news"));
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(
                      child: Text("No recommendations available"),
                    );
                  }

                  final articles = snapshot.data!;
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: articles.length > 10
                        ? 10
                        : articles.length, // Limit to 10
                    itemBuilder: (context, index) {
                      return RecommendationCard(
                        news: {
                          "title": articles[index].title,
                          "author":
                              articles[index].author ??
                              articles[index].source ??
                              "Unknown",
                          "time": articles[index].publishedAt ?? "",
                          "imageUrl":
                              articles[index].urlToImage ??
                              "https://via.placeholder.com/150",
                          "content": articles[index].content ?? "",
                          "url": articles[index].url,
                          "category": "General",
                        },
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
