import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:iconsax/iconsax.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import '../../models/category_model.dart';

class CategoryCard extends StatelessWidget {
  final CategoryModel category;
  final VoidCallback? onTap;
  final bool isSelected;

  const CategoryCard({
    super.key,
    required this.category,
    this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 80,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon/Image Container
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected
                    ? AppColors.primary
                    : AppColors.primary.withOpacity(0.1),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : null,
              ),
              child: ClipOval(
                child: category.image != null && category.image!.isNotEmpty
                    ? CachedNetworkImage(
                        imageUrl: category.image!,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => const Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.primary,
                          ),
                        ),
                        errorWidget: (context, url, error) => Icon(
                          Iconsax.category,
                          size: 28,
                          color: isSelected
                              ? AppColors.white
                              : AppColors.primary,
                        ),
                      )
                    : Icon(
                        _getCategoryIcon(category.name),
                        size: 28,
                        color: isSelected ? AppColors.white : AppColors.primary,
                      ),
              ),
            ),

            const SizedBox(height: 8),

            // Category Name
            Text(
              category.name,
              style: AppTypography.labelMedium.copyWith(
                color: isSelected ? AppColors.primary : AppColors.textSecondary,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  IconData _getCategoryIcon(String name) {
    final lowerName = name.toLowerCase();
    
    if (lowerName.contains('electronic') || lowerName.contains('tech')) {
      return Iconsax.cpu;
    } else if (lowerName.contains('fashion') || lowerName.contains('cloth')) {
      return Iconsax.shopping_bag;
    } else if (lowerName.contains('home') || lowerName.contains('furniture')) {
      return Iconsax.home;
    } else if (lowerName.contains('beauty') || lowerName.contains('health')) {
      return Iconsax.heart;
    } else if (lowerName.contains('sport') || lowerName.contains('fitness')) {
      return Iconsax.activity;
    } else if (lowerName.contains('book') || lowerName.contains('education')) {
      return Iconsax.book_1;
    } else if (lowerName.contains('food') || lowerName.contains('grocery')) {
      return Iconsax.cake;
    } else if (lowerName.contains('toy') || lowerName.contains('kid')) {
      return Iconsax.game;
    } else if (lowerName.contains('pet')) {
      return Iconsax.pet;
    } else if (lowerName.contains('jewelry') || lowerName.contains('accessory')) {
      return Iconsax.diamonds;
    } else {
      return Iconsax.category;
    }
  }
}

/// Grid-style category card for category screens
class CategoryGridCard extends StatelessWidget {
  final CategoryModel category;
  final VoidCallback? onTap;
  final int productCount;

  const CategoryGridCard({
    super.key,
    required this.category,
    this.onTap,
    this.productCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Category Image/Icon
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withOpacity(0.1),
              ),
              child: category.image != null && category.image!.isNotEmpty
                  ? ClipOval(
                      child: CachedNetworkImage(
                        imageUrl: category.image!,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => const Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        errorWidget: (context, url, error) => const Icon(
                          Iconsax.category,
                          size: 36,
                          color: AppColors.primary,
                        ),
                      ),
                    )
                  : const Icon(
                      Iconsax.category,
                      size: 36,
                      color: AppColors.primary,
                    ),
            ),

            const SizedBox(height: 12),

            // Category Name
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                category.name,
                style: AppTypography.titleSmall,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            if (productCount > 0) ...[
              const SizedBox(height: 4),
              Text(
                '$productCount products',
                style: AppTypography.bodySmall,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Chip-style category for filters
class CategoryChip extends StatelessWidget {
  final CategoryModel category;
  final bool isSelected;
  final VoidCallback? onTap;

  const CategoryChip({
    super.key,
    required this.category,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.background,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
          ),
        ),
        child: Text(
          category.name,
          style: AppTypography.labelMedium.copyWith(
            color: isSelected ? AppColors.white : AppColors.textSecondary,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

