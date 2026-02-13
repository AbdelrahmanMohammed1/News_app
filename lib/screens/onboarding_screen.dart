import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news/core/colors.dart';
import 'package:news/models/article_model.dart'; // Import Article model
import 'package:news/services/news_service.dart'; // Import NewsService
import 'package:news/screens/main_wrapper.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  List<Article> _articles = [];
  bool _isLoading = true;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _fetchHeadlines();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _fetchHeadlines() async {
    try {
      final articles = await NewsService().getTopHeadlines();
      if (mounted) {
        setState(() {
          _articles = articles.take(5).toList(); // Take top 5 for onboarding
          _isLoading = false;
        });
        _startAutoScroll();
      }
    } catch (e) {
      debugPrint("Error fetching onboarding news: $e");
      if (mounted) {
        setState(() {
          _isLoading = false;
          // Fallback to static data if API fails
        });
      }
    }
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 2), (Timer timer) {
      if (_articles.isEmpty) return;

      if (_currentPage < _articles.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }

      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeIn,
        );
      }
    });
  }

  // Fallback data if API fails or returns empty
  final List<Map<String, String>> _staticData = [
    {
      "title": "Get the latest news",
      "subtitle": "Stay updated with the latest news from around the world.",
      "image": "assets/images/onboarding1.png",
    },
    {
      "title": "Stay informed",
      "subtitle": "Read news from your favorite categories.",
      "image": "assets/images/onboarding2.png",
    },
    {
      "title": "Share with friends",
      "subtitle": "Share interesting news with your friends and family.",
      "image": "assets/images/onboarding3.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Use articles if available, otherwise static data
    final displayCount = _articles.isNotEmpty
        ? _articles.length
        : _staticData.length;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: _isLoading
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              )
            : Column(
                children: [
                  Expanded(
                    flex: 3,
                    child: PageView.builder(
                      controller: _pageController,
                      onPageChanged: (value) {
                        setState(() {
                          _currentPage = value;
                        });
                      },
                      itemCount: displayCount,
                      itemBuilder: (context, index) {
                        String title;
                        String subtitle;
                        Widget imageWidget;

                        if (_articles.isNotEmpty) {
                          final article = _articles[index];
                          title = article.title;
                          subtitle =
                              article.description ??
                              "Read more about this story inside.";

                          if (article.urlToImage != null) {
                            imageWidget = CachedNetworkImage(
                              imageUrl: article.urlToImage!,
                              height: 300.h,
                              width: 300.w,
                              fit: BoxFit.cover,
                              imageBuilder: (context, imageProvider) =>
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20.r),
                                      image: DecorationImage(
                                        image: imageProvider,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                              placeholder: (context, url) => Container(
                                height: 300.h,
                                width: 300.w,
                                decoration: BoxDecoration(
                                  color: Colors.grey[300],
                                  borderRadius: BorderRadius.circular(20.r),
                                ),
                                child: const Center(
                                  child: CircularProgressIndicator(),
                                ),
                              ),
                              errorWidget: (context, url, error) => Container(
                                height: 300.h,
                                width: 300.w,
                                decoration: BoxDecoration(
                                  color: Colors.grey[300],
                                  borderRadius: BorderRadius.circular(20.r),
                                ),
                                child: const Icon(Icons.error),
                              ),
                            );
                          } else {
                            imageWidget = Container(
                              height: 300.h,
                              width: 300.w,
                              decoration: BoxDecoration(
                                color: Colors.grey[300],
                                borderRadius: BorderRadius.circular(20.r),
                              ),
                              child: Icon(
                                Icons.image,
                                size: 100.sp,
                                color: Colors.grey,
                              ),
                            );
                          }
                        } else {
                          title = _staticData[index]["title"]!;
                          subtitle = _staticData[index]["subtitle"]!;
                          imageWidget = Container(
                            height: 300.h,
                            width: 300.w,
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(20.r),
                            ),
                            child: Icon(
                              Icons.image,
                              size: 100.sp,
                              color: Colors.grey,
                            ),
                          );
                        }

                        return Padding(
                          // Add padding for the slide content
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              imageWidget, // Dynamic or Static Image
                              SizedBox(height: 40.h),
                              Text(
                                title,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.poppins(
                                  fontSize:
                                      20.sp, // Slightly smaller for headlines
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 16.h),
                              Text(
                                subtitle,
                                textAlign: TextAlign.center,
                                style: GoogleFonts.poppins(
                                  fontSize: 14.sp,
                                  color: AppColors.textSecondary,
                                ),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            displayCount,
                            (index) => AnimatedContainer(
                              // Animated container for smoother dot transition
                              duration: const Duration(milliseconds: 300),
                              margin: EdgeInsets.only(right: 5.w),
                              height: 8.h,
                              width: _currentPage == index ? 24.w : 8.w,
                              decoration: BoxDecoration(
                                color: _currentPage == index
                                    ? AppColors.primary
                                    : AppColors.placeholder,
                                borderRadius: BorderRadius.circular(4.r),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 40.h),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 24.w),
                          child: ElevatedButton(
                            onPressed: () {
                              _timer
                                  ?.cancel(); // Stop auto-scroll when navigating
                              if (_currentPage == displayCount - 1) {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const MainWrapper(),
                                  ),
                                );
                              } else {
                                _pageController.nextPage(
                                  duration: const Duration(milliseconds: 300),
                                  curve: Curves.easeIn,
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.primary,
                              minimumSize: Size(double.infinity, 56.h),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16.r),
                              ),
                            ),
                            child: Text(
                              _currentPage == displayCount - 1
                                  ? "Get Started"
                                  : "Next",
                              style: GoogleFonts.poppins(
                                fontSize: 16.sp,
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
