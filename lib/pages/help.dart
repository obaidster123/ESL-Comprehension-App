import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

import 'package:translator/translator.dart';

class Help extends StatefulWidget {
  @override
  State<Help> createState() => _HelpState();
}

class _HelpState extends State<Help> {
  FlutterTts flutterTts = FlutterTts();

  TextEditingController textEditingController = TextEditingController();

  String translated = 'Español';

  GoogleTranslator translate = GoogleTranslator();

  @override
  Widget build(BuildContext context) {
    speak(String text) async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setPitch(0.8);
    await flutterTts.speak(text);
  }
    return Scaffold(
      //backgroundColor: Color(0xFF36AEF0),
      appBar: AppBar(
        title: Text(
          'Help',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold
          ),
        ),
      ),
      body: Column(
        children: <Widget>[
          SizedBox(
            height:75,
          ),
          Container(
            alignment: Alignment.center,
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                children: <Widget>[
                  TextFormField(
                    controller: textEditingController,
                    decoration: InputDecoration(
                      labelText: 'Listen to Text',
                      labelStyle: TextStyle(
                        fontSize: 24.0,
                        fontWeight: FontWeight.bold
                      ), // Change label text color
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xffE29D36)), // Change border color
                      ),
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => speak(textEditingController.text), 
                    style: ElevatedButton.styleFrom(primary: const Color(0xffE29D36)),
                    child: Icon(Icons.volume_up),
                  )
                ],
              ),
            ),
          ),

          Container(
            alignment: Alignment.center,
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                children: <Widget>[
                  const Text('English (US)'),
                  const SizedBox(height: 8),
                  TextFormField(
                    style: const TextStyle(
                      fontSize: 24.0,
                      fontWeight: FontWeight.bold
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Enter Text',
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xffE29D36)), // Change border color
                      ),
                    ),
                    onChanged: (text) async {
                      final translation = await text.translate(
                        from: 'auto',
                        to: 'es',
                      );

                      setState(() {
                        translated = translation.text;
                      });
                    }
                    
                    
                  ),
                  const Divider(height: 32),
                  const SizedBox(height: 8),
                  Text(
                    translated,
                    style: const TextStyle(
                      fontSize: 24.0,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                ],
              ),
            ),
          ),
        ],

        
      ),
    );
  }
}