import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class Utils {
  static void fieldFocusChange(BuildContext context, FocusNode currentFocus, FocusNode nextFocus) {
    currentFocus.unfocus();
    FocusScope.of(context).requestFocus(nextFocus);
  }

  static toastMassage(String massage) {
    Fluttertoast.showToast(
      msg: massage,
      backgroundColor: AppColors.primary,
      gravity: ToastGravity.BOTTOM,
    );
  }

  static snacBar(String title, String massage) {
    Get.snackbar(
      title,
      massage,
      snackPosition: SnackPosition.TOP,
    );
  }

  static loader({
    double size = 20,
    Color color = AppColors.primary,
  }) {
    return SizedBox(
      height: size,
      width: size,
      child: CircularProgressIndicator(
        color: color,
      ),
    );
  }

  static String formatPrice(String? price, {String locale = "en_IN", String symbol = "₹"}) {
    if (price == null || price.isEmpty) {
      return "0";
    }
    double priceValue = double.tryParse(price) ?? 0.0;
    final formatCurrency = NumberFormat.currency(
      locale: locale, // for Indian locale
      symbol: symbol, // or use '$' or ''
      decimalDigits: 0, // Use 2 for paise/cents
    );
    return formatCurrency.format(priceValue);
  }

  // String formatAmount(num amount, {String locale = "en_IN", String symbol = "₹"}) {
  //   final formatter = NumberFormat.currency(
  //     locale: locale,
  //     symbol: symbol,
  //     decimalDigits: 2, // keep 2 decimals, set to 0 if not needed
  //   );
  //   return formatter.format(amount);
  // }

  static DateTime dateToUTC({required DateTime date}) {
    return date.toUtc();
  }

  static String dateToUTCString({required DateTime date}) {
    return date.toUtc().toIso8601String();
  }

  static DateTime dateToLocal({required DateTime date}) {
    return date.toLocal();
  }

  static String dateToLocalString({required DateTime date}) {
    return date.toLocal().toIso8601String();
  }

  static String dateToString({required DateTime date}) {
    return date.toIso8601String();
  }

  static String dateFormat({required DateTime date}) {
    return DateFormat('dd MMM yyyy').format(date);
  }
}
