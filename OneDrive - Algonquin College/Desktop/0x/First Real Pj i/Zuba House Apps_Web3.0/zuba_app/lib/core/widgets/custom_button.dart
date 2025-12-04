import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

enum ButtonVariant { primary, secondary, outline, ghost, danger }
enum ButtonSize { small, medium, large }

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final ButtonVariant variant;
  final ButtonSize size;
  final IconData? icon;
  final bool iconRight;
  final bool isLoading;
  final bool fullWidth;
  final double? width;

  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.variant = ButtonVariant.primary,
    this.size = ButtonSize.medium,
    this.icon,
    this.iconRight = false,
    this.isLoading = false,
    this.fullWidth = true,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: fullWidth ? double.infinity : width,
      height: _getHeight(),
      child: _buildButton(),
    );
  }

  double _getHeight() {
    switch (size) {
      case ButtonSize.small:
        return 40;
      case ButtonSize.medium:
        return 52;
      case ButtonSize.large:
        return 60;
    }
  }

  double _getFontSize() {
    switch (size) {
      case ButtonSize.small:
        return 14;
      case ButtonSize.medium:
        return 16;
      case ButtonSize.large:
        return 18;
    }
  }

  Widget _buildButton() {
    switch (variant) {
      case ButtonVariant.primary:
        return _PrimaryButton(
          text: text,
          onPressed: onPressed,
          icon: icon,
          iconRight: iconRight,
          isLoading: isLoading,
          fontSize: _getFontSize(),
        );
      case ButtonVariant.secondary:
        return _SecondaryButton(
          text: text,
          onPressed: onPressed,
          icon: icon,
          iconRight: iconRight,
          isLoading: isLoading,
          fontSize: _getFontSize(),
        );
      case ButtonVariant.outline:
        return _OutlineButton(
          text: text,
          onPressed: onPressed,
          icon: icon,
          iconRight: iconRight,
          isLoading: isLoading,
          fontSize: _getFontSize(),
        );
      case ButtonVariant.ghost:
        return _GhostButton(
          text: text,
          onPressed: onPressed,
          icon: icon,
          iconRight: iconRight,
          isLoading: isLoading,
          fontSize: _getFontSize(),
        );
      case ButtonVariant.danger:
        return _DangerButton(
          text: text,
          onPressed: onPressed,
          icon: icon,
          iconRight: iconRight,
          isLoading: isLoading,
          fontSize: _getFontSize(),
        );
    }
  }
}

class _PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool iconRight;
  final bool isLoading;
  final double fontSize;

  const _PrimaryButton({
    required this.text,
    this.onPressed,
    this.icon,
    this.iconRight = false,
    this.isLoading = false,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: onPressed != null ? AppColors.warmGradient : null,
        color: onPressed == null ? AppColors.textTertiary : null,
        borderRadius: BorderRadius.circular(16),
        boxShadow: onPressed != null
            ? [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(16),
          child: Center(
            child: isLoading
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      color: AppColors.white,
                      strokeWidth: 2.5,
                    ),
                  )
                : _buildContent(AppColors.white),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(Color color) {
    if (icon == null) {
      return Text(
        text,
        style: AppTypography.button.copyWith(color: color, fontSize: fontSize),
      );
    }

    final iconWidget = Icon(icon, color: color, size: fontSize + 4);
    final textWidget = Text(
      text,
      style: AppTypography.button.copyWith(color: color, fontSize: fontSize),
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: iconRight
          ? [textWidget, const SizedBox(width: 8), iconWidget]
          : [iconWidget, const SizedBox(width: 8), textWidget],
    );
  }
}

class _SecondaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool iconRight;
  final bool isLoading;
  final double fontSize;

  const _SecondaryButton({
    required this.text,
    this.onPressed,
    this.icon,
    this.iconRight = false,
    this.isLoading = false,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(16),
          child: Center(
            child: isLoading
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                      strokeWidth: 2.5,
                    ),
                  )
                : _buildContent(),
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    if (icon == null) {
      return Text(
        text,
        style: AppTypography.button.copyWith(
          color: AppColors.primary,
          fontSize: fontSize,
        ),
      );
    }

    final iconWidget = Icon(icon, color: AppColors.primary, size: fontSize + 4);
    final textWidget = Text(
      text,
      style: AppTypography.button.copyWith(
        color: AppColors.primary,
        fontSize: fontSize,
      ),
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: iconRight
          ? [textWidget, const SizedBox(width: 8), iconWidget]
          : [iconWidget, const SizedBox(width: 8), textWidget],
    );
  }
}

class _OutlineButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool iconRight;
  final bool isLoading;
  final double fontSize;

  const _OutlineButton({
    required this.text,
    this.onPressed,
    this.icon,
    this.iconRight = false,
    this.isLoading = false,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: onPressed != null ? AppColors.primary : AppColors.border,
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(16),
          child: Center(
            child: isLoading
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      color: AppColors.primary,
                      strokeWidth: 2.5,
                    ),
                  )
                : _buildContent(),
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    final color = AppColors.primary;
    if (icon == null) {
      return Text(
        text,
        style: AppTypography.button.copyWith(color: color, fontSize: fontSize),
      );
    }

    final iconWidget = Icon(icon, color: color, size: fontSize + 4);
    final textWidget = Text(
      text,
      style: AppTypography.button.copyWith(color: color, fontSize: fontSize),
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: iconRight
          ? [textWidget, const SizedBox(width: 8), iconWidget]
          : [iconWidget, const SizedBox(width: 8), textWidget],
    );
  }
}

class _GhostButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool iconRight;
  final bool isLoading;
  final double fontSize;

  const _GhostButton({
    required this.text,
    this.onPressed,
    this.icon,
    this.iconRight = false,
    this.isLoading = false,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isLoading ? null : onPressed,
        borderRadius: BorderRadius.circular(16),
        child: Center(
          child: isLoading
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    color: AppColors.primary,
                    strokeWidth: 2.5,
                  ),
                )
              : _buildContent(),
        ),
      ),
    );
  }

  Widget _buildContent() {
    if (icon == null) {
      return Text(
        text,
        style: AppTypography.button.copyWith(
          color: AppColors.primary,
          fontSize: fontSize,
        ),
      );
    }

    final iconWidget = Icon(icon, color: AppColors.primary, size: fontSize + 4);
    final textWidget = Text(
      text,
      style: AppTypography.button.copyWith(
        color: AppColors.primary,
        fontSize: fontSize,
      ),
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: iconRight
          ? [textWidget, const SizedBox(width: 8), iconWidget]
          : [iconWidget, const SizedBox(width: 8), textWidget],
    );
  }
}

class _DangerButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool iconRight;
  final bool isLoading;
  final double fontSize;

  const _DangerButton({
    required this.text,
    this.onPressed,
    this.icon,
    this.iconRight = false,
    this.isLoading = false,
    required this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.error,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(16),
          child: Center(
            child: isLoading
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(
                      color: AppColors.white,
                      strokeWidth: 2.5,
                    ),
                  )
                : _buildContent(),
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    if (icon == null) {
      return Text(
        text,
        style: AppTypography.button.copyWith(
          color: AppColors.white,
          fontSize: fontSize,
        ),
      );
    }

    final iconWidget = Icon(icon, color: AppColors.white, size: fontSize + 4);
    final textWidget = Text(
      text,
      style: AppTypography.button.copyWith(
        color: AppColors.white,
        fontSize: fontSize,
      ),
    );

    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: iconRight
          ? [textWidget, const SizedBox(width: 8), iconWidget]
          : [iconWidget, const SizedBox(width: 8), textWidget],
    );
  }
}

