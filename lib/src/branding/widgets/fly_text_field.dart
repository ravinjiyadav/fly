import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import '../app_colors.dart';
import '../spacings.dart';

class FlyTextField extends StatelessWidget {
  const FlyTextField({
    required this.title,
    this.controller,
    this.isRequired = false,
    this.hintText,
    this.textInputType,
    this.textInputAction,
    this.maxLine = 1,
    this.inputFormatter,
    this.validator,
    this.isEnable = true,
    this.maxLength,
    this.focusNode,
    this.suffix,
    this.suffixIcon,
    this.prefix,
    this.prefixIcon,
    this.suffixIconConstraints,
    this.onTap,
    this.contentPadding,
    this.autoValidateMode = false,
    this.showTitle = true,
    this.onChanged,
    this.titleTrailing,
    this.enabledBorder,
    this.focusedBorder,
    this.filled,
    this.fillColor,
    super.key,
  });

  final TextEditingController? controller;
  final bool isRequired;
  final String? hintText;
  final String title;
  final TextInputType? textInputType;
  final TextInputAction? textInputAction;
  final int? maxLine;
  final List<TextInputFormatter>? inputFormatter;
  final FormFieldValidator? validator;
  final bool? isEnable;
  final int? maxLength;
  final FocusNode? focusNode;
  final Widget? suffixIcon;
  final Widget? suffix;
  final Widget? prefix;
  final Widget? prefixIcon;
  final BoxConstraints? suffixIconConstraints;
  final VoidCallback? onTap;
  final EdgeInsets? contentPadding;
  final bool? autoValidateMode;
  final ValueChanged<String>? onChanged;
  final Widget? titleTrailing;
  final bool showTitle;
  final bool? filled;
  final Color? fillColor;
  final InputBorder? enabledBorder;
  final InputBorder? focusedBorder;

  @override
  Widget build(BuildContext context) {
    final titleWidget = Text.rich(
      TextSpan(
        text: title,
        children: [
          if (isRequired) ...[
            TextSpan(
              text: " *",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.crimsonRed,
                  ),
            )
          ],
        ],
      ),
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
    );

    final field = TextFormField(
      focusNode: focusNode,
      autocorrect: false,
      maxLength: maxLength,
      enabled: isEnable,
      controller: controller,
      validator: validator,
      onTap: onTap,
      readOnly: onTap != null,
      textAlign: TextAlign.start,
      keyboardType: textInputType ?? TextInputType.text,
      textInputAction: textInputAction,
      maxLines: maxLine ?? 1,
      textAlignVertical: TextAlignVertical.center,
      inputFormatters: inputFormatter,
      onChanged: onChanged,
      autovalidateMode: (autoValidateMode == true)
          ? AutovalidateMode.onUserInteraction
          : null,
      decoration: InputDecoration(
        isDense: true,
        contentPadding: contentPadding ??
            EdgeInsets.symmetric(
              horizontal: context.w(Insets.med),
              vertical: context.h(Insets.med),
            ),
        hintText: hintText,
        hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.outline,
            ),
        focusedBorder: focusedBorder,
        enabledBorder: enabledBorder,
        filled: filled,
        fillColor: fillColor,
        prefix: prefix,
        prefixIcon: prefixIcon,
        suffix: suffix,
        suffixIcon: suffixIcon,
        suffixIconConstraints: suffixIconConstraints,
      ),
    );

    if (!showTitle) {
      return field;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        titleTrailing != null
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  titleWidget,
                  const Gap(8),
                  titleTrailing!,
                ],
              )
            : titleWidget,
        Gap(context.h(Insets.xs)),
        field,
      ],
    );
  }
}
