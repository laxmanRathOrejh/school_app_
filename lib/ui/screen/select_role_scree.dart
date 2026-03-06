import 'package:flutter/material.dart';
import 'package:webperp_/ui/screen/login_screnn.dart';
import 'package:webperp_/ui/screen/widgets/login_button_widgets.dart';
import 'package:webperp_/ui/screen/widgets/select_role_widget.dart';

class SelectRoleScree extends StatefulWidget {
  const SelectRoleScree({super.key});

  @override
  State<SelectRoleScree> createState() => _FirstscreenState();
}

class _FirstscreenState extends State<SelectRoleScree> {
  String role = "Student";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Padding(
              padding: EdgeInsets.only(left: 8),
              child: Text(
                "Select Role",
                style: TextStyle(fontWeight: FontWeight.w800, fontSize: 20),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Padding(
              padding: EdgeInsets.only(left: 8),
              child: Text(
                "Pick your role to continue",
                style: TextStyle(color: Color(0xFFA8A8A8)),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Container(
                decoration: BoxDecoration(
                  color: Colors.blue[100],
                  borderRadius: const BorderRadius.all(Radius.circular(12)),
                ),
                child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(children: [
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              role = "Teacher";
                            });
                          },
                          child: RoleWidget1(
                            selectRole1: role,
                            textForTitle: "Teacher",
                            image:
                                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSA7Q-_S78ECA7Hs0K6H1VJLNhrDXf81aRkRFZ9DZV3osfVEBvH",
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            setState(() {
                              role = "Student";
                            });
                          },
                          child: RoleWidget1(
                            selectRole1: role,
                            textForTitle: "Student",
                            image:
                                "https://static.vecteezy.com/system/resources/previews/067/051/098/non_2x/graduate-student-3d-illustration-png.png",
                          ),
                        ),
                      ),
                    ]))),
            const SizedBox(
              height: 20,
            ),
            LoginButton(
                text: "Next",
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => LoginScrenn()));
                })
          ],
        ),
      ),
    );
  }
}
