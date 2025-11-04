import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:esl_comprehension/methods/get_storyNames.dart';


class Stories extends StatefulWidget {
  
  //will recieve a value indicating which level the user chose
  final int level;

  const Stories({
    Key? key,
    required this.level,
    
  }) :super(key: key);

  

  @override
  State<Stories> createState() => _StoriesState();
}

class _StoriesState extends State<Stories> {

  //stories
  List<String> storyIDs = [];
  

  Future getStoryIDs() async {
    await FirebaseFirestore.instance.collection('stories').get().then(
      (snapshot) => snapshot.docs.forEach((element) {
        storyIDs.add(element.reference.id); 
      })
    );
  }

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF36AEF0),
      appBar: AppBar(
        title: Text(
          'Level ${widget.level}',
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

          Container(
            width: 275,
            child: Expanded(
              child: FutureBuilder(
                future: getStoryIDs(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return CircularProgressIndicator(); // Display a loading indicator
                  } else if (snapshot.hasError) {
                    return Text('Error: ${snapshot.error}');
                  } else {
                    return ListView.separated(
                      //change the height back to 20
                      separatorBuilder: (context, index) => SizedBox(height: 0),
                      shrinkWrap: true,
                      itemCount: storyIDs.length,
                      itemBuilder: (context, index) {
                        return GetStoryName(level: widget.level, storyID:storyIDs[index]);
                      }
                    );
                  }
                }
              ),
            ),
          ),
        ],
      ),
    );
  }
}



