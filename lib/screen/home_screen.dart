import 'package:flutter/material.dart';
import 'package:quiz_app/screen/difficulte_screen.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      backgroundColor: Colors.black, 
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
       
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(255, 206, 91, 91),
              Color(0xFF009E49),      
            ],
            stops: [0.1, 0.4], 
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Spacer(flex: 2), 

           
            Container(
              padding: const EdgeInsets.all(5.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFFFFD700), 
                  width: 3.0,
                ),
              ),
              child: const Icon(
                Icons.star_rounded,
                size: 90.0,
                color: Color(0xFFFFD700),
              ),
            ),
            
            const SizedBox(height: 50.0),

            
            RichText(
              textAlign: TextAlign.center,
              text: const TextSpan(
                style: TextStyle(height: 1.2), 
                children: [
                  TextSpan(
                    text: 'Quiz\n',
                    style: TextStyle(
                      fontFamily: 'Serif', 
                      color: Colors.white, 
                      fontSize: 50.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(
                    text: 'Révolution', 
                    style: TextStyle(
                      fontFamily: 'Serif', 
                      color: Color(0xFFFFD700), 
                      fontSize: 50.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20.0),

           
            const Text(
              '    P O P U L A I R E  E T  P R O G R E S S I S T E',
              style: TextStyle(
                color: Colors.white70, 
                fontSize: 15.0,
                fontWeight: FontWeight.w400,
                letterSpacing: 2.0, 
              ),
              textAlign: TextAlign.center,
            ),

            const Spacer(flex: 3), 

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.0),
              child: Text(
                'Évaluez vos connaissances sur les idéaux, valeurs et principes de la Révolution Populaire du Burkina Faso sous Thomas Sankara.',
                style: TextStyle(
                  color: Colors.white70, 
                  fontSize: 18.0,
                  height: 1.5, 
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const Spacer(flex: 1), 

            
            SizedBox(
              width: double.infinity,
              height: 60.0,
              child: ElevatedButton(
                onPressed: () {
                 
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const DifficultyScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFD700), 
                  foregroundColor: Colors.black,
                  elevation: 5.0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.0), 
                  ),
                ),
                child: const Text(
                  'COMMENCER',
                  style: TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40.0), 
          ],
        ),
      ),
    );
  }
}