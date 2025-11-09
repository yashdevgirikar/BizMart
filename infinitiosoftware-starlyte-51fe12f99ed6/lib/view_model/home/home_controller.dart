import 'package:get/get.dart';

class HomeController extends GetxController {
  // ignore: prefer_final_fields
  RxInt _bottomNavIndex = 0.obs;

  RxInt get getBottomNavIndex => _bottomNavIndex;

  set setBottomNavIndex(int index) {
    _bottomNavIndex.value = index;
  }
}
