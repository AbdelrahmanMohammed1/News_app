import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:news/core/colors.dart';
import 'package:news/providers/theme_provider.dart';
import 'package:news/screens/signUp.dart';
import 'package:news/screens/logIn.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDarkMode = themeProvider.isDarkMode;
    final textColor = isDarkMode ? Colors.white : AppColors.textPrimary;

    return Scaffold(
      backgroundColor: isDarkMode
          ? AppColors.backgroundDark
          : AppColors.background,
      appBar: AppBar(
        backgroundColor: isDarkMode
            ? AppColors.backgroundDark
            : AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: textColor),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Settings",
          style: GoogleFonts.poppins(
            fontSize: 24.sp,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30.h),
              _buildSettingItem(
                Icons.person_add,
                "Create Account",
                textColor: textColor,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SignUp()),
                  );
                },
              ),
              _buildSettingItem(
                Icons.login,
                "Login",
                textColor: textColor,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                  );
                },
              ),
              SizedBox(height: 30.h),
              Divider(color: Colors.grey[400]),
              SizedBox(height: 20.h),
              Text(
                "General Settings",
                style: GoogleFonts.poppins(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              SizedBox(height: 20.h),
              _buildSettingItem(
                Icons.bookmark,
                "Bookmarks",
                textColor: textColor,
                onTap: () {},
              ),
              _buildSwitchItem(Icons.dark_mode, "Dark Mode", isDarkMode, (
                value,
              ) {
                themeProvider.toggleTheme(value);
              }, textColor: textColor),
              _buildSettingItem(
                Icons.email,
                "Contact Us",
                textColor: textColor,
                onTap: () {},
              ),
              _buildSettingItem(
                Icons.language,
                "Language",
                textColor: textColor,
                onTap: () {},
              ),
              _buildSettingItem(
                Icons.rate_review,
                "Rate this app",
                textColor: textColor,
                onTap: () {},
              ),
              _buildSettingItem(
                Icons.verified_user,
                "License",
                textColor: textColor,
                onTap: () {},
              ),
              _buildSettingItem(
                Icons.privacy_tip,
                "Privacy Policy",
                textColor: textColor,
                onTap: () {},
              ),
              _buildSettingItem(
                Icons.info,
                "About Us",
                textColor: textColor,
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingItem(
    IconData icon,
    String title, {
    Color? textColor,
    VoidCallback? onTap,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: EdgeInsets.all(8.w),
        child: Icon(icon, color: AppColors.primary, size: 24.sp),
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 16.sp,
          color: textColor,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        size: 16,
        color: Colors.grey,
      ),
      onTap: onTap,
    );
  }

  Widget _buildSwitchItem(
    IconData icon,
    String title,
    bool value,
    Function(bool) onChanged, {
    Color? textColor,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: EdgeInsets.all(8.w),
        child: Icon(icon, color: AppColors.primary, size: 24.sp),
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 16.sp,
          color: textColor,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: AppColors.primary,
      ),
    );
  }
}
