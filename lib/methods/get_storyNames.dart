import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esl_comprehension/pages/selected_story.dart';
import 'package:flutter/material.dart';



//this is the widget that returns a button with the story's name.
//it will recieve a doc id telling it specifically which story to display.
//before displaying, it will make sure that the story's level matches the level that the user selected

class GetStoryName extends StatelessWidget {
  //id of the doc that we want to access within the db
  final String storyID;
  //the level that the user selected. This will be used to make sure
  //that only the stories within the level are displayed
  final int level;
  
  //constructor
  GetStoryName({required this.storyID, required this.level});
  //GetStoryName({required this.storyID});

  @override
  Widget build(BuildContext context) {

    //obtaining the stories collection from firestore
    CollectionReference stories = FirebaseFirestore.instance.collection('stories');
    
    return FutureBuilder<DocumentSnapshot>(
      future: stories.doc(storyID).get(),
      builder: ((context, snapshot) {
      if(snapshot.connectionState == ConnectionState.done) {
        //we want the data of the doc to be in the form of this map
        Map<String, dynamic> data = snapshot.data!.data() as Map<String, dynamic>;
        
        //making sure that the level of the story is equal to the level that
        //the user selected
        if(data['level'].toString() == level.toString()) {
          return Column(
            children: <Widget>[
              SizedBox(
              height: 50,
              width: 275,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => SelectedStory(storyName: data['title'].toString(), storyID: storyID,)
                ));
                },
                style: ElevatedButton.styleFrom(primary: const Color(0xffE29D36)),
                child: Text(
                  '${data['title']}',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                ),
              ),
              ),
              SizedBox(
                height: 20,
              ),
            ],
          );
        } else {
          //if level of story isn't equal to level that the user selected, return this
          return Container(
            height: 0,
            width: 0,
          );
        }
      }
      //what will be displayed as data is being fetched from db
      return Text('');
    }));
  }
}