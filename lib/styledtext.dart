import 'package:flutter/material.dart';

class Styledtext extends StatelessWidget{
  const Styledtext(this.text,this.startQuiz,{super.key});
final String text;

final void Function() startQuiz;
  @override
  Widget build( context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/images/quiz-logo.png',
          width: 200,
          color: const Color.fromARGB(153, 255, 255, 255),
          ),
        const SizedBox(height: 20,),
        Text(
                    text,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: startQuiz,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white
                        ),
                        icon: const Icon(Icons.arrow_right_alt),
                       label: const Text(
                        'start quiz'
                        )
                        )
      ],
    );
  }
}