import 'package:flutter/material.dart';
import 'package:shopify_clone/src/theme/app_color.dart';
import 'package:shopify_clone/src/theme/app_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32, // Width
      height: 32, // Height
      decoration: BoxDecoration(
        color: AppColors.accentGreen, // Color
        borderRadius: BorderRadius.circular(8), // Corners
      ),
      child: Center(
        child: Text("MS", style: AppTextStyles.textOnDark(size: 12)), // Text
      ),
    );
  }
}
