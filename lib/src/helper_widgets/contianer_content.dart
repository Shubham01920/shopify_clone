import 'package:flutter/material.dart';
import 'package:shopify_clone/src/theme/app_color.dart';
import 'package:shopify_clone/src/theme/app_text.dart';

class ContainerContent extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color? color;
  final VoidCallback onTap;

  const ContainerContent({
    super.key,
    required this.icon,
    required this.text,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    // Split text into title and subtitle
    final textParts = text.split('\n');
    final title = textParts.first;
    final subtitle = textParts.length > 1 ? textParts[1] : '';

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 8.0),
        child: Row(
          children: [
            // Leading icon
            Icon(
              icon,
              color: AppColors.textSecondary,
              size: 24,
            ),
            const SizedBox(width: 16),
            
            // Text content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.body(
                      color: AppColors.textPrimary,
                      weight: FontWeight.w600,
                    ),
                  ),
                  if (subtitle.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: AppTextStyles.body(
                        color: AppColors.textSecondary,
                        size: 14,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            
            // Trailing chevron
            Icon(
              Icons.chevron_right,
              color: AppColors.textSecondary,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}