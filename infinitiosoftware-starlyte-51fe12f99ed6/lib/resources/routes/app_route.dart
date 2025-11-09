// import 'package:car_demo/model/car_dto.dart';
// import 'package:car_demo/resources/routes/route_name.dart';
// import 'package:car_demo/view/address_screen/address_screen.dart';
// import 'package:car_demo/view/car_buy_screens/car_3d_view_screen/car_3d_view_screen.dart';
// import 'package:car_demo/view/car_buy_screens/car_buy_screen.dart/car_buy_screen.dart';
// import 'package:car_demo/view/car_buy_screens/car_compare_screen/car_compare_screen.dart';
// import 'package:car_demo/view/car_buy_screens/car_filter_screen/car_filter_screen.dart';
// import 'package:car_demo/view/car_buy_screens/favorite_screen/favorite_screen.dart';
// import 'package:car_demo/view/car_buy_screens/test_drive_confirm_screen/test_drive_confirm_screen.dart';
// import 'package:car_demo/view/car_buy_screens/test_drive_schedule_screen/test_drive_schedule_screen.dart';
// import 'package:car_demo/view/car_buy_screens/car_details_screen/car_details_screen.dart';
// import 'package:car_demo/view/car_sell_screens/car_sell_screen/car_sell_screen.dart';
// import 'package:car_demo/view/customer_support_screens/contact_sales_rep_screen/contact_sales_rep_screen.dart';
// import 'package:car_demo/view/customer_support_screens/customer_support_screen/customer_support_screen.dart';
// import 'package:car_demo/view/customer_support_screens/faq_guide_screen/faq_guide_screen.dart';
// import 'package:car_demo/view/customer_support_screens/refund_tracking_screen/refund_tracking_screen.dart';
// import 'package:car_demo/view/customer_support_screens/support_ticket_screen/support_ticket_screen.dart';
// import 'package:car_demo/view/home_screens/home_screen.dart';
// import 'package:car_demo/view/login_screens/login_screen.dart';
// import 'package:car_demo/view/login_screens/signup_screen.dart';
// import 'package:car_demo/view/login_screens/splash_screen.dart';
// import 'package:car_demo/view/payments_financing_screens/apply_for_loan_screen/apply_for_loan_screen.dart';
// import 'package:car_demo/view/payments_financing_screens/emi_calculator_screen/emi_calculator_screen.dart';
// import 'package:car_demo/view/payments_financing_screens/loan_dues_screen/loan_dues_screen.dart';
// import 'package:car_demo/view/payments_financing_screens/payment_history_screen/payment_history_screen.dart';
// import 'package:car_demo/view/payments_financing_screens/payments_financing_screen/payments_financing_screen.dart';
// import 'package:car_demo/view/profile_screens/edit_profile_screen/edit_profile_screen.dart';
// import 'package:car_demo/view/profile_screens/profile_screen/profile_screen.dart';
// import 'package:get/get.dart';

// class AppRoutes {
//   static appRoutes() => [
//         GetPage(
//           name: RouteName.splashScreen,
//           page: () => const SplashScreen(),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.logInScreen,
//           page: () => const LoginScreen(),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.homeScreen,
//           page: () => const HomeScreen(),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.signupScreen,
//           page: () => const SignUpScreen(),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.carBuyScreen,
//           page: () => const CarBuyScreen(),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.carDetailsScreen,
//           page: () => CarDetailsScreen(
//             carDto: Get.arguments as CarDto,
//           ),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.car3dViewScreen,
//           page: () => const Car3dViewScreen(),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.testDriveScheduleScreen,
//           page: () => TestDriveScheduleScreen(
//             carDto: Get.arguments as CarDto,
//           ),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.testDriveConfirmScreen,
//           page: () => TestDriveConfirmScreen(
//             arguments: Get.arguments as Map<String,dynamic>,
//           ),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.carSellScreen,
//           page: () => const CarSellScreen(),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.profileScreen,
//           page: () => const ProfileScreen(),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.addressScreen,
//           page: () => const AddressScreen(),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.editProfileScreen,
//           page: () => const EditProfileScreen(),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.carCompareScreen,
//           page: () => const CarCompareScreen(),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.customerSupportScreen,
//           page: () => const CustomerSupportScreen(),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.contactSalesRepScreen,
//           page: () => const ContactSalesRepScreen(),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.supportTicketScreen,
//           page: () => const SupportTicketScreen(),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.refundTrackingScreen,
//           page: () => const RefundTrackingScreen(),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.faqGuideScreen,
//           page: () => const FaqGuideScreen(),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.carFilterScreen,
//           page: () => const CarFilterScreen(),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.favoriteScreen,
//           page: () => const FavoriteScreen(),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.paymentScreen,
//           page: () => const PaymentsFinancingScreen(),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.emiCalculatorScreen,
//           page: () => const EmiCalculatorScreen(),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.applyForLoanScreen,
//           page: () => const ApplyForLoanScreen(),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.paymentHistoryScreen,
//           page: () => const PaymentHistoryScreen(),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//         GetPage(
//           name: RouteName.loanDuesScreen,
//           page: () => const LoanDuesScreen(),
//           transition: Transition.rightToLeft,
//           transitionDuration: const Duration(milliseconds: 100),
//         ),
//       ];
// }

import 'package:get/get.dart';

class AppRoute {
  static Future<T?> to<T>({
    required T page,
  }) async {
    return await Get.to(() => page);
  }

  static Future<T?> offAll<T>({
    required T page,
  }) async {
    return await Get.offAll(() => page);
  }

  static Future<T?> off<T>({
    required T page,
  }) async {
    return await Get.off(() => page);
  }

  static back() {
    Get.back();
  }
}
