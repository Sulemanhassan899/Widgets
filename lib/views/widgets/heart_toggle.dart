import 'package:bounce/bounce.dart';
import 'package:flutter/material.dart';
import 'package:widegts/generated/assets.dart';
import 'package:widegts/views/widgets/common_image_view_widget.dart';

class HeartToggle extends StatefulWidget {
  const HeartToggle({super.key});

  @override
  _HeartToggleState createState() => _HeartToggleState();
}

class _HeartToggleState extends State<HeartToggle> {
  bool isSecondImage = false;

  @override
  Widget build(BuildContext context) {
    return Bounce(
      child: GestureDetector(
        onDoubleTap: () {
          setState(() {
            print("Double tapped");
            isSecondImage = !isSecondImage;
          });
        },
        child: CommonImageView(
          imagePath:
              isSecondImage ? Assets.imagesBackSimple : Assets.imagesArrowBack,
          height: 52,
        ),
      ),
    );
  }
}
