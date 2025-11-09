

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController{
  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();
  TextEditingController emailIdController = TextEditingController();
  TextEditingController mobileNoController = TextEditingController();

  Rx<File?> profilePicture = Rx<File?>(null);

  void updateFields() {
    // firstNameController.text = dataController.userDto?.firstName ?? '';
    // lastNameController.text = dataController.userDto?.lastName ?? '';
    // emailIdController.text = dataController.userDto?.email ?? '';
    // mobileNoController.text = dataController.userDto?.mobileNo ?? '';
  }
}