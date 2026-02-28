import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:quiz_app/screen/quiz_screen.dart';
import 'package:quiz_app/screen/home_screen.dart';

class ResultatScreen extends StatelessWidget {
  const ResultatScreen({
    super.key, 
    required this.score, 
    required this.total,
    required this.levelName,
  });

  final int score;
  final int total;
  final String levelName;

  Future<Map<String, dynamic>> _handleHighScore() async {
    final prefs = await SharedPreferences.getInstance();
    String recordKey = 'high_score_$levelName'; 
    int highScore = prefs.getInt(recordKey) ?? 0;
    bool isNewRecord = false;

    if (score > highScore) {
      highScore = score;
      await prefs.setInt(recordKey, highScore);
      isNewRecord = true;
    }
    return {'record': highScore, 'isNew': isNewRecord};
  }

  @override
  Widget build(BuildContext context) {
    double ratio = score / total;
    String mention = ratio >= 0.8 ? "Excellent !" : ratio >= 0.5 ? "Très bien !" : "Continue !";

    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1A0101), Colors.black],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.star_rounded, size: 90, color: Color(0xFFFFD700)),
            Text(mention, style: const TextStyle(fontSize: 38, fontWeight: FontWeight.bold, color: Color(0xFFFFD700))),
            const SizedBox(height: 20),
            
            FutureBuilder<Map<String, dynamic>>(
              future: _handleHighScore(),
              builder: (context, snapshot) {
                int record = snapshot.data?['record'] ?? 0;
                bool isNew = snapshot.data?['isNew'] ?? false;
                return Column(
                  children: [
                    if (isNew) const Text("🔥 NOUVEAU RECORD !", style: TextStyle(color: Colors.orangeAccent, fontWeight: FontWeight.bold)),
                    Text("Record ($levelName) : $record / $total", style: const TextStyle(color: Colors.white54)),
                  ],
                );
              },
            ),

            const SizedBox(height: 40),

            Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  height: 200, width: 200,
                  child: CircularProgressIndicator(
                    value: ratio,
                    strokeWidth: 10,
                    color: Colors.greenAccent,
                    backgroundColor: Colors.white10,
                  ),
                ),
                Text('$score/$total', style: const TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: Colors.white)),
              ],
            ),
            
            const SizedBox(height: 60),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                children: [
                  _buildButton(context, "REJOUER", const Color(0xFFB71C1C), () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => QuizScreen(chosenLevel: levelName)));
                  }),
                  const SizedBox(height: 15),
                  _buildButton(context, "ACCUEIL", Colors.transparent, () {
                    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const HomeScreen()), (r) => false);
                  }, isOutlined: true),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildButton(BuildContext context, String label, Color color, VoidCallback onTap, {bool isOutlined = false}) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          side: isOutlined ? const BorderSide(color: Colors.white24) : null,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        child: Text(label, style: const TextStyle(color: Colors.white, letterSpacing: 2)),
      ),
    );
  }
}