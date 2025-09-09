import 'package:flutter/material.dart';
import 'package:shopify_clone/src/helper_widgets/settings_list_item.dart';

class CustomMenuList extends StatelessWidget {
  const CustomMenuList({super.key});

  @override
  Widget build(BuildContext context) {
    // This ListView scrolls naturally inside the Expanded widget.
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      children: [
        SettingsListItem(icon: Icons.store_outlined, text: "General", onTap: () {}),
        SettingsListItem(icon: Icons.receipt_long_outlined, text: "Plan", onTap: () {}),
        SettingsListItem(icon: Icons.payment_outlined, text: "Billing", onTap: () {}),
        SettingsListItem(icon: Icons.group_outlined, text: "Users", onTap: () {}),
        SettingsListItem(icon: Icons.shield_outlined, text: "Roles", onTap: () {}),
        SettingsListItem(icon: Icons.security_outlined, text: "Security", onTap: () {}),
        SettingsListItem(icon: Icons.credit_card_outlined, text: "Payments", onTap: () {}),
        SettingsListItem(icon: Icons.shopping_cart_outlined, text: "Checkout", onTap: () {}),
        SettingsListItem(icon: Icons.account_circle_outlined, text: "Customer accounts", onTap: () {}),
        SettingsListItem(icon: Icons.local_shipping_outlined, text: "Shipping and delivery", onTap: () {}),
        SettingsListItem(icon: Icons.percent_outlined, text: "Taxes and duties", onTap: () {}),
        SettingsListItem(icon: Icons.location_on_outlined, text: "Locations", onTap: () {}),
        SettingsListItem(icon: Icons.apps_outlined, text: "Apps and sales channels", onTap: () {}),
        SettingsListItem(icon: Icons.dns_outlined, text: "Domains", onTap: () {}),
        SettingsListItem(icon: Icons.track_changes_outlined, text: "Customer events", onTap: () {}),
        SettingsListItem(icon: Icons.notifications_outlined, text: "Notifications", onTap: () {}),
        SettingsListItem(icon: Icons.data_object_outlined, text: "Metafields and metaobjects", onTap: () {}),
        SettingsListItem(icon: Icons.translate_outlined, text: "Languages", onTap: () {}),
        SettingsListItem(icon: Icons.privacy_tip_outlined, text: "Customer privacy", onTap: () {}),
        SettingsListItem(icon: Icons.policy_outlined, text: "Policies", onTap: () {}),
      ],
    );
  }
}