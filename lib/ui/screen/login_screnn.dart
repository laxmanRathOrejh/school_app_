import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webperp_/ui/screen/verification_screen.dart';
import 'package:webperp_/ui/screen/widgets/login_button_widgets.dart';

class LoginScrenn extends StatelessWidget {
  LoginScrenn({super.key});
  final TextEditingController scholorContro = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          shadowColor: const Color(0xFFF8F8F8),
          backgroundColor: const Color(0xFFFBFBFB),
          elevation: 2,
          leadingWidth: 45,
          scrolledUnderElevation: 0,
          leading: Padding(
            padding: const EdgeInsets.only(left: 10),
            child: CircleAvatar(
                backgroundColor: const Color(0xFFECECEC),
                radius: 15,
                child: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 15,
                    ))),
          ),
        ),
        body: SingleChildScrollView(
          child: SafeArea(
              child: Form(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                    const  SizedBox(
                        height: 50,
                      ),
                      SizedBox(
                        height: 200,
                        child: Image.asset(
                          "assets/image/Products.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "Log in",
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.urbanist(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                 const Text(
                    "Acess your dashboard by logging in",
                    style: TextStyle(fontSize: 12, color: Color(0xFFA8A8A8)),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  const Text(
                    "Scholor No.",
                    style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
                  ),
                  const SizedBox(
                    height: 10.0,
                  ),
                  TextFormField(
                    keyboardType: const TextInputType.numberWithOptions(),
                    controller: scholorContro,
                    textAlign: TextAlign.left,
                    decoration: const InputDecoration(
                        contentPadding: EdgeInsets.only(top: 10, left: 15),
                        border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(10)))),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(1.0),
                    child: LoginButton(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      const VerificationScreen()));
                        },
                        text: "Login"),
                  )
                ],
              ),
            ),
          )),
        ));
  }
}
