import 'package:flutter/material.dart';
import '../services/score_service.dart';

class ScoreScreen extends StatefulWidget {
  const ScoreScreen({super.key});

  @override
  State<ScoreScreen> createState() => _ScoreScreenState();
}

class _ScoreScreenState extends State<ScoreScreen> {
  Map<String, int> scores = {"FACILE": 0, "MOYEN": 0, "DIFFICILE": 0};

  @override
  void initState() {
    super.initState();
    _loadScores();
  }

  Future<void> _loadScores() async {
    int facile = await ScoreService.getHighScore("FACILE");
    int moyen = await ScoreService.getHighScore("MOYEN");
    int difficile = await ScoreService.getHighScore("DIFFICILE");

    if (mounted) {
      setState(() {
        scores = {
          "FACILE": facile,
          "MOYEN": moyen,
          "DIFFICILE": difficile,
        };
      });
    }
  }


  void _confirmReset() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1A0101),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text("Réinitialiser ?", 
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          content: const Text(
            "Voulez-vous vraiment effacer tous vos records ? Cette action est irréversible.",
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("ANNULER", style: TextStyle(color: Colors.white38)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () async {
               
                await ScoreService.resetAllScores();
                
                if (!mounted) return;
                Navigator.pop(context); 
                _loadScores(); 
                
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Scores réinitialisés !"),
                    backgroundColor: Colors.red,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: const Text("EFFACER", 
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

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
            colors: [Color.fromARGB(255, 88, 3, 3), Colors.black],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildHeaderButton(
                      icon: Icons.close,
                      onTap: () => Navigator.pop(context),
                      color: Colors.white10,
                    ),
                    _buildHeaderButton(
                      icon: Icons.delete_sweep_rounded,
                      onTap: _confirmReset,
                      color: Colors.redAccent.withOpacity(0.1),
                      iconColor: Colors.redAccent,
                    ),
                  ],
                ),
              ),

              const Icon(Icons.emoji_events, color: Color(0xFFFFD700), size: 80),
              const SizedBox(height: 10),
              const Text(
                'CLASSEMENT',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                ),
              ),
              const Text(
                'Vos records personnels',
                style: TextStyle(color: Colors.white38, fontSize: 14),
              ),

              const SizedBox(height: 40),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    children: [
                      _buildScoreCard("FACILE", "${scores['FACILE']}", Colors.redAccent),
                      _buildScoreCard("MOYEN", "${scores['MOYEN']}", Colors.yellowAccent),
                      _buildScoreCard("DIFFICILE", "${scores['DIFFICILE']}", Colors.greenAccent),
                    ],
                  ),
                ),
              ),

              const Padding(
                padding: EdgeInsets.only(bottom: 20),
                child: Text(
                  "Continuez à vous entraîner !",
                  style: TextStyle(
                    color: Colors.white24,
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderButton({required IconData icon, required VoidCallback onTap, required Color color, Color iconColor = Colors.white}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.white12),
        ),
        child: Icon(icon, color: iconColor, size: 20),
      ),
    );
  }

  Widget _buildScoreCard(String level, String points, Color levelColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Container(
            height: 45,
            width: 45,
            decoration: BoxDecoration(
              color: levelColor.withOpacity(0.1),
              shape: BoxShape.circle,
              border: Border.all(color: levelColor.withOpacity(0.4), width: 1.5),
            ),
            child: Center(
              child: Icon(Icons.star, color: levelColor, size: 20),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(level, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                const Text("Meilleur score", style: TextStyle(color: Colors.white38, fontSize: 12)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(points, style: const TextStyle(color: Color(0xFFFFD700), fontSize: 22, fontWeight: FontWeight.bold)),
              const Text("PTS", style: TextStyle(color: Color(0xFFFFD700), fontSize: 10, letterSpacing: 1)),
            ],
          ),
        ],
      ),
    );
  }
}