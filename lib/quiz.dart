import 'package:flutter/material.dart';
import 'package:quiz_app/data/dummy_questions.dart';
import 'package:quiz_app/gradient_container.dart';
import 'package:quiz_app/questionscreen.dart';
import 'package:quiz_app/result_screen.dart';

class Quiz extends StatefulWidget {

  const Quiz({super.key});

    @override
  State<Quiz> createState(){
    return _QuizState();
  }

}


class _QuizState extends State<Quiz>
{
    List<String> selectedAnswer=[];
  var activeScreen='start-screen';

  // @override
  // void initState() {
  //   activeScreen=GradientContainer(switchScreen);
  //   super.initState();
  // }

  void switchScreen(){
    setState(() {
       selectedAnswer = [];
      activeScreen='questions-screen';
    });
  }

  void chooseAnswer(String answer){
    selectedAnswer.add(answer);
    if(selectedAnswer.length==questions.length){
      setState(() {
        activeScreen='results-screen';
      });
      
    }
  }
  void restartQuiz()
  {
    
    setState(() {
      selectedAnswer=[];
      activeScreen='questions-screen';
    });
  }
  @override
  Widget build(BuildContext context) {
   var  screenWidget=activeScreen=='start-screen'?GradientContainer(switchScreen): QuestionsScreen(onSelectedAnswer: chooseAnswer,);
   
   if(activeScreen=='results-screen'){
      screenWidget=ResultScreen(chosenAnswers: selectedAnswer,onRestart:restartQuiz);
   }

    return  MaterialApp(
        home: Scaffold(
         backgroundColor: const Color.fromARGB(255, 179, 72, 240),
          body:screenWidget ,
              ),
  );
  }
}