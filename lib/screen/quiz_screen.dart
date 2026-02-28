import 'package:flutter/material.dart';
import 'dart:async';
import 'package:quiz_app/models/questions.dart';
import 'package:quiz_app/screen/resultat_screen.dart';
import 'package:quiz_app/widgets/answer_card.dart';
import 'package:quiz_app/widgets/next_button.dart';

class QuizScreen extends StatefulWidget {
  final String chosenLevel;
  const QuizScreen({super.key, required this.chosenLevel});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int? selectedAnswerIndex;
  int questionIndex = 0;
  int score = 0;
  Timer? _timer;
  int _secondsLeft = 15;
  late List<Question> currentQuestions;

  @override
  void initState() {
    super.initState();
    // Mélange des questions pour ce niveau précis
    currentQuestions = List.from(questionsParNiveau[widget.chosenLevel] ?? [])
      ..shuffle(); 
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    setState(() => _secondsLeft = 15);
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsLeft > 0) {
        setState(() => _secondsLeft--);
      } else {
        _timer?.cancel();
        _handleTimeOut();
      }
    });
  }

  void _handleTimeOut() {
    if (selectedAnswerIndex == null) {
      goToNextQuestion();
    }
  }

  void pickAnswer(int value) {
    if (selectedAnswerIndex != null) return;
    _timer?.cancel();
    setState(() {
      selectedAnswerIndex = value;
      if (selectedAnswerIndex == currentQuestions[questionIndex].correctAnswerIndex) {
        score++;
      }
    });
  }

  void goToNextQuestion() {
    if (questionIndex < currentQuestions.length - 1) {
      setState(() {
        questionIndex++;
        selectedAnswerIndex = null;
      });
      _startTimer();
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => ResultatScreen(
            score: score, 
            total: currentQuestions.length,
            levelName: widget.chosenLevel,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = currentQuestions[questionIndex];
    double progress = (questionIndex + 1) / currentQuestions.length;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(15)),
                      child: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
                    ),
                  ),
                  Text(widget.chosenLevel, style: const TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold)),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(height: 50, width: 50, child: CircularProgressIndicator(
                        value: _secondsLeft / 15, strokeWidth: 4, 
                        color: _secondsLeft <= 5 ? Colors.red : const Color(0xFFFFD700),
                        backgroundColor: Colors.white10,
                      )),
                      Text('$_secondsLeft', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 30),
              LinearProgressIndicator(value: progress, minHeight: 6, backgroundColor: Colors.white10, color: const Color(0xFFFFD700)),
              const SizedBox(height: 40),
              Text(question.question, style: const TextStyle(color: Colors.white, fontSize: 20), textAlign: TextAlign.center),
              const SizedBox(height: 30),
              Expanded(
                child: ListView.builder(
                  itemCount: question.options.length,
                  itemBuilder: (context, index) => GestureDetector(
                    onTap: () => pickAnswer(index),
                    child: AnswerCard(
                      currentIndex: index,
                      question: question.options[index],
                      isSelected: selectedAnswerIndex == index,
                      selectedAnswerIndex: selectedAnswerIndex,
                      correctAnswerIndex: question.correctAnswerIndex,
                    ),
                  ),
                ),
              ),
              NextButton(
                onPressed: selectedAnswerIndex != null ? goToNextQuestion : null,
                label: questionIndex == currentQuestions.length - 1 ? 'Terminer' : 'Suivant',
              ),
            ],
          ),
        ),
      ),
    );
  }
}