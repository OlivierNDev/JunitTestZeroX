import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/custom_button.dart';
import '../../providers/product_provider.dart';
import '../../providers/cart_provider.dart';
import '../../providers/wishlist_provider.dart';
import '../../models/product_model.dart';

class ProductDetailScreen extends StatefulWidget {
  final String productId;

  const ProductDetailScreen({
    super.key,
    required this.productId,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final PageController _imageController = PageController();
  int _selectedQuantity = 1;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductProvider>().loadProductDetails(widget.productId);
    });
  }

  @override
  void dispose() {
    _imageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Consumer<ProductProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading || provider.selectedProduct == null) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          final product = provider.selectedProduct!;

          return CustomScrollView(
            slivers: [
              _buildAppBar(product),
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildImageGallery(product),
                    _buildProductInfo(product),
                    _buildDescription(product),
                    const SizedBox(height: 100), // Space for bottom bar
                  ],
                ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: Consumer<ProductProvider>(
        builder: (context, provider, _) {
          if (provider.selectedProduct == null) {
            return const SizedBox.shrink();
          }
          return _buildBottomBar(provider.selectedProduct!);
        },
      ),
    );
  }

  Widget _buildAppBar(ProductModel product) {
    return SliverAppBar(
      floating: true,
      backgroundColor: AppColors.background,
      leading: IconButton(
        icon: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.surface,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.black.withOpacity(0.1),
                blurRadius: 8,
              ),
            ],
          ),
          child: const Icon(Iconsax.arrow_left, size: 20),
        ),
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        Consumer<WishlistProvider>(
          builder: (context, wishlist, _) {
            final isFavorite = wishlist.isInWishlist(product.id);
            return IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.black.withOpacity(0.1),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Icon(
                  isFavorite ? Iconsax.heart5 : Iconsax.heart,
                  size: 20,
                  color: isFavorite ? AppColors.wishlist : AppColors.textPrimary,
                ),
              ),
              onPressed: () {
                wishlist.toggleWishlist(product);
              },
            );
          },
        ),
        IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.black.withOpacity(0.1),
                  blurRadius: 8,
                ),
              ],
            ),
            child: const Icon(Iconsax.share, size: 20),
          ),
          onPressed: () {
            // TODO: Share product
          },
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildImageGallery(ProductModel product) {
    if (product.images.isEmpty) {
      return Container(
        height: 300,
        color: AppColors.background,
        child: const Center(
          child: Icon(Iconsax.image, size: 64, color: AppColors.textTertiary),
        ),
      );
    }

    return Column(
      children: [
        SizedBox(
          height: 350,
          child: PageView.builder(
            controller: _imageController,
            itemCount: product.images.length,
            itemBuilder: (context, index) {
              return CachedNetworkImage(
                imageUrl: product.images[index],
                fit: BoxFit.contain,
                placeholder: (_, __) => Container(
                  color: AppColors.shimmerBase,
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
                errorWidget: (_, __, ___) => Container(
                  color: AppColors.background,
                  child: const Icon(Iconsax.image, size: 64),
                ),
              );
            },
          ),
        ),
        if (product.images.length > 1)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: SmoothPageIndicator(
              controller: _imageController,
              count: product.images.length,
              effect: ExpandingDotsEffect(
                activeDotColor: AppColors.primary,
                dotColor: AppColors.border,
                dotHeight: 8,
                dotWidth: 8,
                expansionFactor: 3,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildProductInfo(ProductModel product) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category & Rating
          Row(
            children: [
              if (product.categoryName != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    product.categoryName!,
                    style: AppTypography.labelSmall.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              const Spacer(),
              if (product.rating != null)
                Row(
                  children: [
                    const Icon(Iconsax.star5, color: AppColors.rating, size: 18),
                    const SizedBox(width: 4),
                    Text(
                      product.rating!.toStringAsFixed(1),
                      style: AppTypography.labelLarge,
                    ),
                    if (product.reviewCount != null)
                      Text(
                        ' (${product.reviewCount})',
                        style: AppTypography.bodySmall,
                      ),
                  ],
                ),
            ],
          ),

          const SizedBox(height: 16),

          // Product Name
          Text(
            product.name,
            style: AppTypography.headlineMedium,
          ),

          const SizedBox(height: 16),

          // Price
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '\$${product.displayPrice.toStringAsFixed(2)}',
                style: AppTypography.displaySmall.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (product.hasDiscount) ...[
                const SizedBox(width: 12),
                Text(
                  '\$${product.price.toStringAsFixed(2)}',
                  style: AppTypography.titleMedium.copyWith(
                    color: AppColors.textTertiary,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.sale,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '${product.discountPercentage}% OFF',
                    style: AppTypography.labelSmall.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ],
          ),

          const SizedBox(height: 16),

          // Stock Status
          Row(
            children: [
              Icon(
                product.inStock ? Iconsax.tick_circle5 : Iconsax.close_circle5,
                size: 18,
                color: product.inStock ? AppColors.success : AppColors.error,
              ),
              const SizedBox(width: 8),
              Text(
                product.inStock ? 'In Stock' : 'Out of Stock',
                style: AppTypography.labelMedium.copyWith(
                  color: product.inStock ? AppColors.success : AppColors.error,
                ),
              ),
              if (product.inStock && product.stock > 0)
                Text(
                  ' (${product.stock} available)',
                  style: AppTypography.bodySmall,
                ),
            ],
          ),

          const SizedBox(height: 24),

          // Quantity Selector
          Row(
            children: [
              Text('Quantity:', style: AppTypography.titleSmall),
              const Spacer(),
              _buildQuantitySelector(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuantitySelector() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Iconsax.minus, size: 18),
            onPressed: _selectedQuantity > 1
                ? () => setState(() => _selectedQuantity--)
                : null,
          ),
          Container(
            constraints: const BoxConstraints(minWidth: 40),
            alignment: Alignment.center,
            child: Text(
              _selectedQuantity.toString(),
              style: AppTypography.titleMedium,
            ),
          ),
          IconButton(
            icon: const Icon(Iconsax.add, size: 18),
            onPressed: () => setState(() => _selectedQuantity++),
          ),
        ],
      ),
    );
  }

  Widget _buildDescription(ProductModel product) {
    if (product.description == null || product.description!.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Description', style: AppTypography.headlineSmall),
          const SizedBox(height: 12),
          Text(
            product.description!,
            style: AppTypography.bodyLarge.copyWith(
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar(ProductModel product) {
    return Container(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 16,
        bottom: MediaQuery.of(context).padding.bottom + 16,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        children: [
          // Total Price
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Total', style: AppTypography.bodySmall),
                Text(
                  '\$${(product.displayPrice * _selectedQuantity).toStringAsFixed(2)}',
                  style: AppTypography.headlineSmall.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
          
          // Add to Cart Button
          Expanded(
            flex: 2,
            child: Consumer<CartProvider>(
              builder: (context, cart, _) {
                return CustomButton(
                  text: 'Add to Cart',
                  icon: Iconsax.bag_2,
                  isLoading: cart.isLoading,
                  onPressed: product.inStock
                      ? () async {
                          final success = await cart.addToCart(
                            product: product,
                            quantity: _selectedQuantity,
                          );
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  success
                                      ? 'Added to cart'
                                      : 'Failed to add to cart',
                                ),
                              ),
                            );
                          }
                        }
                      : null,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

