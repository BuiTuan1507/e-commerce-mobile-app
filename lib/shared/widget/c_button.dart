import 'package:flutter/material.dart';

import '../styles/app_colors.dart';
import '../styles/app_size.dart';

enum CButtonType { primary, secondary, outline, text }

class CButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final CButtonType type;
  final bool isLoading;
  final bool isDisabled;
  final Widget? icon;
  final double? width;
  final double? height;
  final Color? backgroundColor;
  final Color? textColor;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;
  final TextStyle? textStyle;

  const CButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = CButtonType.primary,
    this.isLoading = false,
    this.isDisabled = false,
    this.icon,
    this.width,
    this.height,
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
    this.padding,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    final bool disabled = isDisabled || isLoading || onPressed == null;

    return SizedBox(
      width: width ?? double.infinity,
      height: height ?? AppSizes.buttonHeightM,
      child: _buildButton(context, disabled),
    );
  }

  Widget _buildButton(BuildContext context, bool disabled) {
    switch (type) {
      case CButtonType.primary:
        return ElevatedButton(
          onPressed: disabled ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? AppColors.primary,
            foregroundColor: textColor ?? Colors.white,
            disabledBackgroundColor: AppColors.disabled,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? AppSizes.radiusM),
            ),
            padding: padding ?? const EdgeInsets.symmetric(horizontal: AppSizes.paddingL),
          ),
          child: _buildContent(context),
        );

      case CButtonType.secondary:
        return ElevatedButton(
          onPressed: disabled ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? AppColors.primary50,
            foregroundColor: textColor ?? AppColors.primary,
            disabledBackgroundColor: AppColors.disabled,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? AppSizes.radiusM),
            ),
            padding: padding ?? const EdgeInsets.symmetric(horizontal: AppSizes.paddingL),
          ),
          child: _buildContent(context),
        );

      case CButtonType.outline:
        return OutlinedButton(
          onPressed: disabled ? null : onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: textColor ?? AppColors.primary,
            side: BorderSide(
              color: disabled ? AppColors.disabled : (backgroundColor ?? AppColors.primary),
              width: 1.5,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? AppSizes.radiusM),
            ),
            padding: padding ?? const EdgeInsets.symmetric(horizontal: AppSizes.paddingL),
          ),
          child: _buildContent(context),
        );

      case CButtonType.text:
        return TextButton(
          onPressed: disabled ? null : onPressed,
          style: TextButton.styleFrom(
            foregroundColor: textColor ?? AppColors.primary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? AppSizes.radiusM),
            ),
            padding: padding ?? const EdgeInsets.symmetric(horizontal: AppSizes.paddingL),
          ),
          child: _buildContent(context),
        );
    }
  }

  Widget _buildContent(BuildContext context) {
    if (isLoading) {
      return SizedBox(
        height: 20,
        width: 20,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(
            type == CButtonType.primary ? Colors.white : AppColors.primary,
          ),
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon!,
          const SizedBox(width: AppSizes.spaceS),
          Text(
            text,
            style: textStyle ?? const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      );
    }

    return Text(
      text,
      style: textStyle ?? const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}