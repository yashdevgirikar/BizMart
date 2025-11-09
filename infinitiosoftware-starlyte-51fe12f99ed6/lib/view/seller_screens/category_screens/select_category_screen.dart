import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:starlyte/helper_widget.dart/app_texts/custom_text.dart';
import 'package:starlyte/helper_widget.dart/custom_app_bar/custom_simple_app_bar.dart';
import 'package:starlyte/resources/app_colors/app_colors.dart';
import 'package:starlyte/resources/routes/app_route.dart';
import 'package:starlyte/view/seller_screens/category_screens/select_subcategory_screen.dart';
import 'package:starlyte/view_model/category/category_controller.dart';

class SelectCategoryScreen extends StatefulWidget {
  final String id;
  const SelectCategoryScreen({
    super.key,
    required this.id,
  });

  @override
  State<SelectCategoryScreen> createState() => _SelectCategoryScreenState();
}

class _SelectCategoryScreenState extends State<SelectCategoryScreen> {
  RxBool isLoading = false.obs;
  CategoryController categoryController = Get.put(CategoryController());

  @override
  void initState() {
    super.initState();
    if (categoryController.categoryList.isEmpty) {
      categoryController.getCatogory();
    }
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Column(
          children: [
            CustomSimpleAppBar(
              title: "Category",
              onTap: () {},
            ),
            const Divider(height: 1),
            Expanded(
              child: Container(
                //height: height * .84,
                width: width,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 0,
                ),
                decoration: const BoxDecoration(
                  color: AppColors.white,
                ),
                child: ListView(
                  padding: const EdgeInsets.all(0),
                  physics: const ScrollPhysics(),
                  children: [
                    const SizedBox(
                      height: 10,
                    ),
                    ...categoryController.categoryList.map(
                      (e) => _customListTile(
                        title: e.name ?? "",
                        id: e.id ?? "",
                        color: AppColors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _customListTile({
    required String title,
    required String id,
    required Color color,
  }) {
    return GestureDetector(
      onTap: () {
        AppRoute.to(
          page: SelectSubategoryScreen(
            id: id,
          ),
        );
      },
      child: Container(
        height: 50,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: AppColors.grey300,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            CustomText.heading12600(
              text: title,
              color: color,
            ),
            const Spacer(),
            const Icon(
              Icons.arrow_forward_ios,
              size: 20,
              color: AppColors.black,
            ),
          ],
        ),
      ),
    );
  }
}
