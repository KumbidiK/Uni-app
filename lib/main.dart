import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ChooseSubject(),
    );
  }
}

class ChooseSubject extends StatefulWidget {
  @override
  _ChooseSubjectState createState() => _ChooseSubjectState();
}

class _ChooseSubjectState extends State<ChooseSubject> {
  String selectedSubject = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200, // ✅ restored
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {},
        ),
        title: Text("Back"),
      ),
      body: Center(
        child: Container(
          width: 350, // ✅ important
          margin: EdgeInsets.only(top: 10),
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Choose Subject",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20),

                subjectCard(Icons.book, "Mathematics"),
                subjectCard(Icons.science, "Science"),
                subjectCard(Icons.account_balance, "History"),
                subjectCard(Icons.translate, "English"),
              ],
            ),
          ),
        ),
      ), // ✅ closes Center
    ); // ✅ closes Scaffold
  }

  // ✅ MUST be inside the class
  Widget subjectCard(IconData icon, String title) {
    bool isSelected = selectedSubject == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedSubject = title;
        });
      },
       child: SizedBox(
    width: double.infinity, // ⭐ MAKES ALL SAME WIDTH
    child: Container(
      margin: EdgeInsets.only(bottom: 20),
      padding: EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        border: Border.all(
          color: isSelected ? Colors.black : Colors.grey.shade300,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
        child: Column(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor:
                  isSelected ? Colors.black : Colors.grey.shade200,
              child: Icon(
                icon,
                size: 30,
                color: isSelected ? Colors.white : Colors.black,
              ),
            ),
            SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight:
                    isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
       ),
    ); // ✅ closes GestureDetector
  }
}
