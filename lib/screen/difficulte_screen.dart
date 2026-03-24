import 'package:flutter/material.dart';
import 'package:quiz_app/screen/quiz_screen.dart';
import 'package:quiz_app/screen/score_screen.dart';

class DifficultyScreen extends StatefulWidget {
 const DifficultyScreen({super.key});

 @override
 State<DifficultyScreen> createState() => _DifficultyScreenState();
}

class _DifficultyScreenState extends State<DifficultyScreen> {
 
 String? selectedLevel;

 @override
  Widget build(BuildContext context) {
   return Scaffold(
      backgroundColor: Colors.black,
    body: Container(
      width: double.infinity,
      decoration: const BoxDecoration(
       gradient: LinearGradient(
         begin: Alignment.topLeft,
         end: Alignment.bottomRight,
         colors:[Color.fromARGB(255, 88, 3, 3), Colors.black],
       ),
      ),
      child: SafeArea( 
      child: Column(
         children: [

Padding(
  padding: const EdgeInsets.all(20.0),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      
      GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white10,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.white12),
          ),
          child: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
        ),
      ),
      
      
      GestureDetector(
        
        onTap: () {
          Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ScoreScreen()),
      );
           },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFFFFD700).withOpacity(0.1),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: const Color(0xFFFFD700).withOpacity(0.3)),
          ),
          child: const Row(
            children: [
              Icon(Icons.emoji_events, color: Color(0xFFFFD700), size: 20),
              SizedBox(width: 8),
              Text(
                "SCORES",
                style: TextStyle(color: Color(0xFFFFD700), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    ],
  ),
),

          const Spacer(), 

        
         const Text(
            'NIVEAU DE DIFFICULTÉ',
            style: TextStyle(
             color: Color(0xFFFFD700),
              fontSize: 24,
              letterSpacing: 2.0,
              fontWeight: FontWeight.bold,
            ),
           ),
           const SizedBox(height: 10),
           const Text(
            'Sélectionnez un mode de jeu',
            style: TextStyle(color: Colors.white38, fontSize: 14),
           ),
          
           const SizedBox(height: 50),
           
           
           Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              children: [
               _buildDifficultyButton('FACILE'),
               const SizedBox(height: 20),
               _buildDifficultyButton('MOYEN'),
               const SizedBox(height: 20),
               _buildDifficultyButton('DIFFICILE'),
             ],
            ),
           ),
        
            const SizedBox(height: 50),

  
             AnimatedOpacity(
             opacity: selectedLevel != null ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 300),
              child: ElevatedButton(
               onPressed: selectedLevel != null 
                 ? () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(

                       builder: (context) => QuizScreen(chosenLevel: selectedLevel!),
                         ),
                        );
                     }
                    : null, 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 5, 243, 88), 
                    padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    elevation: 5,
                 ),
                  child: const Text(
                   'VALIDER', 
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 2)
                  ),
                ),
              ),

               const Spacer(flex: 2), 
             ],
         ),
       ),
     ),
   );
  }


  Widget _buildDifficultyButton(String label) {
   bool isSelected = selectedLevel == label;

   return SizedBox(
     width: double.infinity,
     height: 60,
     child: OutlinedButton(
       onPressed: () {
         setState(() {
          selectedLevel = label;
         });
       },
       style: OutlinedButton.styleFrom(
         backgroundColor: isSelected ? const Color(0xFFFFD700).withOpacity(0.1) : Colors.transparent,
         side: BorderSide(
          color: isSelected ? const Color(0xFFFFD700) : Colors.white10, 
          width: 2
         ),
         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
       ),
       child: Row(
         mainAxisAlignment: MainAxisAlignment.spaceBetween,
         children: [
          Text(
            label,
            style: TextStyle(
             color: isSelected ? Colors.white : Colors.white60,
             fontSize: 18,
             fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          if (isSelected) 
            const Icon(Icons.check_circle, color: Color(0xFFFFD700), size: 20),
         ],
       ),
     ),
   );
  }
}