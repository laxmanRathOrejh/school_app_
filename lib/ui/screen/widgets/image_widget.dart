import 'package:flutter/material.dart';
import 'package:webperp_/ui/screen/select_role_scree.dart';
// ignore: depend_on_referenced_packages

class TopImage extends StatelessWidget {
  final String imagePath;

  const TopImage({
    super.key,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(children: [
      SizedBox(
        height: screenHeight * 0.550,
        width: double.infinity,
        child: ClipRRect(
          borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(18),
              bottomRight: Radius.circular(15)),
          child: Image.asset(
            imagePath,
            fit: BoxFit.cover,
          ),
        ),
      ),
      Positioned(
        top: 40,
        right: 10,
        child: SizedBox(
          height: 30,
          child: InkWell(
            onTap: () {
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const SelectRoleScree()));
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 13), //
              decoration: BoxDecoration(
                color: const Color(0xFFFEFDFD),
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Skip",
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.w600),
                  ),
                  Icon(
                    Icons.navigate_next_rounded,
                    size: 18,
                    color: Colors.black,
                    weight: 600,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ]);
  }
}
