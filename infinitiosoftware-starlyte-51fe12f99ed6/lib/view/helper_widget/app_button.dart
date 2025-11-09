

// import 'package:flutter/material.dart';

// class AppButton extends StatelessWidget {
//   final VoidCallback? onPressed;
//   final Widget? title;
//   final Color? color;
//   final double? width;
//   final double? height;
//   final double? fontSize;
//   final Color? textColor;
//   final FontWeight? fontWeight;
//   final EdgeInsetsGeometry? padding;
//   final BorderRadiusGeometry? borderRadius;
//   const AppButton({super.key,
//     this.onPressed,
//     this.title,
//     this.color = Colors.blue,
//     this.width,
//     this.height,
//     this.fontSize = 16.0,
//     this.textColor = Colors.white,
//     this.fontWeight = FontWeight.bold,
//     this.padding = const EdgeInsets.all(10.0),
//     this.borderRadius = const BorderRadius.all(Radius.circular(8.0),),
//   });

//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: width,
//       height: height,
//       child: ElevatedButton(
//         onPressed: onPressed,
//         style: ElevatedButton.styleFrom(
//           backgroundColor: color,
//           padding: padding,
//           shape: RoundedRectangleBorder(
//             borderRadius: borderRadius!,
//           ),
//         ),
//         child: title
//       ),
//     );
//   }
// }