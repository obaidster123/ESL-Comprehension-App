import 'package:flutter/material.dart';

class QuestionModel {
  final String question;
  final Map<String, bool> answers;

  QuestionModel({required this.question, required this.answers});
}