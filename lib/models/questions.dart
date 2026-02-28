class Question {
  final String question;
  final List<String> options;
  final int correctAnswerIndex;

  const Question({
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
  });
}

const Map<String, List<Question>> questionsParNiveau = {
  'FACILE': [
    Question(
      question: "Qui est le leader de la Révolution d'août 1983 ?",
      options: ["Blaise Compaoré", "Thomas Sankara", "Maurice Yaméogo", "Saye Zerbo"],
      correctAnswerIndex: 1,
    ),
    Question(
      question: "En quelle année la Haute-Volta est-elle devenue le Burkina Faso ?",
      options: ["1960", "1983", "1984", "1987"],
      correctAnswerIndex: 2,
    ),
    Question(
      question: "Que signifie 'Burkina Faso' ?",
      options: ["Terre de soleil", "Pays des Hommes intègres", "La patrie ou la mort", "Le pays rouge"],
      correctAnswerIndex: 1,
    ),
  ],
  'MOYEN': [
    Question(
      question: "Quelle était la priorité du programme de santé sous la Révolution ?",
      options: ["La construction d'hôpitaux privés", "La vaccination commando", "L'importation de médicaments", "Le sport pour tous"],
      correctAnswerIndex: 1,
    ),
    Question(
      question: "Quel instrument de musique Thomas Sankara jouait-il ?",
      options: ["Le Piano", "La Kora", "La Guitare", "Le Balafon"],
      correctAnswerIndex: 2,
    ),
  ],
  'DIFFICILE': [
    Question(
      question: "Quel était le titre exact du discours célèbre de Sankara à l'ONU en 1984 ?",
      options: ["La dette est une forme de colonialisme", "Le discours d'orientation politique", "Liberté pour l'Afrique", "Le discours du 4 octobre"],
      correctAnswerIndex: 3,
    ),
  ],
};