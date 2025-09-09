import 'package:flutter/material.dart';
import 'package:shopify_clone/src/theme/app_color.dart';
import 'package:shopify_clone/src/theme/app_text.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.card,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8, right: 8),
            child: Icon(Icons.settings, color: AppColors.textPrimary),
          ),
          Text(
            "Settings",
            style: AppTextStyles.subtitle(size: 18, weight: FontWeight.bold),
          ),
          Spacer(),
          IconButton(
            style: ButtonStyle(

            ),
            onPressed: () {},
            icon: Icon(Icons.close, color: AppColors.textPrimary),
          ),
          
        ],
      ),
    );
  }
}
