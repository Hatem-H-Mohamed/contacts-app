import 'package:contacts_app/core/assets/app_assets.dart';
import 'package:contacts_app/core/models/contact.dart';
import 'package:contacts_app/core/theme/app_colors/app_colors.dart';
import 'package:contacts_app/home/widgets/contact_card.dart';
import 'package:contacts_app/home/widgets/my_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 15, left: 20),
            child: SafeArea(child: Image.asset(AppAssets.logo, height: 35)),
          ),
          Contact.contacts.isEmpty
              ? SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 90),
                      Center(
                        child: Lottie.asset(
                          AppAssets.emptyAnimation,
                          width: 300,
                        ),
                      ),
                      const Center(
                        child: Text(
                          'There is No Contacts Added Here',
                          style: TextStyle(
                            color: AppColors.gold,
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              : Expanded(
                  child: GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 5,
                          childAspectRatio: 0.60,
                        ),
                    itemBuilder: (context, index) {
                      final contact = Contact.contacts[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: ContactCard(
                          name: contact.name,
                          phoneNumber: contact.phone,
                          email: contact.email,
                          imageUrl: contact.image!,
                          onDelete: () {
                            setState(() {
                              Contact.contacts.removeAt(index);
                            });
                          },
                        ),
                      );
                    },
                    itemCount: Contact.contacts.length,
                  ),
                ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Visibility(
            visible: Contact.contacts.isNotEmpty,
            child: FloatingActionButton(
              backgroundColor: Colors.red,
              child: const Icon(Icons.delete, color: AppColors.white, size: 26),
              onPressed: () {
                setState(() {
                  Contact.contacts.clear();
                });
              },
            ),
          ),
          SizedBox(height: 10),
          FloatingActionButton(
            backgroundColor: AppColors.gold,
            child: const Icon(Icons.add, color: AppColors.darkBlue, size: 26),
            onPressed: () {
              showModalBottomSheet(
                isScrollControlled: true,
                backgroundColor: AppColors.darkBlue,
                context: context,
                builder: (context) => Padding(
                  padding: EdgeInsets.only(
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: MyBottomSheet(),
                ),
              ).then((_) => setState(() {}));
            },
          ),
        ],
      ),
    );
  }
}
