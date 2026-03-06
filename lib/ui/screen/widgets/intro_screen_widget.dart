import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webperp_/ui/screen/widgets/image_widget.dart';

class IntroScreenWidget extends StatelessWidget {
  final String imagePath;
  final String titleText;
  final String decsText;
  const IntroScreenWidget({
    super.key,
    required this.imagePath,
    required this.titleText,
    required this.decsText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TopImage(imagePath: imagePath),
        const SizedBox(height: 40),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text(
                  titleText,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Text(
                  decsText,
                  maxLines: 5,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.urbanist(fontSize: 15),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
