import 'package:flutter/material.dart';
import 'package:quiz_app/styledtext.dart';
class GradientContainer extends StatelessWidget{
  const GradientContainer(this.startQuiz ,{super.key});
final void Function() startQuiz;
  @override
  Widget build( context) {
   return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color.fromARGB(255, 40, 10, 92),
                  const Color.fromARGB(255, 104, 58, 184),
                ],
                ),
                ),
            child: Center(
              child: Styledtext('Learn Flutter the Fun way',startQuiz),
                ),
          );
  }
}
