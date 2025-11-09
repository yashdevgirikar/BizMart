import 'package:flutter/material.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';

class AppDropdown<T> extends StatelessWidget {
  final List<DropdownMenuItem<T>> items;
  final Function(T?) onChanged;
  final FocusNode? focusNode;
  final String hint;
  const AppDropdown({
    super.key,
    required this.items,
    required this.onChanged,
    required this.hint,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField(
      items: items,
      value: items.isNotEmpty ? items.first.value : null,
      onChanged: onChanged,
      focusNode: focusNode,
      menuMaxHeight: 200,
      iconSize: 30,
      dropdownColor: AppColors.grey300,
      style: const TextStyle(
        color: AppColors.black,
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 20 / 14,
      ),
      decoration: InputDecoration(
        fillColor: AppColors.grey300,
        filled: true,
        // helper: Text(
        //   hint,
        //   style: const TextStyle(
        //     fontSize: 14,
        //     fontWeight: FontWeight.w500,
        //     height: 20 / 14,
        //     color: AppColors.grey600,
        //   ),
        // ),
        // hintText: hint,
        // hintStyle: const TextStyle(
        //   fontSize: 14,
        //   fontWeight: FontWeight.w500,
        //   height: 20/14,
        // ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(8),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 0,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
