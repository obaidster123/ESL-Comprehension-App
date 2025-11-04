import 'package:esl_comprehension/pages/quiz.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esl_comprehension/methods/get_storyText.dart';
import 'package:esl_comprehension/methods/read_story.dart';


class SelectedStory extends StatefulWidget {
  final String storyName;
  final String storyID;

  SelectedStory({required this.storyName, required this.storyID});

  @override
  State<SelectedStory> createState() => _SelectedStoryState();
}

class _SelectedStoryState extends State<SelectedStory> {
  @override
  Widget build(BuildContext context) {

    //obtaining specific story from collection from database
    CollectionReference story = FirebaseFirestore.instance.collection('stories');


    return Scaffold(
      backgroundColor: Color(0xFF36AEF0),
      appBar: AppBar(
        title: Text(
          '${widget.storyName}',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Column(
        children: <Widget>[
          GetStoryText(storyName: widget.storyName, storyID: widget.storyID),
          ReadStory(storyID: widget.storyID),
          const SizedBox(
            height: 35,
          ),
          Row(
            children: <Widget>[
              const SizedBox(
                height: 50,
                width: 135,
              ),
              SizedBox(
                height: 50,
                width: 130,
                child: ElevatedButton(
                  onPressed: () {
                     Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) => Quiz(storyName: widget.storyName,)
                    ));
                  },
                  child: Text(
                        'Quiz',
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
        ],
      ),
    );
  }
}