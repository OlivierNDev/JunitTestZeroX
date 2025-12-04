import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import 'custom_button.dart';

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final String? buttonText;
  final VoidCallback? onButtonPressed;
  final Widget? customIcon;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.buttonText,
    this.onButtonPressed,
    this.customIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon
            customIcon ??
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    icon,
                    size: 56,
                    color: AppColors.primary,
                  ),
                ),

            const SizedBox(height: 24),

            // Title
            Text(
              title,
              style: AppTypography.headlineMedium,
              textAlign: TextAlign.center,
            ),

            if (subtitle != null) ...[
              const SizedBox(height: 8),
              Text(
                subtitle!,
                style: AppTypography.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],

            if (buttonText != null && onButtonPressed != null) ...[
              const SizedBox(height: 24),
              CustomButton(
                text: buttonText!,
                onPressed: onButtonPressed,
                fullWidth: false,
                width: 200,
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// Empty cart state
  factory EmptyState.cart({VoidCallback? onShopNow}) {
    return EmptyState(
      icon: Iconsax.bag,
      title: 'Your cart is empty',
      subtitle: 'Looks like you haven\'t added anything to your cart yet',
      buttonText: 'Start Shopping',
      onButtonPressed: onShopNow,
    );
  }

  /// Empty wishlist state
  factory EmptyState.wishlist({VoidCallback? onExplore}) {
    return EmptyState(
      icon: Iconsax.heart,
      title: 'Your wishlist is empty',
      subtitle: 'Save items you love to your wishlist',
      buttonText: 'Explore Products',
      onButtonPressed: onExplore,
    );
  }

  /// Empty orders state
  factory EmptyState.orders({VoidCallback? onShopNow}) {
    return EmptyState(
      icon: Iconsax.box,
      title: 'No orders yet',
      subtitle: 'When you place orders, they\'ll appear here',
      buttonText: 'Start Shopping',
      onButtonPressed: onShopNow,
    );
  }

  /// No search results state
  factory EmptyState.noResults({String? query, VoidCallback? onClear}) {
    return EmptyState(
      icon: Iconsax.search_normal,
      title: 'No results found',
      subtitle: query != null
          ? 'We couldn\'t find any results for "$query"'
          : 'Try adjusting your search or filters',
      buttonText: 'Clear Search',
      onButtonPressed: onClear,
    );
  }

  /// Network error state
  factory EmptyState.networkError({VoidCallback? onRetry}) {
    return EmptyState(
      icon: Iconsax.wifi_square,
      title: 'No connection',
      subtitle: 'Please check your internet connection and try again',
      buttonText: 'Retry',
      onButtonPressed: onRetry,
    );
  }

  /// Generic error state
  factory EmptyState.error({String? message, VoidCallback? onRetry}) {
    return EmptyState(
      icon: Iconsax.warning_2,
      title: 'Something went wrong',
      subtitle: message ?? 'An unexpected error occurred. Please try again.',
      buttonText: 'Retry',
      onButtonPressed: onRetry,
    );
  }

  /// No notifications state
  factory EmptyState.notifications() {
    return const EmptyState(
      icon: Iconsax.notification,
      title: 'No notifications',
      subtitle: 'You\'re all caught up! Check back later for updates.',
    );
  }

  /// No addresses state
  factory EmptyState.addresses({VoidCallback? onAdd}) {
    return EmptyState(
      icon: Iconsax.location,
      title: 'No addresses saved',
      subtitle: 'Add a delivery address to checkout faster',
      buttonText: 'Add Address',
      onButtonPressed: onAdd,
    );
  }
}

