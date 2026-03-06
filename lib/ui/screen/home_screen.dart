import 'package:flutter/material.dart';
import 'package:webperp_/ui/screen/select_role_scree.dart';
import 'package:webperp_/ui/screen/widgets/intro_screen_widget.dart';
import 'package:webperp_/ui/screen/widgets/next_button_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

List<Widget> sliderList = [
  IntroScreenWidget(
    imagePath: "assets/image/Rectangle.png",
    titleText: "Smarter School,Better \n Tomorrow",
    decsText:
        "Manage attendance, view timetables, receive alerts, and \ntrack academic performance - anytime, anywhere.",
  ),
  IntroScreenWidget(
    imagePath: "assets/image/Rectangle1.png",
    titleText: "Parents Stay informed,\n Always",
    decsText:
        "Everything is now just a tap away. Stay involved in your child education every step of the way.",
  ),

  IntroScreenWidget(
    imagePath: "assets/image/Rectangle2.png",
    titleText: "Empowering Every\nStudent's Journey",
    decsText:
        "Track assignments, monitor progress, and never miss important updates. With the ST. ANSELMS app, students stay focused and organized with tools designed to enhance learning and achievement.",
  ),
];

class _HomeScreenState extends State<HomeScreen> {
  final PageController _controller = PageController();
  int correntPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              itemCount: sliderList.length,
              controller: _controller,
              onPageChanged: (value) {
                setState(() {
                  correntPage = value;
                });
              },
              itemBuilder: (context, index) {
                return sliderList[index];
              },
            ),
          ),
          NextButton(
            onTap: () {
              if (correntPage == 2) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SelectRoleScree(),
                  ),
                );
              } else {
                _controller.nextPage(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeIn,
                );
              }
            },
            text: correntPage == 2 ? "Finish" : "Next",
          ),
        ],
      ),
    );
  }
}
