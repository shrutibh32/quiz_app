import 'package:flutter/material.dart';
import 'package:quiz_app/data/dummy_questions.dart';
import 'package:quiz_app/questions_summary.dart';
import 'package:google_fonts/google_fonts.dart';
class ResultScreen extends StatelessWidget
{
  const ResultScreen({super.key,required this.chosenAnswers, required this.onRestart});

  final List<String> chosenAnswers;
final void Function() onRestart;
List<Map<String,Object>> getSummary(){
  final List<Map<String,Object>> summary=[];

        for(var i=0;i<chosenAnswers.length;i++){
            summary.add({
              'question_index':i,
              'question':questions[i].text,
              'correct_answer':questions[i].answers[0],
              'user_answer':chosenAnswers[i],
              });
        }
  return summary;
}

  @override
  Widget build(BuildContext context) {
    final summaryData=getSummary();
    final numtotalquestions=questions.length;
    final numcorrectanswers=summaryData.where((data){
      return data['user_answer']==data['correct_answer'];
    }).length;

    return SizedBox(
    width: double.infinity,
    
     child: Container(
      
      margin: const EdgeInsets.all(40),
       child: Column(
     mainAxisAlignment: MainAxisAlignment.center,
        children: [
            Text(
              'You have answered $numcorrectanswers out of $numtotalquestions questions correctly!',
                    style: GoogleFonts.lato(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    
                  ),
                  textAlign: TextAlign.center,
            ),
            SizedBox(height: 30,),
            QuestionsSummary(summaryData),
             SizedBox(height: 30,),
             TextButton.icon(
              onPressed: onRestart,
              style: TextButton.styleFrom(
                foregroundColor: Colors.white,
              ),
              icon:const Icon(Icons.refresh),
               label: Text('Restart quiz!'),
               )

        ],
       ),
       ),
    );

  }
}