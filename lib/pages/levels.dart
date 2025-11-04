import 'package:esl_comprehension/pages/stories_list.dart';
import 'package:flutter/material.dart';

//This widget displays the levels that the user could select from.

class Levels extends StatelessWidget {
 
 int level = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF36AEF0),
      appBar: AppBar(
        title: Text(
          'Reading Level',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold
          ),
        ),
      ),
      body: Column(
        children: <Widget>[
          Center(
            child: CircleAvatar(
              backgroundImage: AssetImage('assets/tiger.jpg'),
              radius: 125.0,
            ),
          ),
          SizedBox(
            height: 50,
            width: 130,
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => Stories(level: 1)
                ));
              },
              child: Text(
                'Level 1',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(primary: const Color(0xffE29D36)),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          SizedBox(
            height: 50,
            width: 130,
            child: ElevatedButton(
              onPressed: () {
                //will pass the users level to the next page
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => Stories(level: 2)
                ));
              },
              child: Text(
                'Level 2',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(primary: const Color(0xffE29D36)),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          SizedBox(
            height: 50,
            width: 130,
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => Stories(level: 3)
                ));
              },
              child: Text(
                'Level 3',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(primary: const Color(0xffE29D36)),
            ),
          ),
        ],
      ),
    );
  }
}