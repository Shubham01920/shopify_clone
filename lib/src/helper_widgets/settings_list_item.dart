import 'package:flutter/material.dart';
import 'package:shopify_clone/src/theme/app_color.dart';
import 'package:shopify_clone/src/theme/app_text.dart';

class SettingsListItem extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color? color;
  final VoidCallback onTap;
  const SettingsListItem({
    super.key,
    required this.icon,
    required this.text,
    required this.onTap,  
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon , color: AppColors.textSecondary,),
      title: Text(text , style: AppTextStyles.body(),),
      trailing: Icon(Icons.chevron_right, color: AppColors.textSecondary),
      onTap: onTap,
    );
  }
}
