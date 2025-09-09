import 'package:flutter/material.dart';
import 'package:shopify_clone/src/helper_widgets/custom_button.dart';
import 'package:shopify_clone/src/theme/app_color.dart';
import 'package:shopify_clone/src/theme/app_text.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.appBar, // Bar color
      elevation: 0, // No shadow
      
      title: TextField(
        style: AppTextStyles.body(color: AppColors.textOnDark), // Input text style
        decoration: InputDecoration(
          filled: true, // Fill color
          fillColor: AppColors.background, // Background
          prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary), // Icon
          prefixIconConstraints: const BoxConstraints(minWidth: 40), // Icon spacing
          hintText: "Search", // Placeholder
          hintStyle: AppTextStyles.subtitle(size: 16, color: AppColors.textSecondary), // Hint style
          contentPadding: const EdgeInsets.symmetric(vertical: 0), // Inner padding
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15), // Corners
            borderSide: const BorderSide(color: Colors.transparent), // Default border
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15), // Corners
            borderSide: BorderSide(color: AppColors.accentGreen, width: 2.0), // Active border
          ),
        ),
      ),
      
      actions: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.notifications_none, color: AppColors.textOnDark), // Bell icon
        ),
        const SizedBox(width: 4), // Spacer
        
        Padding(
          padding: const EdgeInsets.only(right: 12.0, bottom: 4.0), // Padding
          child: CustomButton(),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}