import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  List<Map<String, dynamic>> chatList = [
    {
      "id": 1,
      "time": "10:45",
      "message": "Good morning, Rohan. Why were you absent yesterday?",
      "fromUser": false,
    },
    {
      "id": 2,
      "time": "10:47",
      "message":
          "Good morning, maam. I had a fever, so I couldnt come to school.",
      "fromUser": true,
    },
    {
      "id": 3,
      "time": "10:48",

      "message": "I hope youre feeling better now?",
      "fromUser": false,
    },
    {
      "id": 4,
      "time": "10:49",

      "message": "Yes ma'am, I'm better today",
      "fromUser": true,
    },
    {
      "id": 5,
      "time": "10:50",
      "message":
          "That's good. Please make sure you complete the notes from yesterday's class",
      "fromUser": false,
    },
    {
      "id": 6,
      "time": "10:51",
      "message":
          "Yes ma'am. I'll take the notes from my friend and finish the homework.",
      "fromUser": true,
    },
    {
      "id": 7,
      "time": "10:52",
      "message": "Very good. Let me know if you have any doubts",
      "fromUser": false,
    },
    {
      "id": 8,
      "time": "10:53",
      "message": "Thank you, ma'am.",
      "fromUser": true,
    },
  ];
  TextEditingController messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffffffff),
      appBar: AppBar(
        centerTitle: true,
        title: Row(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundImage: AssetImage("assets/image/student.jpg"),
              backgroundColor: Color(0xffffffff),
            ),
            SizedBox(width: 10),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Neha",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                Text(
                  "Math Teacher",
                  style: TextStyle(color: Color(0xffa3a3a3), fontSize: 12),
                ),
              ],
            ),
          ],
        ),
        shadowColor: const Color(0xffffffff),
        backgroundColor: const Color(0xFFffffff),
        elevation: 0.1,
        leadingWidth: 45,
        scrolledUnderElevation: 0,
        leading: Padding(
          padding: const EdgeInsets.only(left: 15),
          child: CircleAvatar(
            backgroundColor: const Color(0xFFe3e3e3),
            radius: 10,
            child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Color(0xffc1c1c1),
                size: 15,
              ),
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          ListView.builder(
            padding: EdgeInsets.only(top: 30, bottom: 80),
            itemCount: chatList.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: 20,
                  right: chatList[index]["fromUser"] ? 10 : 50,
                  left: chatList[index]["fromUser"] ? 50 : 10,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  textBaseline: TextBaseline.alphabetic,
                  mainAxisAlignment: chatList[index]["fromUser"]
                      ? MainAxisAlignment.end
                      : MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Container(
                        constraints: BoxConstraints(minHeight: 50),
                        decoration: BoxDecoration(
                          color: chatList[index]["fromUser"]
                              ? Color(0xfff3f3f3)
                              : Color(0xFF337ce2),
                          borderRadius: BorderRadius.circular(10),
                        ),

                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(
                                chatList[index]["message"],
                                style: TextStyle(
                                  fontSize: 14,
                                  color: chatList[index]["fromUser"]
                                      ? Color(0xff000000)
                                      : Color(0xffffffff),
                                ),
                                maxLines: 3,
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,

                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                    bottom: 4,
                                    right: 10,
                                  ),
                                  child: Text(
                                    chatList[index]["time"],
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: chatList[index]["fromUser"]
                                          ? Color(0xff000000)
                                          : Color(0xFFF8F9FA),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),

          Positioned(
            bottom: 10,
            left: 0,
            right: 0,

            child: Padding(
              padding: const EdgeInsets.all(15),
              child: TextFormField(
                controller: messageController,
                minLines: 1,
                maxLines: 3,
                decoration: InputDecoration(
                  filled: true,
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xfff0f0f0)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xfff0f0f0)),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xfff0f0f0)),
                  ),

                  fillColor: Color(0xfff0f0f0),
                  hintText: "Message",
                  suffixIcon: IconButton(
                    onPressed: () {
                      messageController.clear();
                    },
                    icon: Icon(Icons.send, color: Color(0xFF337ce2)),
                  ),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
