import 'package:eTemplatePad/app/config/colors.config.dart';
import 'package:eTemplatePad/app/helpers/always_disable_focus_node.dart';
import 'package:flutter/material.dart';

class FormInput extends StatelessWidget {
  final AlwaysDisabledFocusNode? focusNode;
  final TextEditingController? controller;
  final TextInputType? inputType;
  final String? labelText;
  final TextStyle? labelStyle;
  final TextStyle? style;
  final String? hintText;
  final ValidatorCallBack? validator;
  final OnSubmitCallBack? onSubmit;
  final OnChangedCallBack? onChanged;
  final OnTapCallBack? onTap;
  final double? radius;
  final bool? autoFocus;
  final bool? obscureText;
  final Widget? prefix;
  final Widget? prefixIcon;
  final Widget? suffix;
  final Widget? suffixIcon;
  final bool? labelFloat;
  final bool? enabled;
  final bool? readOnly;
  final bool? viewOnly;
  final double? paddingTop;
  final double? paddingBottom;
  final double? paddingLeft;
  final double? paddingRight;
  final bool? autoExpand;
  final FloatingLabelBehavior? labelBehavior;
  final dynamic initialValue;
  final Color? fillColor;
  final int? maxLength;

  const FormInput({
    this.focusNode,
    this.controller,
    this.inputType,
    this.labelText,
    this.labelStyle,
    this.style,
    this.hintText,
    this.validator,
    this.onSubmit,
    this.onChanged,
    this.onTap,
    this.radius,
    this.autoFocus,
    this.obscureText,
    this.prefix,
    this.prefixIcon,
    this.suffix,
    this.suffixIcon,
    this.labelFloat,
    this.enabled,
    this.readOnly,
    this.viewOnly,
    this.paddingTop,
    this.paddingBottom,
    this.paddingLeft,
    this.paddingRight,
    this.autoExpand,
    this.labelBehavior,
    this.initialValue,
    this.fillColor,
    this.maxLength,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: paddingLeft ?? 0,
        top: paddingTop ?? 0,
        right: paddingRight ?? 0,
        bottom: paddingBottom ?? 0,
      ),
      child: TextFormField(
        focusNode: focusNode,
        keyboardType: inputType ?? TextInputType.text,
        autofocus: autoFocus ?? false,
        obscureText: obscureText ?? false,
        controller: controller,
        validator: validator,
        enabled: enabled,
        onFieldSubmitted: onSubmit,
        onTapOutside: (value) {
          FocusManager.instance.primaryFocus?.unfocus();
        },
        onChanged: onChanged,
        initialValue: initialValue,
        onTap: onTap,
        readOnly: readOnly != null ? readOnly! : false,
        maxLines: autoExpand != null && autoExpand == true ? null : 1,
        style: style,
        maxLength: maxLength,
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
          // Match AddressSection
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8), // Match AddressSection
            borderSide: const BorderSide(
              color: Colors.grey,
            ), // Match AddressSection
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.red),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.red),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.grey),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(
              color: Colors.blue,
            ), // Use your primary color if needed
          ),
          floatingLabelBehavior: labelBehavior ?? FloatingLabelBehavior.never,
          floatingLabelStyle: const TextStyle(color: Colors.blue),
          // Use your primary color if needed
          labelText: labelText,
          labelStyle: labelStyle ?? const TextStyle(color: Colors.grey),
          hintText: hintText,
          prefix: prefix,
          prefixIcon: prefixIcon != null
              ? Align(widthFactor: 1.0, heightFactor: 1.0, child: prefixIcon)
              : null,
          prefixIconColor: Colors.blue,
          // Use your primary color if needed
          suffix: suffix,
          suffixIcon: Align(
            widthFactor: 1.0,
            heightFactor: 1.0,
            child: suffixIcon,
          ),
          filled: fillColor != null ? true : false,
          fillColor: fillColor,
        ),
        cursorColor: ColorsConfig.primary,
      ),
    );
  }
}

typedef ValidatorCallBack = String? Function(String? value);
typedef OnSubmitCallBack = void Function(String? value);
typedef OnTapCallBack = void Function();
typedef OnChangedCallBack = void Function(String? value);
