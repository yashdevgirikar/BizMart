// import 'package:flutter/material.dart';
// import 'package:starlyte/resources/app_colors/app_colors.dart';

// class AppTextfield extends StatelessWidget {
//   final TextEditingController controller;
//   final String hint;
//   final TextInputType keyboardType;
//   final Widget suffixIcon;
//   final FocusNode focusNode;
//   final FormFieldValidator<String>? validator;
//   final bool isPassword;

//   const AppTextfield({
//     super.key,
//     required this.controller,
//     required this.hint,
//     this.keyboardType = TextInputType.text,
//     this.suffixIcon = const SizedBox.shrink(),
//     required this.focusNode,
//     this.validator,
//     this.isPassword = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       //height: 50,
//       width: 327,
//       child: Theme(
//         data: Theme.of(context).copyWith(
//           textSelectionTheme: const TextSelectionThemeData(
//             selectionColor: AppColors.onPrimary,
//             selectionHandleColor: AppColors.primary,
//             cursorColor: AppColors.primary,
//           ),
//         ),
//         child: TextFormField(
//           controller: controller,
//           keyboardType: keyboardType,
//           obscureText: isPassword ? true : false,
//           cursorColor: AppColors.primary,
//           focusNode: focusNode,
//           validator: validator ??
//               (value) {
//                 return null;
//               },
//           decoration: InputDecoration(
//             hintText: hint,
//             hintStyle: const TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.w500,
//               height: 20 / 14,
//             ),
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(99),
//               borderSide: const BorderSide(
//                 width: 2,
//                 color: AppColors.primary,
//               ),
//             ),
//             contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
//             suffixIcon: suffixIcon,
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(99),
//               borderSide: const BorderSide(
//                 color: AppColors.onPrimary,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
