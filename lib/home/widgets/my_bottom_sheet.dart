import 'dart:io';

import 'package:contacts_app/core/assets/app_assets.dart';
import 'package:contacts_app/core/models/contact.dart';
import 'package:contacts_app/core/theme/app_colors/app_colors.dart';
import 'package:contacts_app/home/widgets/my_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lottie/lottie.dart';

class MyBottomSheet extends StatefulWidget {
  const MyBottomSheet({super.key});

  @override
  State<MyBottomSheet> createState() => _MyBottomSheetState();
}

class _MyBottomSheetState extends State<MyBottomSheet> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  File? image;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 465,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
            child: Row(
              children: [
                InkWell(
                  onTap: () {
                    pickImage();
                  },
                  child: Container(
                    height: 140,
                    width: 140,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(color: AppColors.gold, width: 1.5),
                    ),
                    child: image == null
                        ? Lottie.asset(AppAssets.imagePikerAnimation)
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(28),
                            child: Image.file(image!, fit: BoxFit.cover),
                          ),
                  ),
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ValueListenableBuilder(
                        valueListenable: nameController,
                        builder: (context, value, child) => Text(
                          nameController.text.isEmpty ? 'Name' : value.text,
                          style: TextStyle(color: AppColors.gold, fontSize: 16),
                        ),
                      ),
                      Divider(color: AppColors.gold),
                      ValueListenableBuilder(
                        valueListenable: emailController,
                        builder: (context, value, child) => Text(
                          emailController.text.isEmpty ? 'Email' : value.text,
                          style: TextStyle(color: AppColors.gold, fontSize: 16),
                        ),
                      ),
                      Divider(color: AppColors.gold),
                      ValueListenableBuilder(
                        valueListenable: phoneController,
                        builder: (context, value, child) => Text(
                          phoneController.text.isEmpty
                              ? 'Phone Number'
                              : value.text,
                          style: TextStyle(color: AppColors.gold, fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                MyTextFormField(
                  controller: nameController,
                  hintText: 'Enter The Name ',
                ),
                SizedBox(height: 8),
                MyTextFormField(
                  controller: emailController,
                  hintText: 'Enter The Email ',
                ),
                SizedBox(height: 8),
                MyTextFormField(
                  controller: phoneController,
                  hintText: 'Enter The Phone ',
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.gold,
                            foregroundColor: AppColors.darkBlue,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          onPressed: () {
                            Contact.contacts.add(
                              Contact(
                                name: nameController.text,
                                email: emailController.text,
                                phone: phoneController.text,
                                image: image,
                              ),
                            );
                            print(Contact.contacts.length);
                            setState(() {});
                            Navigator.pop(context);
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            child: Text(
                              'Enter user',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future pickImage() async {
    final img = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (img == null) return;
    final imgTemp = File(img.path);
    setState(() => image = imgTemp);
  }
}
