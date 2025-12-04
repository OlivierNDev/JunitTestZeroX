import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';
import '../../core/widgets/custom_button.dart';
import '../../core/widgets/custom_text_field.dart';
import '../../providers/cart_provider.dart';
import '../../providers/order_provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/user_model.dart';
import 'order_success_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  int _currentStep = 0;
  String _selectedPaymentMethod = 'cod';
  
  // Address form controllers
  final _fullNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _postalCodeController = TextEditingController();
  final _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _prefillUserData();
  }

  void _prefillUserData() {
    final user = context.read<AuthProvider>().user;
    if (user != null) {
      _fullNameController.text = user.name;
      if (user.phone != null) {
        _phoneController.text = user.phone!;
      }
      // Prefill from saved address if available
      if (user.addresses != null && user.addresses!.isNotEmpty) {
        final defaultAddress = user.addresses!.firstWhere(
          (a) => a.isDefault,
          orElse: () => user.addresses!.first,
        );
        _addressController.text = defaultAddress.addressLine1;
        _cityController.text = defaultAddress.city;
        _stateController.text = defaultAddress.state;
        _postalCodeController.text = defaultAddress.postalCode;
      }
    }
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _postalCodeController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Checkout'),
        backgroundColor: AppColors.background,
      ),
      body: Consumer<CartProvider>(
        builder: (context, cart, _) {
          return Column(
            children: [
              // Stepper indicator
              _buildStepIndicator(),
              
              // Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: _currentStep == 0
                      ? _buildAddressStep()
                      : _currentStep == 1
                          ? _buildPaymentStep()
                          : _buildReviewStep(cart),
                ),
              ),
              
              // Bottom bar
              _buildBottomBar(cart),
            ],
          );
        },
      ),
    );
  }

  Widget _buildStepIndicator() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        children: [
          _buildStepDot(0, 'Address'),
          Expanded(child: _buildStepLine(0)),
          _buildStepDot(1, 'Payment'),
          Expanded(child: _buildStepLine(1)),
          _buildStepDot(2, 'Review'),
        ],
      ),
    );
  }

  Widget _buildStepDot(int step, String label) {
    final isActive = _currentStep >= step;
    final isCurrent = _currentStep == step;
    
    return Column(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive ? AppColors.primary : AppColors.border,
            border: isCurrent
                ? Border.all(color: AppColors.primary, width: 3)
                : null,
          ),
          child: Center(
            child: isActive && !isCurrent
                ? const Icon(Iconsax.tick_circle5, color: AppColors.white, size: 18)
                : Text(
                    '${step + 1}',
                    style: AppTypography.labelMedium.copyWith(
                      color: isActive ? AppColors.white : AppColors.textTertiary,
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppTypography.labelSmall.copyWith(
            color: isActive ? AppColors.primary : AppColors.textTertiary,
          ),
        ),
      ],
    );
  }

  Widget _buildStepLine(int beforeStep) {
    final isActive = _currentStep > beforeStep;
    return Container(
      height: 2,
      margin: const EdgeInsets.only(bottom: 20),
      color: isActive ? AppColors.primary : AppColors.border,
    );
  }

  Widget _buildAddressStep() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Shipping Address', style: AppTypography.headlineSmall)
              .animate()
              .fadeIn(duration: 300.ms),
          const SizedBox(height: 24),
          
          CustomTextField(
            label: 'Full Name',
            hint: 'Enter your full name',
            controller: _fullNameController,
            prefixIcon: Iconsax.user,
            validator: (v) => v?.isEmpty == true ? 'Required' : null,
          ),
          const SizedBox(height: 16),
          
          CustomTextField(
            label: 'Phone Number',
            hint: 'Enter your phone number',
            controller: _phoneController,
            prefixIcon: Iconsax.call,
            keyboardType: TextInputType.phone,
            validator: (v) => v?.isEmpty == true ? 'Required' : null,
          ),
          const SizedBox(height: 16),
          
          CustomTextField(
            label: 'Address',
            hint: 'Street address',
            controller: _addressController,
            prefixIcon: Iconsax.location,
            maxLines: 2,
            validator: (v) => v?.isEmpty == true ? 'Required' : null,
          ),
          const SizedBox(height: 16),
          
          Row(
            children: [
              Expanded(
                child: CustomTextField(
                  label: 'City',
                  hint: 'City',
                  controller: _cityController,
                  validator: (v) => v?.isEmpty == true ? 'Required' : null,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: CustomTextField(
                  label: 'State',
                  hint: 'State',
                  controller: _stateController,
                  validator: (v) => v?.isEmpty == true ? 'Required' : null,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          CustomTextField(
            label: 'Postal Code',
            hint: 'ZIP / Postal Code',
            controller: _postalCodeController,
            keyboardType: TextInputType.number,
            validator: (v) => v?.isEmpty == true ? 'Required' : null,
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Payment Method', style: AppTypography.headlineSmall)
            .animate()
            .fadeIn(duration: 300.ms),
        const SizedBox(height: 24),
        
        _buildPaymentOption(
          'cod',
          'Cash on Delivery',
          'Pay when you receive your order',
          Iconsax.money,
        ),
        const SizedBox(height: 12),
        
        _buildPaymentOption(
          'card',
          'Credit/Debit Card',
          'Pay securely with your card',
          Iconsax.card,
        ),
        const SizedBox(height: 12),
        
        _buildPaymentOption(
          'paypal',
          'PayPal',
          'Pay with your PayPal account',
          Iconsax.wallet,
        ),
        
        const SizedBox(height: 24),
        
        // Order notes
        CustomTextField(
          label: 'Order Notes (Optional)',
          hint: 'Any special instructions for delivery',
          controller: _notesController,
          maxLines: 3,
        ),
      ],
    );
  }

  Widget _buildPaymentOption(
    String value,
    String title,
    String subtitle,
    IconData icon,
  ) {
    final isSelected = _selectedPaymentMethod == value;
    
    return GestureDetector(
      onTap: () => setState(() => _selectedPaymentMethod = value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary.withOpacity(0.1)
                    : AppColors.background,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: isSelected ? AppColors.primary : AppColors.textSecondary,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTypography.titleSmall),
                  Text(subtitle, style: AppTypography.bodySmall),
                ],
              ),
            ),
            Radio<String>(
              value: value,
              groupValue: _selectedPaymentMethod,
              onChanged: (v) => setState(() => _selectedPaymentMethod = v!),
              activeColor: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewStep(CartProvider cart) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Order Review', style: AppTypography.headlineSmall)
            .animate()
            .fadeIn(duration: 300.ms),
        const SizedBox(height: 24),
        
        // Shipping Address
        _buildReviewSection(
          'Shipping Address',
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(_fullNameController.text, style: AppTypography.titleSmall),
              Text(_phoneController.text, style: AppTypography.bodyMedium),
              Text(_addressController.text, style: AppTypography.bodyMedium),
              Text(
                '${_cityController.text}, ${_stateController.text} ${_postalCodeController.text}',
                style: AppTypography.bodyMedium,
              ),
            ],
          ),
          onEdit: () => setState(() => _currentStep = 0),
        ),
        const SizedBox(height: 16),
        
        // Payment Method
        _buildReviewSection(
          'Payment Method',
          Text(
            _selectedPaymentMethod == 'cod'
                ? 'Cash on Delivery'
                : _selectedPaymentMethod == 'card'
                    ? 'Credit/Debit Card'
                    : 'PayPal',
            style: AppTypography.titleSmall,
          ),
          onEdit: () => setState(() => _currentStep = 1),
        ),
        const SizedBox(height: 16),
        
        // Order Items
        _buildReviewSection(
          'Order Items (${cart.itemCount})',
          Column(
            children: cart.items.map((item) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${item.productName} x${item.quantity}',
                        style: AppTypography.bodyMedium,
                      ),
                    ),
                    Text(
                      '\$${item.subtotal.toStringAsFixed(2)}',
                      style: AppTypography.titleSmall,
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 16),
        
        // Order Summary
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              _buildSummaryRow('Subtotal', '\$${cart.subtotal.toStringAsFixed(2)}'),
              _buildSummaryRow('Shipping', 'Free'),
              const Divider(height: 24),
              _buildSummaryRow(
                'Total',
                '\$${cart.subtotal.toStringAsFixed(2)}',
                isTotal: true,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildReviewSection(String title, Widget content, {VoidCallback? onEdit}) {
    return Container(
      padding: const EdgeInsets.all(16),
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
              Text(title, style: AppTypography.labelLarge),
              if (onEdit != null)
                TextButton(
                  onPressed: onEdit,
                  child: Text(
                    'Edit',
                    style: AppTypography.labelMedium.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          content,
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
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
                : AppTypography.titleSmall,
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar(CartProvider cart) {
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
          if (_currentStep > 0)
            Expanded(
              child: CustomButton(
                text: 'Back',
                variant: ButtonVariant.outline,
                onPressed: () => setState(() => _currentStep--),
              ),
            ),
          if (_currentStep > 0) const SizedBox(width: 16),
          Expanded(
            flex: 2,
            child: Consumer<OrderProvider>(
              builder: (context, orderProvider, _) {
                return CustomButton(
                  text: _currentStep == 2 ? 'Place Order' : 'Continue',
                  icon: _currentStep == 2 ? Iconsax.tick_circle : Iconsax.arrow_right_1,
                  iconRight: true,
                  isLoading: orderProvider.isLoading,
                  onPressed: () => _handleContinue(cart, orderProvider),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _handleContinue(CartProvider cart, OrderProvider orderProvider) async {
    if (_currentStep == 0) {
      if (_formKey.currentState?.validate() == true) {
        setState(() => _currentStep++);
      }
    } else if (_currentStep == 1) {
      setState(() => _currentStep++);
    } else {
      // Place order
      final shippingAddress = AddressModel(
        fullName: _fullNameController.text,
        phone: _phoneController.text,
        addressLine1: _addressController.text,
        city: _cityController.text,
        state: _stateController.text,
        postalCode: _postalCodeController.text,
      );

      final products = cart.items.map((item) => {
        'productId': item.productId,
        'productTitle': item.productName,
        'image': item.productImage,
        'price': item.price,
        'quantity': item.quantity,
      }).toList();

      final result = await orderProvider.createOrder(
        products: products,
        shippingAddress: shippingAddress,
        paymentMethod: _selectedPaymentMethod,
        notes: _notesController.text.isNotEmpty ? _notesController.text : null,
      );

      if (result['success'] == true && mounted) {
        // Clear cart
        await cart.clearCart();
        
        // Navigate to success
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => OrderSuccessScreen(
              orderNumber: result['order']?['orderNumber'] ?? '#${result['order']?['_id']?.substring(0, 8)}',
            ),
          ),
        );
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result['message'] ?? 'Failed to place order'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }
}

