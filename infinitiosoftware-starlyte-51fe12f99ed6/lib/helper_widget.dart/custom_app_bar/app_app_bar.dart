// import 'package:car_demo/resources/app_colors.dart';
// import 'package:car_demo/view/helper_widget.dart/app_texts/custom_text.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class AppAppBar extends StatefulWidget {
//   final String title;
//   final String? subTitle;
//   final bool isMenu;
//   final bool isBack;
//   final bool isSearch;
//   final bool isProfile;
//   final bool isNotification;
//   final VoidCallback? onPressed;

//   const AppAppBar({
//     super.key,
//     required this.title,
//     this.subTitle,
//     this.isMenu = false,
//     this.isBack = false,
//     this.isSearch = false,
//     this.isProfile = false,
//     this.isNotification = false,
//     this.onPressed,
//   });

//   @override
//   State<AppAppBar> createState() => _AppAppBarState();
// }

// class _AppAppBarState extends State<AppAppBar> {
//   @override
//   void initState() {
//     super.initState();
//   }

//   Widget _buildBackButton() {
//     if (!widget.isBack) return const SizedBox();
//     return GestureDetector(
//       onTap: Get.back,
//       child: Container(
//         height: 56,
//         width: 56,
//         padding: const EdgeInsets.all(14),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(28),
//           color: AppColors.white,
//         ),
//         child: const Icon(Icons.arrow_back_ios_new),
//       ),
//     );
//   }

//   Widget _buildTitle() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: [
//         CustomText.heading16700(text: widget.title),
//         if (widget.subTitle != null) ...[
//           const SizedBox(height: 5),
//           CustomText.heading12600(text: widget.subTitle!),
//         ],
//       ],
//     );
//   }

//   Widget _buildActionButton() {
//     final hasIcon = widget.isMenu || widget.isNotification || widget.isSearch;
//     if (!hasIcon) return const SizedBox(width: 56, height: 56);

//     Widget icon;
//     if (widget.isMenu) {
//       icon = const Icon(Icons.menu);
//     } else if (widget.isSearch) {
//       icon = const Icon(Icons.search);
//     } else if (widget.isNotification) {
//       icon = const Icon(Icons.notifications);
//     } else {
//       icon = const SizedBox();
//     }

//     return GestureDetector(
//       onTap: widget.onPressed,
//       child: Stack(
//         children: [
//           Container(
//             height: 56,
//             width: 56,
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(28),
//               color: AppColors.white,
//             ),
//             child: icon,
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildProfile() {
//     if (!widget.isProfile) return const SizedBox();
//     return GestureDetector(
//       onTap: () {},
//       child: Container(
//         height: 56,
//         width: 56,
//         margin: const EdgeInsets.only(left: 15),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(32),
//           color: AppColors.white,
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(32),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 80,
//       width: MediaQuery.of(context).size.width,
//       padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 25),
//       margin: const EdgeInsets.symmetric(horizontal: 5),
//       child: Row(
//         children: [
//           _buildBackButton(),
//           if (widget.isBack) const Spacer(),
//           _buildTitle(),
//           const Spacer(),
//           _buildActionButton(),
//           _buildProfile(),
//         ],
//       ),
//     );
//   }
// }
