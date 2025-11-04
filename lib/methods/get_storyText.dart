import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class GetStoryText extends StatefulWidget {
  final String storyName;
  final String storyID;

  GetStoryText({required this.storyName, required this.storyID});

  @override
  State<GetStoryText> createState() => _GetStoryTextState();
}

class _GetStoryTextState extends State<GetStoryText> {
  @override
  Widget build(BuildContext context) {

    CollectionReference story = FirebaseFirestore.instance.collection('stories');

    return FutureBuilder<DocumentSnapshot>(
      future: story.doc(widget.storyID).get(),
      builder: ((context, snapshot) {
        if(snapshot.connectionState == ConnectionState.done) {
           Map<String, dynamic> data = snapshot.data!.data() as Map<String, dynamic>;
           return Column(
             children: <Widget>[
              SizedBox(
                height: 75,
              ),
               Row(
                mainAxisAlignment: MainAxisAlignment.center,
                 children: <Widget>[
                   Container(
                    height: 400,
                    width: 350,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(
                        color: Color(0xffE29D36),
                        width: 5.0,
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Center(
                        child: SelectableText(
                          '${data['text']}',
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            
                          ),
                        ),
                      ),
                    ),
                   ),
                 ],
               ),
             ],
           );
        }
        return Text('');
      }
      )
    );
  }
}
