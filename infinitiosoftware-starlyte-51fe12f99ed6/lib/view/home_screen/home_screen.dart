import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/resources/routes/app_route.dart';
import 'package:starlyte/view/cart_screen/cart_screen.dart';
import 'package:starlyte/view/favorite_screen/favorite_screen.dart';
import 'package:starlyte/view/helper_widget/app_confirm_diallog/app_confirm_diallog.dart';
import 'package:starlyte/view/home_screen/home_tab.dart';
import 'package:starlyte/view/login_screens/login_screen.dart';
import 'package:starlyte/view/profile_screens/profile_screen/profile_screen.dart';
import 'package:starlyte/view/search_screen/search_screen.dart';
import 'package:starlyte/view_model/auth/auth_controller.dart';
import 'package:starlyte/view_model/home/home_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  //RxInt index = 0.obs;
  HomeController homeController = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    // double width = MediaQuery.of(context).size.width;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (homeController.getBottomNavIndex.value != 0) {
          homeController.getBottomNavIndex.value = 0;
        } else {
          AppConfirmDiallog.showAppConfirmDiallog(
            context,
            ok: () {
              SystemNavigator.pop();
            },
            cancel: () {},
            title: "Want to Exit the App",
          );
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: Obx(
            () => _currentPage(
              currentIndex: homeController.getBottomNavIndex.value,
            ),
          ),
        ),
        bottomNavigationBar: Obx(
          () => BottomNavigationBar(
            // type: BottomNavigationBarType.fixed,
            unselectedFontSize: 12,
            selectedFontSize: 14,
            unselectedItemColor: AppColors.grey500,
            onTap: (value) async {
              if (value == 0 || value == 2) {
                homeController.setBottomNavIndex = value;
              } else if (await Get.put(AuthController()).isLogedIn()) {
                homeController.setBottomNavIndex = value;
              } else {
                AppRoute.to(page: LoginScreen());
              }
            },
            currentIndex: homeController.getBottomNavIndex.value,
            selectedItemColor: AppColors.black,
            showUnselectedLabels: true,
            showSelectedLabels: true,
            // type: BottomNavigationBarType.fixed,
            items: const [
              BottomNavigationBarItem(
                backgroundColor: AppColors.white,
                icon: Icon(
                  Icons.home_outlined,
                  size: 20,
                ),
                label: "Home",
                activeIcon: Icon(
                  Icons.home,
                  size: 20,
                ),
              ),
              BottomNavigationBarItem(
                backgroundColor: AppColors.white,
                icon: Icon(
                  Icons.shopping_cart_outlined,
                  size: 20,
                ),
                label: "Cart",
                activeIcon: Icon(
                  Icons.shopping_cart,
                  size: 20,
                ),
              ),
              BottomNavigationBarItem(
                backgroundColor: AppColors.white,
                icon: Icon(
                  Icons.search_outlined,
                  size: 20,
                ),
                label: "Search",
                activeIcon: Icon(
                  Icons.search,
                  size: 20,
                ),
              ),
              BottomNavigationBarItem(
                backgroundColor: AppColors.white,
                icon: Icon(
                  Icons.favorite_outline,
                  size: 20,
                ),
                label: "Favorite",
                activeIcon: Icon(
                  Icons.favorite,
                  size: 20,
                ),
              ),
              BottomNavigationBarItem(
                backgroundColor: AppColors.white,
                icon: Icon(
                  Icons.person_outline,
                  size: 20,
                ),
                label: "Profile",
                activeIcon: Icon(
                  Icons.person,
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _currentPage({required int currentIndex}) {
    switch (currentIndex) {
      case 0:
        {
          return const HomeTab();
        }
      case 1:
        {
          return const CartScreen();
        }
      case 2:
        {
          return const SearchScreen();
        }
      case 3:
        {
          return const FavoriteScreen();
        }
      case 4:
        {
          return const ProfileScreen();
        }
      default:
        {
          return const HomeTab();
        }
    }
  }
}
