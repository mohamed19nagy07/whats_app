import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

final List<String> filters = [
  "All",
  "Unread",
  "Groups",
  "Friends",
  "College",
  "Family",
  "Community",
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 7, 121, 11),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "WhatsApp",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.search, size: 25, color: Colors.white),
                  SizedBox(width: 5),
                  Icon(Icons.more_vert_rounded, size: 24, color: Colors.white),
                ],
              ),
            ],
          ),
        ),
        body: Column(
          children: [
            SizedBox(
              height: 60,
              width: double.infinity,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: filters.length,
                itemBuilder: (context, index) {
                  int selected = 0;
                  return Padding(
                    padding: EdgeInsets.symmetric(vertical: 5),
                    child: Container(
                      margin: EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                      padding: EdgeInsets.symmetric(horizontal: 15),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color:(index == 0)? const Color.fromARGB(100, 152, 199, 153) : Color.fromARGB(255, 226, 226, 226),
                      ),
                      child: Text(
                        filters[index],
                        style: TextStyle(color:(index == 0)? const Color.fromARGB(255, 78, 142, 6): Colors.black),
                      ),
                    ),
                  );
                },
              ),
            ),
            Expanded( 
              child: Stack( children: [
                ListView.builder(
                itemCount: 10,
                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    margin: EdgeInsets.only(bottom : 10),
                    height: 60,
                    child: Row( 
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(children: [
                        CircleAvatar(
                          child: Icon(Icons.person , color: Colors.white),
                          backgroundColor: const Color.fromARGB(255, 205, 198, 198),
                        ),
                        SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Mohamed Nagy", style: TextStyle(fontWeight: FontWeight.bold)),
                            SizedBox(height: 3),
                            Text("السلام عليكم ازيك ي هندسة؟"),
                          ],
                        ),
                        ],),
                        Text("10:30 PM"),
                      ],
                    ),
                  );
                },
              ),
              Positioned(
                bottom: 40,
                right: 20,
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color.fromARGB(255, 7, 121, 11),
                  ),
                  child: Icon(Icons.message_rounded , color: Colors.white, size: 30)
                )

              )
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
