import 'package:flutter/material.dart';
class SocialMediaCard extends StatelessWidget {
  String ? imagePath;
  String label;
  SocialMediaCard ({super.key, this.imagePath, required this.label});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 70,
      child: Card(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              imagePath?? "assets/images/placeholader.png",
              height: 45,
              width:45,
            ),
            SizedBox(width: 10,),
            Text(label)
          ],
        ),

      ),
    );
  }
}
