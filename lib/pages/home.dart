import 'package:flutter/material.dart';



//this is the home page of the app

class Home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF36AEF0),
      body: Column(
        //mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          
          SizedBox(
            height: 200,
          ),

    

          Center(
            child: CircleAvatar(
              backgroundImage: AssetImage('assets/tiger.jpg'),
              radius: 150.0,
            ),
          ),
          SizedBox(
            height: 50,
            width: 130,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/levels');
              },
              child: Text(
                'Let\'s Read!',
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