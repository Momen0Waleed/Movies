import 'package:flutter/material.dart';
import 'package:movies_app/core/constants/app_assets.dart';
import 'package:movies_app/core/theme_manager/color_pallete.dart';
import 'package:movies_app/core/widgets/text_field_widget.dart';
import 'package:movies_app/modules/update_profile/pick_avatar.dart';

class UpdateView extends StatefulWidget {
  const UpdateView({super.key});

  @override
  State<UpdateView> createState() => _UpdateViewState();
}

class _UpdateViewState extends State<UpdateView> {
  String? selectedAvatar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        forceMaterialTransparency: true,
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: Text("Pick Avatar"),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: ColorPallete.yellowColor),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Center(
              child: GestureDetector(
                onTap: () async {
                  final result = await showAvatarBottomSheet(context);
                  if (result != null) {
                    setState(() {
                      selectedAvatar = result;
                    });
                  }
                },
                child: CircleAvatar(
                  radius: 88,
                  backgroundImage: selectedAvatar != null
                      ? AssetImage(selectedAvatar!)
                      : AssetImage(AppAssets.gamer[0]),
                ),
              ),
            ),
            SizedBox(height: 28),

            TextFieldWidget(
              color: Colors.transparent,
              title: "Name",
              prefixIcon: Icon(Icons.person, color: Colors.white,),
              textColor: Colors.white,
              borderColor:  Colors.white24,
              controller: TextEditingController(),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter your name";
                }
                return null;
              },
            ),
            SizedBox(height: 18),
            TextFieldWidget(
              color: Colors.transparent,
              title: "Phone Number",
              prefixIcon: Icon(Icons.phone, color: Colors.white,),
              textColor: Colors.white,
              borderColor:  Colors.white24,
              controller: TextEditingController(),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please enter your phone number";
                }
                return null;
              },
            ),
            SizedBox(height: 14),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () {},
                child: Text(
                  "Reset Password",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            Spacer(),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                "Delete Account",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 14),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
                backgroundColor: ColorPallete.yellowColor,
                foregroundColor: Colors.black,
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Text(
                "Update Data",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 22),
          ],
        ),
      ),
    );
  }
}
