import 'package:flutter/material.dart';
import 'package:shopify_clone/src/helper_widgets/custom_appbar.dart';
import 'package:shopify_clone/src/helper_widgets/custom_button.dart';
import 'package:shopify_clone/src/helper_widgets/custom_menu_list.dart';
import 'package:shopify_clone/src/theme/app_color.dart';
import 'package:shopify_clone/src/theme/app_text.dart';

class MyStore extends StatelessWidget {
  const MyStore({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Navigation
      drawer: const Drawer(),
      appBar: const CustomAppBar(),
      backgroundColor: AppColors.background,

      // Main Container
      body: Container(
        // Spacing
        margin: const EdgeInsets.only(top: 16),

        // Shadow
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.0),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 6,
              offset: const Offset(0, -3),
            ),
          ],
        ),

        // Content
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16.0),
          child: Column(
            children: [
              // Header Section
              Container(
                width: double.infinity,
                color: AppColors.inputFill,
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    // Title Bar
                    Row(
                      children: [
                        Icon(
                          Icons.settings_outlined,
                          color: AppColors.textPrimary,
                        ),
                        const SizedBox(width: 12),
                        Text("Settings", style: AppTextStyles.heading()),
                        const Spacer(),
                        // Close Button
                        IconButton(
                          style: IconButton.styleFrom(
                            backgroundColor: AppColors.card,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            padding: const EdgeInsets.all(6),
                          ),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(
                            Icons.close,
                            color: AppColors.textPrimary,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 21),

                    // Store Info
                    Row(
                      children: [
                        // Avatar
                        CustomButton(),
                        const SizedBox(width: 12),
                        // Store Details
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "My Store",
                              style: AppTextStyles.body(
                                weight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              "2uxwvg-z1.myshopify.com",
                              style: AppTextStyles.subtitle(),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Content Section
              Expanded(
                child: Container(
                  width: double.infinity,
                  color: AppColors.card,
                  child: Column(
                    children: [
                      // Search Bar
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.inputFill,
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.search,
                                color: AppColors.textSecondary,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              Text("Search", style: AppTextStyles.subtitle()),
                            ],
                          ),
                        ),
                      ),

                      // Menu List
                      Expanded(child: CustomMenuList()),

                      // User Profile
                      const Divider(thickness: 1, height: 1),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ListTile(
                          leading: const CustomButton(),
                          title: Text(
                            "Shubham Maurya",
                            style: AppTextStyles.body(),
                          ),
                          subtitle: Text(
                            "shubhammaurya2442@gmail.com",
                            style: AppTextStyles.subtitle(),
                          ),
                          onTap: () {},
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
