import 'package:flutter/material.dart';
import 'package:supabase_test/core/constants/colors.dart';
import 'package:supabase_test/core/constants/style.dart';

class CustomDropdownWidget extends StatelessWidget {
  final String title;
  final List itemDropdown;
  final String hint;
  final Function? onChanged;
  final Function? validator;
  final String? selectedValue;
  final bool isRequired;
  final Widget? hintWidget;
  const CustomDropdownWidget({
    super.key,
    required this.title,
    required this.itemDropdown,
    required this.hint,
    this.onChanged,
    this.validator,
    this.selectedValue,
    this.isRequired = false,
    this.hintWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(title, style: AppStyle().blackTextStyle),
            isRequired
                ? Text(
                    ' *',
                    style: AppStyle().normalTextStyle.copyWith(
                      color: Colors.red,
                    ),
                  )
                : SizedBox(),
          ],
        ),
        const SizedBox(height: 6),
        SizedBox(
          width: double.infinity,
          child: DropdownButtonFormField(
            isExpanded: true,
            dropdownColor: Color(0xFFF6F8F7),
            iconSize: 20,
            iconDisabledColor: AppColor.greyColor,
            iconEnabledColor: AppColor.greyColor,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            decoration: InputDecoration(
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFF6F8F7), width: 1),
                borderRadius: BorderRadius.circular(5),
              ),
              errorStyle: AppStyle().normalTextStyle.copyWith(
                color: Colors.red,
              ),
              filled: true,
              fillColor: Color(0xFFF6F8F7),
              focusColor: Color(0xFFF6F8F7),
              hoverColor: Color(0xFFF6F8F7),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5),
                borderSide: BorderSide(color: Color(0xFFF6F8F7), width: 1),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5),
                borderSide: BorderSide(color: Color(0xFFF6F8F7), width: 1),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: const BorderSide(color: Colors.red),
              ),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 15,
                horizontal: 10,
              ),
            ),
            validator: (value) {
              if (validator != null) {
                return validator!(value);
              }

              return null;
            },
            hint:
                hintWidget ??
                Text(
                  hint,
                  style: AppStyle().greyTextStyle.copyWith(fontSize: 14),
                ),
            initialValue: selectedValue,
            items: itemDropdown.map((e) {
              return DropdownMenuItem(
                value: e,
                child: Text(
                  e,
                  style: AppStyle().greyTextStyle.copyWith(fontSize: 14),
                ),
              );
            }).toList(),
            onChanged: (newValue) {
              if (onChanged != null) {
                onChanged!(newValue);
              }
            },
            focusColor: const Color(0xFFF6F8F7),
          ),
        ),
      ],
    );
  }
}
