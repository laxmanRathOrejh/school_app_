import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:webperp_/ui/screen/widgets/appbar_back_button_widget.dart';
import 'package:webperp_/ui/screen/widgets/student_infmo_widget.dart';

class ParentScreen extends StatelessWidget {
  const ParentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWithBackWidget(titleText: "Parent"),

      body: Container(
        color: Color(0xffeeeeee),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Parent Detail",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: Color(0xffffffff),
                        ),
                        child: Column(
                          children: [
                            SizedBox(height: 14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                CircleAvatar(
                                  radius: 50,
                                  backgroundImage: AssetImage(
                                    "assets/image/kaluram.jpg",
                                  ),
                                  backgroundColor: Color(0xffffffff),
                                ),
                              ],
                            ),
                            SizedBox(height: 15),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,

                              children: [
                                Text(
                                  "Kalu Ram",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: StudentInfmoWidget(
                                firstText: "Father's Name",
                                lastText: "Kushla Ram",
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 8, right: 8),
                              child: DottedLine(
                                direction: Axis.horizontal,
                                lineLength: double.infinity,
                                lineThickness: 2.0,
                                dashColor: Color(0xffececec),
                                dashRadius: 0.0,
                                dashGapLength: 2.0,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: StudentInfmoWidget(
                                firstText: "Mobil No :",
                                lastText: "+7014230480",
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 8, right: 8),
                              child: DottedLine(
                                direction: Axis.horizontal,
                                lineLength: double.infinity,
                                lineThickness: 2.0,
                                dashColor: Color(0xffececec),
                                dashRadius: 0.0,
                                dashGapLength: 2.0,
                              ),
                            ),

                            Padding(
                              padding: const EdgeInsets.only(
                                left: 8,
                                right: 8,
                                top: 8,
                                bottom: 8,
                              ),
                              child: StudentInfmoWidget(
                                firstText: "Phone no :",
                                lastText: "9073230349",
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 8, right: 8),
                              child: DottedLine(
                                direction: Axis.horizontal,
                                lineLength: double.infinity,
                                lineThickness: 2.0,
                                dashColor: Color(0xffececec),
                                dashRadius: 0.0,
                                dashGapLength: 2.0,
                              ),
                            ),

                            Padding(
                              padding: const EdgeInsets.only(
                                left: 8,
                                right: 8,
                                bottom: 8,
                                top: 8,
                              ),
                              child: StudentInfmoWidget(
                                firstText: "Occupation",
                                lastText: "Teacher",
                              ),
                            ),

                            Padding(
                              padding: const EdgeInsets.only(left: 8, right: 8),
                              child: DottedLine(
                                direction: Axis.horizontal,
                                lineLength: double.infinity,
                                lineThickness: 2.0,
                                dashColor: Color(0xffececec),
                                dashRadius: 0.0,
                                dashGapLength: 2.0,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: StudentInfmoWidget(
                                firstText: "Mother'Name",
                                lastText: "Dami Devi",
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(left: 8, right: 8),
                              child: DottedLine(
                                direction: Axis.horizontal,
                                lineLength: double.infinity,
                                lineThickness: 2.0,
                                dashColor: Color(0xffececec),
                                dashRadius: 0.0,
                                dashGapLength: 2.0,
                              ),
                            ),

                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: StudentInfmoWidget(
                                firstText: "Occupation",
                                lastText: "HouseWife",
                              ),
                            ),
                            SizedBox(height: 10),
                            Padding(
                              padding: const EdgeInsets.only(left: 8, right: 8),
                              child: DottedLine(
                                direction: Axis.horizontal,
                                lineLength: double.infinity,
                                lineThickness: 2.0,
                                dashColor: Color(0xffececec),
                                dashRadius: 0.0,
                                dashGapLength: 2.0,
                              ),
                            ),

                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: StudentInfmoWidget(
                                firstText: "Brother Name",
                                lastText: "Suraj",
                              ),
                            ),
                            SizedBox(height: 10),
                            Padding(
                              padding: const EdgeInsets.only(left: 8, right: 8),
                              child: DottedLine(
                                direction: Axis.horizontal,
                                lineLength: double.infinity,
                                lineThickness: 2.0,
                                dashColor: Color(0xffececec),
                                dashRadius: 0.0,
                                dashGapLength: 2.0,
                              ),
                            ),

                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: StudentInfmoWidget(
                                firstText: "Sister Name",
                                lastText: "Divyanshi",
                              ),
                            ),
                            SizedBox(height: 10),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Address Info",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        decoration: BoxDecoration(
                          color: Color(0xffffffff),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),
                          child: Row(
                            children: [
                              Text(
                                "95442 Civil Line Jaipur",
                                style: TextStyle(color: Color(0xffcecece)),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
