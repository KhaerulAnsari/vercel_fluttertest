import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_test/core/constants/colors.dart';
import 'package:supabase_test/core/constants/style.dart';

class CustomTextField extends StatelessWidget {
  final String? title;
  final String? hintText;
  final TextEditingController? textEditingController;
  final bool? obscureText;
  final double? widthIcon;
  final double? heightIcon;
  final Widget? widget;
  final Color? titleColor;
  final Color? borderColor;
  final Function? onChanged;
  final bool? enabled;
  final int? maxlines;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final TextInputType? textInputType;
  final List<TextInputFormatter>? textInputFormatter;
  final Function? validator;
  final String? labelText;
  final bool autoFocus;
  final String? helperText;
  final int? helperMaxLines;
  final bool? enableInteractiveSelection;
  final bool isRequired;
  const CustomTextField({
    super.key,
    this.title,
    this.hintText,
    this.onChanged,
    this.textEditingController,
    this.obscureText,
    this.widthIcon,
    this.heightIcon,
    this.widget,
    this.titleColor,
    this.borderColor,
    this.enabled,
    this.maxlines,
    this.suffixIcon,
    this.prefixIcon,
    this.textInputType,
    this.textInputFormatter,
    this.validator,
    this.labelText,
    this.autoFocus = false,
    this.helperText,
    this.helperMaxLines,
    this.enableInteractiveSelection,
    this.isRequired = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        (title != null)
            ? Row(
                children: [
                  Text(
                    title ?? 'Change Title',
                    style: AppStyle().blackTextStyle,
                  ),
                  isRequired
                      ? Text(
                          ' *',
                          style: AppStyle().normalTextStyle.copyWith(
                            color: Colors.red,
                          ),
                        )
                      : SizedBox(),
                ],
              )
            : const SizedBox(),
        const SizedBox(height: 6),
        TextFormField(
          enableInteractiveSelection: enableInteractiveSelection,
          cursorColor: AppColor.greyColor.withValues(alpha: 0.6),
          autofocus: autoFocus,
          keyboardType: textInputType ?? TextInputType.text,
          inputFormatters: textInputFormatter ?? [],
          autovalidateMode: AutovalidateMode.onUserInteraction,
          // textCapitalization: TextCapitalization.words,
          onChanged: (value) {
            if (onChanged != null) {
              onChanged!(value);
            }

            null;
          },
          validator: (value) {
            if (validator != null) {
              return validator!(value);
            }

            return null;
          },
          maxLines: maxlines ?? 1,
          enabled: enabled ?? true,
          controller: textEditingController,
          obscureText: obscureText ?? false,
          style: AppStyle().greyTextStyle.copyWith(fontSize: 14),
          decoration: InputDecoration(
            fillColor: Color(0xFFF6F8F7),
            filled: true,
            // labelText: labelText ?? '',
            helperText: helperText,
            helperMaxLines: helperMaxLines,
            hintText: hintText,
            hintStyle: AppStyle().greyTextStyle,
            prefixIcon: prefixIcon,
            prefixIconConstraints: BoxConstraints(minWidth: 40, minHeight: 0),
            suffixIcon: suffixIcon,
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: Color(0xFFF6F8F7)),
            ),
            errorStyle: AppStyle().normalTextStyle.copyWith(
              color: Colors.red,
              fontSize: 12,
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 15,
              horizontal: 10,
            ),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5),
              borderSide: BorderSide(
                color: borderColor ?? Color(0xFFF6F8F7),
                width: 0,
              ),
            ),
            // border: InputBorder.none,
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: BorderSide(color: borderColor ?? Color(0xFFF6F8F7)),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: const BorderSide(color: Colors.red),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(6),
              borderSide: BorderSide(color: borderColor ?? Color(0xFFF6F8F7)),
            ),
          ),
        ),
      ],
    );
  }
}
