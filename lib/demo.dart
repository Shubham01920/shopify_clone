import 'package:flutter/material.dart';
import 'package:shopify_clone/src/helper_widgets/container_content.dart';
import 'package:shopify_clone/src/helper_widgets/custom_appbar.dart';
import 'package:shopify_clone/src/theme/app_color.dart';
import 'package:shopify_clone/src/theme/app_text.dart';

class DemoPage extends StatelessWidget {
  const DemoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Top navigation bar
      drawer: const Drawer(),
      appBar: const CustomAppBar(),
      backgroundColor: AppColors.background,

      // Main content area
      body: Container(
        // Add some space from top
        margin: const EdgeInsets.only(top: 16),

        // Add shadow effect around the container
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

        // Main content with rounded corners
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16.0),
          child: Column(
            children: [
              // Header Section (Settings title and close button)
              Container(
                width: double.infinity,
                color: AppColors.inputFill,
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    // Title Bar with settings icon and close button
                    Row(
                      children: [
                        Icon(
                          Icons.settings_outlined,
                          color: AppColors.textPrimary,
                        ),
                        const SizedBox(width: 12),
                        Text("Settings", style: AppTextStyles.heading()),
                        const Spacer(), // Push close button to right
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
                            Navigator.pop(
                              context,
                            ); // Go back to previous screen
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
                    // Notifications subtitle
                    Row(
                      children: [
                        Icon(Icons.notifications_none_outlined),
                        const SizedBox(width: 8),
                        Text(
                          "Notifications",
                          style: AppTextStyles.heading(size: 21),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Sender Email Section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(color: AppColors.card),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Section title
                    Text("Sender email", style: AppTextStyles.subtitle()),
                    const SizedBox(height: 4),
                    // Description text
                    Text(
                      "The email your store uses to send emails to your customers",
                      style: AppTextStyles.subtitle(),
                    ),
                    const SizedBox(height: 12),
                    // Email input field
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.inputFill,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              "shubhammaurya2442@gmail.com",
                              style: AppTextStyles.body(),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.orange.shade100,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              "Unverified",
                              style: AppTextStyles.subtitle(
                                color: Colors.orange.shade700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Verification text
                    Text(
                      "Confirm you have access to this email.",
                      style: AppTextStyles.subtitle(),
                    ),
                    const SizedBox(height: 4),
                    // Resend verification link
                    GestureDetector(
                      onTap: () {
                        // Handle resend verification
                        print("Resend verification tapped");
                      },
                      child: Text(
                        "Resend verification",
                        style: AppTextStyles.subtitle(color: Colors.blue),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Notification Options Section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.card,
                ),
                child: Column(
                  children: [
                    // Customer notifications
                    ContainerContent(
                      icon: Icons.person_outline,
                      text: "Customer notifications\nNotify customers about order and account events",
                      onTap: () {
                        print("Customer notifications tapped");
                      },
                    ),
                    const SizedBox(height: 12),
                    
                    // Staff notifications
                    ContainerContent(
                      icon: Icons.group_outlined,
                      text: "Staff notifications\nNotify staff members about new order events",
                      onTap: () {
                        print("Staff notifications tapped");
                      },
                    ),
                    const SizedBox(height: 12),
                    
                    // Fulfillment request notification
                    ContainerContent(
                      icon: Icons.local_shipping_outlined,
                      text: "Fulfillment request notification\nNotify your fulfillment service provider when you mark an order as fulfilled",
                      onTap: () {
                        print("Fulfillment request notification tapped");
                      },
                    ),
                    const SizedBox(height: 12),
                    
                    // Webhooks
                    ContainerContent(
                      icon: Icons.code_outlined,
                      text: "Webhooks\nSend XML or JSON notifications about store events to a URL",
                      onTap: () {
                        print("Webhooks tapped");
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}