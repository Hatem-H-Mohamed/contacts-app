import 'dart:io';
import 'package:contacts_app/core/theme/app_colors/app_colors.dart';
import 'package:flutter/material.dart';

class ContactCard extends StatefulWidget {
  final String name;
  final String phoneNumber;
  final String email;
  final File imageUrl;
  final VoidCallback onDelete;
  const ContactCard({
    super.key,
    required this.name,
    required this.phoneNumber,
    required this.email,
    required this.imageUrl,
    required this.onDelete,
  });

  @override
  State<ContactCard> createState() => _ContactCardState();
}

class _ContactCardState extends State<ContactCard> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 290,
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 177,
                height: 177,
                decoration: BoxDecoration(
                  color: AppColors.darkBlue,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                  child: Image.file(widget.imageUrl, fit: BoxFit.cover),
                ),
              ),
              Positioned(
                bottom: 8,
                left: 8,
                child: Container(
                  height: 33,
                  width: 84,
                  decoration: BoxDecoration(
                    color: AppColors.gold,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Center(
                    child: Text(
                      widget.name,
                      style: const TextStyle(
                        color: AppColors.darkBlue,
                        fontSize: 9,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.gold,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.email,
                          color: AppColors.darkBlue,
                          size: 22,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          widget.email,
                          style: const TextStyle(
                            color: AppColors.darkBlue,
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        Icon(Icons.phone, color: AppColors.darkBlue, size: 22),
                        SizedBox(width: 6),
                        Text(
                          widget.phoneNumber,
                          style: const TextStyle(
                            color: AppColors.darkBlue,
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    SizedBox(
                      height: 30,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: widget.onDelete,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.delete,
                              color: AppColors.white,
                              size: 16,
                            ),
                            SizedBox(width: 5),
                            const Text(
                              'Delete',
                              style: TextStyle(
                                fontSize: 10,
                                color: AppColors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
