import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:esl_comprehension/pages/help.dart';




class ReadStory extends StatefulWidget {
  final String storyID;
  ReadStory({required this.storyID});

  @override
  State<ReadStory> createState() => _ReadStoryState();
}

class _ReadStoryState extends State<ReadStory> {

  Future<String> fetchStory() async {
    String text = "";

    DocumentSnapshot<Map<String, dynamic>> snapshot =
      await FirebaseFirestore.instance.collection('stories').doc(widget.storyID).get();

      text = snapshot['text'];

    return text;
  }

  String storyText = "";

 

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchStory().then((story) {
      setState(() {
        storyText = story;
      });
    });
  }

  FlutterTts flutterTts = FlutterTts();
  bool isPlaying = false;

  speak(String text) async {
    setState(() {
      isPlaying = true;
    });

    await flutterTts.setLanguage("en-US");
    await flutterTts.setPitch(0.8);
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.speak(text);
    

    setState(() {
      isPlaying = false;
    });
  }

  pause() async {
    await flutterTts.pause();
  }

  stop() async {
    await flutterTts.stop(); // Stop the speech synthesis
    
    setState(() {
      isPlaying = false; // Set isPlaying to false when stopped
    });
  }
  
    
  @override
  Widget build(BuildContext context) {
    return  Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: 100,
          width: 5,
        ),
        InkWell(
          onTap: () {
            speak(storyText);
          },
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(
                color: Color(0xffE29D36),
                width: 3.0,
              ),
            ),
            child: CircleAvatar(
              backgroundColor: Colors.transparent,
              child: Icon(
                Icons.play_arrow,
                size: 30,
                color: Colors.black,
              ),
            ),
          ),
        ),
        SizedBox(
          width: 25,
        ),
        
        InkWell(
          onTap: () {
            pause();
          },
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(
                color: Color(0xffE29D36),
                width: 3.0,
              ),
            ),
            child: CircleAvatar(
              backgroundColor: Colors.transparent,
              child: Icon(
                Icons.pause,
                size: 30,
                color: Colors.black,
              ),
            ),
          ),
        ),

        SizedBox(
          width: 25,
        ),

        InkWell(
          onTap: () {
            stop();
          },
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(
                color: Color(0xffE29D36),
                width: 3.0,
              ),
            ),
            child: CircleAvatar(
              backgroundColor: Colors.transparent,
              child: Icon(
                Icons.replay,
                size: 30,
                color: Colors.black,
              ),
            ),
          ),
        ),

        SizedBox(
          width: 25,
        ),

        InkWell(
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => Help()
            ));
          },
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(
                color: Color(0xffE29D36),
                width: 3.0,
              ),
            ),
            child: CircleAvatar(
              backgroundColor: Colors.transparent,
              child: Icon(
                Icons.question_mark,
                size: 30,
                color: Colors.black,
              ),
            ),
          ),
        ),
      ],
    );
  }

  
  
}