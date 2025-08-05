import 'package:flutter/material.dart';

class QuestionIdentifier  extends StatelessWidget{

const QuestionIdentifier(
  {super.key,
  required this.questionIndex,
  required this.isCorrectAnswer
  }
  );

  final int questionIndex;
   final bool isCorrectAnswer;

  

  
  @override
  Widget build(BuildContext context) {
    final questionNumber=questionIndex+1;
    return Container(
        width: 30,
        height: 30,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isCorrectAnswer ?
           Color.fromARGB(255, 9, 168, 152) :
           Color.fromARGB(255, 247, 88, 141),
           borderRadius: BorderRadius.circular(100),

        ),
        child: Text(
          questionNumber.toString(),
          style: TextStyle(
            fontWeight: FontWeight.bold,
            
          ),
        ),
    );
  }
}