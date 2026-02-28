import 'package:flutter/material.dart';
import 'package:quiz_app/screen/difficulte_screen.dart';
import 'package:quiz_app/screen/quiz_screen.dart'; // Pour la navigation

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // On retire l'AppBar pour un look plein écran comme sur l'image
      backgroundColor: Colors.black, // Fond noir global
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        // Le dégradé subtil en arrière-plan (du rouge très sombre au noir)
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1A0101), // Rouge très sombre en haut (image_7.png)
              Colors.black,       // Noir en bas (image_7.png)
            ],
            stops: [0.0, 0.4], // Le dégradé s'estompe rapidement vers le noir
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Spacer(flex: 2), // Pousse le contenu vers le centre

            // --- L'ICÔNE D'ÉTOILE DANS LE CERCLE ---
            Container(
              padding: const EdgeInsets.all(5.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFFFFD700), // Or/Jaune doré (image_7.png)
                  width: 3.0,
                ),
              ),
              child: const Icon(
                Icons.star_rounded,
                size: 90.0,
                color: Color(0xFFFFD700), // Or/Jaune doré (image_7.png)
              ),
            ),
            
            const SizedBox(height: 50.0),

            // --- LE TITRE PRINCIPAL ---
            RichText(
              textAlign: TextAlign.center,
              text: const TextSpan(
                style: TextStyle(height: 1.2), // Espacement des lignes
                children: [
                  TextSpan(
                    text: 'Quiz\n', // Texte 'Quiz'
                    style: TextStyle(
                      fontFamily: 'Serif', // Utiliser une police Serif si disponible
                      color: Colors.white, // Blanc (image_7.png)
                      fontSize: 50.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(
                    text: 'Révolution', // Texte 'Révolution'
                    style: TextStyle(
                      fontFamily: 'Serif', 
                      color: Color(0xFFFFD700), // Or/Jaune doré (image_7.png)
                      fontSize: 50.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20.0),

            // --- LE SOUS-TITRE (Populaire et Progressiste) ---
            const Text(
              'P O P U L A I R E   E T   P R O G R E S S I S T E', // Espacement manuel pour correspondre à l'image_7.png
              style: TextStyle(
                color: Colors.white38, // Blanc très transparent (image_7.png)
                fontSize: 13.0,
                fontWeight: FontWeight.w400,
                letterSpacing: 2.0, // Espacement des lettres
              ),
              textAlign: TextAlign.center,
            ),

            const Spacer(flex: 3), // Pousse le texte de description vers le bas

            // --- LA DESCRIPTION TEXTUELLE ---
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.0),
              child: Text(
                'Évaluez vos connaissances sur les idéaux, valeurs et principes de la Révolution Populaire du Burkina Faso sous Thomas Sankara.',
                style: TextStyle(
                  color: Colors.white70, // Blanc semi-transparent (image_7.png)
                  fontSize: 18.0,
                  height: 1.5, // Espacement des lignes plus important pour la lisibilité (image_7.png)
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const Spacer(flex: 1), // Espace avant le bouton

            // --- LE BOUTON COMMENCER (Ajouté pour la fonctionnalité) ---
            SizedBox(
              width: double.infinity,
              height: 60.0,
              child: ElevatedButton(
                onPressed: () {
                  // Navigation vers la page du Quiz
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const DifficultyScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFD700), // Fond Jaune doré (image_7.png)
                  foregroundColor: Colors.black, // Texte Noir (image_7.png)
                  elevation: 5.0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.0), // Bords très arrondis (image_7.png)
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

            const SizedBox(height: 40.0), // Espace en bas de l'écran
          ],
        ),
      ),
    );
  }
}