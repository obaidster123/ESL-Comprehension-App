import 'package:esl_comprehension/pages/result.dart';
import 'package:flutter/material.dart';
import 'package:esl_comprehension/pages/home.dart';
import 'package:esl_comprehension/pages/levels.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:esl_comprehension/pages/stories_list.dart';
import 'package:esl_comprehension/pages/selected_story.dart';
import 'package:esl_comprehension/pages/quiz.dart';
import 'package:esl_comprehension/pages/result.dart';
import 'package:esl_comprehension/pages/help.dart';


//demo github new branch
void  main() async {
  
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    initialRoute: '/',
    routes: {
      '/': (context) => Home(),
      '/levels': (context) => Levels(),
      '/stories': (context) => Stories(level: 0),
      '/selectedStory': (context) => SelectedStory(storyName: "", storyID: "",),
      '/quiz': (context) => Quiz(storyName: "",),
      '/result':(context) => ResultScreen(score: 0, quizLength: 0,),
      '/help':(context) => Help(),
    },
  ));
}


//Color mainBlue = Color(0xFF36AEF0);
