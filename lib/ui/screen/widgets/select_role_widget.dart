import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class RoleWidget1 extends StatelessWidget {
  final String selectRole1;
  final String textForTitle;
  final String image;
  const RoleWidget1(
      {super.key,
      required this.selectRole1,
      required this.textForTitle,
      required this.image});
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          border: selectRole1 == textForTitle
              ? Border.all(color: Colors.blue, width: 2)
              : Border.all(color: Colors.transparent, width: 2),
          color: Colors.white,
          borderRadius: BorderRadius.circular(11)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: SizedBox(
                  child: selectRole1 == textForTitle
                      ? Icon(
                          Icons.check_box,
                          color: Colors.blue[200],
                        )
                      : const SizedBox(height: 25),
                ),
              ),
            ],
          ),
          const SizedBox(
            width: 15,
          ),
          Text(
            textForTitle,
            style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 17),
          ),
          const SizedBox(
            width: 25,
          ),
          const Padding(
            padding: EdgeInsets.only(left: 4, right: 4, top: 5, bottom: 5),
            child: Text(
              "Connect Teach and Inspire",
              style: TextStyle(fontSize: 10),
              maxLines: 2,
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(
            height: 60,
            width: 60,
            child: CachedNetworkImage(
              imageUrl: image,
              fit: BoxFit.cover,
            ),
          )
        ],
      ),
    );
  }
}
