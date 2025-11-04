import 'package:esl_comprehension/pages/result.dart';
import 'package:flutter/material.dart';
import 'package:esl_comprehension/methods/question_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class Quiz extends StatefulWidget {
  
  final String storyName;

  Quiz({required this.storyName});

  @override
  State<Quiz> createState() => _QuizState();
}

class _QuizState extends State<Quiz> {


  Future<List<QuestionModel>> fetchQuestions() async {
    List<QuestionModel> questions = [];

    QuerySnapshot<Map<String, dynamic>> snapshot =
        await FirebaseFirestore.instance.collection(widget.storyName).get();

    snapshot.docs.forEach((doc) {
      String question = doc.data()['question'];
      Map<String, bool> answers = {
        doc.data()['option1']['answer']: doc.data()['option1']['validity'],
        doc.data()['option2']['answer']: doc.data()['option2']['validity'],
        doc.data()['option3']['answer']: doc.data()['option3']['validity'],
        doc.data()['option4']['answer']: doc.data()['option4']['validity'],
      };

      QuestionModel questionModel =
          QuestionModel(question: question, answers: answers);
      questions.add(questionModel);
    });

    return questions;
  }

  
  List<QuestionModel> quiz = [];

  
  

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchQuestions().then((questions) {
      setState(() {
        quiz = questions;
      });
      
    });
  }

  PageController? _controller = PageController(initialPage: 0);

  bool isPressed = false;
  Color correctAnswer = Colors.green;
  Color wrongAnswer = Colors.red;
  Color buttonColor = Colors.white;
  int score = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF36AEF0),
      appBar: AppBar(
        title: Text(
          'Quiz',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(18.0),
        child: PageView.builder(
          physics: const NeverScrollableScrollPhysics(),
          controller: _controller!,
          onPageChanged: (page) {
            setState(() {
              isPressed = false;
            });
          },
          itemCount: quiz.length,
          itemBuilder: (context, index) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: InkWell(
                    child: Container(
                      width: 70,
                      height: 70,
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
                        child: Text(
                          '${index + 1} / ${quiz.length}',
                          style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 23.0,
                          ),
                        ),
                      ),
                    ),
                  ),
                  // child: Text(
                  //   "Question ${index + 1} / ${quiz.length}",
                  //   style: const TextStyle(
                  //     color: Colors.white,
                  //     fontWeight: FontWeight.bold,
                  //     fontSize: 28.0,
                  //   ),
                  // ),
                ),
                SizedBox(
                  height: 10,
                ),
                const Divider(
                  color: Colors.white,
                  height: 8.0,
                  thickness: 1.0,
                ),
                const SizedBox(
                  height: 20.0,
                ),
                Text(
                  quiz[index].question,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28.0,
                    //added bold to the question ittself
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(
                  height: 35.0,
                ),
                for(int i = 0; i < quiz[index].answers.length; i++)
                  Container(
                    width: double.infinity,
                    margin: EdgeInsets.only(bottom: 18.0),
                    child: MaterialButton(
                      shape: StadiumBorder(),
                      color: isPressed 
                          ? quiz[index].answers.entries.toList()[i].value 
                              ? correctAnswer
                              : wrongAnswer
                            : buttonColor,
                      padding: EdgeInsets.symmetric(vertical: 18.0),
                      onPressed: isPressed
                          ? () {}
                          : () {
                        setState(() {
                          isPressed = true;
                        });
                        if(quiz[index].answers.entries.toList()[i].value) {
                          score += 1;
                        }
                      },
                      child: Center(
                        child: Text(
                          quiz[index].answers.keys.toList()[i],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black, 
                            fontSize: 18,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 50.0,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      ElevatedButton(
                        onPressed: isPressed 
                          ? index + 1 == quiz.length
                            ? () {
                              Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => ResultScreen(score: score, quizLength: quiz.length,)
                              ));
                            }
                            : () {
                          _controller!.nextPage(
                            duration: Duration(milliseconds: 75), 
                            curve: Curves.easeInExpo
                          );  
                        } : null,
                        style: ElevatedButton.styleFrom(primary: const Color(0xffE29D36)),
                        child: Text(
                          index + 1 == quiz.length
                            ? "See Result"
                            : "Next Question",
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}