import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';
import 'package:intl/intl.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/custom_button.dart';
import '../../providers/order_provider.dart';
import '../../models/order_model.dart';

class OrderDetailScreen extends StatefulWidget {
  final String orderId;

  const OrderDetailScreen({
    super.key,
    required this.orderId,
  });

  @override
  State<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends State<OrderDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<OrderProvider>().loadOrderDetails(widget.orderId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Order Details'),
        backgroundColor: AppColors.background,
      ),
      body: Consumer<OrderProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading || provider.selectedOrder == null) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          final order = provider.selectedOrder!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Order Header
                _buildOrderHeader(order),
                const SizedBox(height: 24),

                // Status Timeline
                _buildStatusTimeline(order),
                const SizedBox(height: 24),

                // Order Items
                _buildOrderItems(order),
                const SizedBox(height: 24),

                // Shipping Address
                if (order.shippingAddress != null)
                  _buildShippingAddress(order),
                const SizedBox(height: 24),

                // Order Summary
                _buildOrderSummary(order),
                const SizedBox(height: 24),

                // Cancel Button (if applicable)
                if (order.canCancel)
                  CustomButton(
                    text: 'Cancel Order',
                    variant: ButtonVariant.danger,
                    icon: Iconsax.close_circle,
                    onPressed: () => _showCancelDialog(context, provider),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildOrderHeader(OrderModel order) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Order Number', style: AppTypography.bodySmall),
                  Text(order.orderNumber, style: AppTypography.headlineSmall),
                ],
              ),
              _buildStatusBadge(order.status),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Iconsax.calendar, size: 18, color: AppColors.textSecondary),
              const SizedBox(width: 8),
              Text(
                DateFormat('MMMM dd, yyyy • hh:mm a').format(order.createdAt),
                style: AppTypography.bodyMedium,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(OrderStatus status) {
    Color color;
    Color bgColor;
    
    switch (status) {
      case OrderStatus.pending:
        color = AppColors.warning;
        bgColor = AppColors.warningLight;
        break;
      case OrderStatus.confirmed:
      case OrderStatus.processing:
        color = AppColors.info;
        bgColor = AppColors.infoLight;
        break;
      case OrderStatus.shipped:
        color = AppColors.accent;
        bgColor = AppColors.accentLight;
        break;
      case OrderStatus.delivered:
        color = AppColors.success;
        bgColor = AppColors.successLight;
        break;
      case OrderStatus.cancelled:
      case OrderStatus.refunded:
        color = AppColors.error;
        bgColor = AppColors.errorLight;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.displayName,
        style: AppTypography.labelMedium.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildStatusTimeline(OrderModel order) {
    final steps = [
      OrderStatus.pending,
      OrderStatus.confirmed,
      OrderStatus.processing,
      OrderStatus.shipped,
      OrderStatus.delivered,
    ];

    final currentIndex = steps.indexOf(order.status);
    final isCancelled = order.isCancelled;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Order Status', style: AppTypography.titleMedium),
          const SizedBox(height: 16),
          ...steps.asMap().entries.map((entry) {
            final index = entry.key;
            final step = entry.value;
            final isActive = !isCancelled && index <= currentIndex;
            final isLast = index == steps.length - 1;

            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isActive ? AppColors.success : AppColors.border,
                      ),
                      child: isActive
                          ? const Icon(Icons.check, size: 16, color: AppColors.white)
                          : null,
                    ),
                    if (!isLast)
                      Container(
                        width: 2,
                        height: 32,
                        color: isActive ? AppColors.success : AppColors.border,
                      ),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: isLast ? 0 : 24),
                    child: Text(
                      step.displayName,
                      style: AppTypography.bodyMedium.copyWith(
                        color: isActive ? AppColors.textPrimary : AppColors.textTertiary,
                        fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _buildOrderItems(OrderModel order) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Items (${order.itemCount})', style: AppTypography.titleMedium),
          const SizedBox(height: 16),
          ...order.items.map((item) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: item.productImage != null
                        ? CachedNetworkImage(
                            imageUrl: item.productImage!,
                            width: 60,
                            height: 60,
                            fit: BoxFit.cover,
                          )
                        : Container(
                            width: 60,
                            height: 60,
                            color: AppColors.background,
                            child: const Icon(Iconsax.image),
                          ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.productName,
                          style: AppTypography.titleSmall,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Qty: ${item.quantity} × \$${item.price.toStringAsFixed(2)}',
                          style: AppTypography.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '\$${item.subtotal.toStringAsFixed(2)}',
                    style: AppTypography.titleSmall,
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildShippingAddress(OrderModel order) {
    final address = order.shippingAddress!;
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Iconsax.location, size: 20, color: AppColors.primary),
              const SizedBox(width: 8),
              Text('Shipping Address', style: AppTypography.titleMedium),
            ],
          ),
          const SizedBox(height: 16),
          Text(address.fullName, style: AppTypography.titleSmall),
          const SizedBox(height: 4),
          Text(address.phone, style: AppTypography.bodyMedium),
          const SizedBox(height: 4),
          Text(address.formattedAddress, style: AppTypography.bodyMedium),
        ],
      ),
    );
  }

  Widget _buildOrderSummary(OrderModel order) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Order Summary', style: AppTypography.titleMedium),
          const SizedBox(height: 16),
          _buildSummaryRow('Subtotal', '\$${order.subtotal.toStringAsFixed(2)}'),
          _buildSummaryRow('Shipping', order.shipping > 0 ? '\$${order.shipping.toStringAsFixed(2)}' : 'Free'),
          if (order.discount != null && order.discount! > 0)
            _buildSummaryRow('Discount', '-\$${order.discount!.toStringAsFixed(2)}', isDiscount: true),
          if (order.tax > 0)
            _buildSummaryRow('Tax', '\$${order.tax.toStringAsFixed(2)}'),
          const Divider(height: 24),
          _buildSummaryRow('Total', '\$${order.total.toStringAsFixed(2)}', isTotal: true),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false, bool isDiscount = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isTotal ? AppTypography.titleMedium : AppTypography.bodyMedium,
          ),
          Text(
            value,
            style: isTotal
                ? AppTypography.headlineSmall.copyWith(color: AppColors.primary)
                : isDiscount
                    ? AppTypography.titleSmall.copyWith(color: AppColors.success)
                    : AppTypography.titleSmall,
          ),
        ],
      ),
    );
  }

  void _showCancelDialog(BuildContext context, OrderProvider provider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel Order'),
        content: const Text('Are you sure you want to cancel this order? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('No, Keep Order'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              final success = await provider.cancelOrder(widget.orderId);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(success ? 'Order cancelled' : 'Failed to cancel order'),
                    backgroundColor: success ? AppColors.success : AppColors.error,
                  ),
                );
              }
            },
            child: Text(
              'Yes, Cancel',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}

