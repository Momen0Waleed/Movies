import 'package:flutter/material.dart';
import 'package:movies_app/core/constants/app_assets.dart';

Future<String?> showAvatarBottomSheet(BuildContext context) {
  final avatars = AppAssets.gamer;

  // [
  //   AppAssets.gamer_1,
  //   AppAssets.gamer_2,
  //   AppAssets.gamer_3,
  //   AppAssets.gamer_4,
  //   AppAssets.gamer_5,
  //   AppAssets.gamer_6,
  //   AppAssets.gamer_7,
  //   AppAssets.gamer_8,
  //   AppAssets.gamer_9,
  // ];

  return showModalBottomSheet<String>(
    context: context,
    backgroundColor: Color(0xFF282A28),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return Container(
        //color: Colors.red,
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: avatars.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            final avatar = avatars[index];
            return GestureDetector(
              onTap: () {
                Navigator.pop(context, avatar);
              },
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.amber, width: 2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(avatar, fit: BoxFit.cover),
                ),
              ),
            );
          },
        ),
      );
    },
  );
}
