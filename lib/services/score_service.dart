import 'package:shared_preferences/shared_preferences.dart';

class ScoreService {
 
  static const String _keyPrefix = 'high_score_';


  static Future<void> saveHighScore(String level, int newScore) async {
    final prefs = await SharedPreferences.getInstance();
    int currentRecord = prefs.getInt('$_keyPrefix$level') ?? 0;

    if (newScore > currentRecord) {
      await prefs.setInt('$_keyPrefix$level', newScore);
    }
  }

 
  static Future<int> getHighScore(String level) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt('$_keyPrefix$level') ?? 0;
  }


static Future<void> resetAllScores() async {
  final prefs = await SharedPreferences.getInstance();

  await prefs.remove('high_score_FACILE');
  await prefs.remove('high_score_MOYEN');
  await prefs.remove('high_score_DIFFICILE');

}
}