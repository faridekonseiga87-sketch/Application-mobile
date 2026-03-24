import 'package:flutter/material.dart';

class AnswerCard extends StatelessWidget {
  const AnswerCard({
    super.key,
    required this.question,
    required this.isSelected,
    required this.currentIndex,
    required this.correctAnswerIndex,
    required this.selectedAnswerIndex,
  });

  final String question;
  final bool isSelected;
  final int? correctAnswerIndex;
  final int? selectedAnswerIndex;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {

    bool isCorrectAnswer = currentIndex == correctAnswerIndex;
    bool isWrongAnswer = !isCorrectAnswer && isSelected;
    bool hasAnswered = selectedAnswerIndex != null;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: const Color.fromARGB(59, 137, 132, 132),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            width: 2,
            
            color: hasAnswered
                ? isCorrectAnswer
                    ? const Color.fromARGB(255, 94, 193, 94) 
                    : isWrongAnswer
                        ? Colors.red 
                        : Colors.white24 
                : Colors.white, 
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                question,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
            ),
            
            if (hasAnswered)
              if (isCorrectAnswer)
                buildCorrection()
              else if (isWrongAnswer)
                buildWrongIcon(),
          ],
        ),
      ),
    );
  }
}


Widget buildCorrection() => const CircleAvatar(
      radius: 15,
      backgroundColor: Colors.green,
      child: Icon(
        Icons.check,
        color: Colors.white,
        size: 20,
      ),
    );

Widget buildWrongIcon() => const CircleAvatar(
      radius: 15,
      backgroundColor: Colors.red,
      child: Icon(
        Icons.close,
        color: Colors.white,
        size: 20,
      ),
    );