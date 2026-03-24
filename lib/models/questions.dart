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
      question: "Quel était le slogan emblématique de la Révolution ?",
      options: ["La liberté ou la mort", "La patrie ou la mort nous vaincrons"," Unité et Progrès"," Justice pour tous"],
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
      question: "Quel vêtement local Thomas Sankara imposait-il aux fonctionnaires ?",
      options: ["Le Faso Dan Fani", "Le Boubou", "Le Costume", "Le Bogolan"],
      correctAnswerIndex: 0,
    ),
    Question(
      question: "Quel instrument de musique Thomas Sankara jouait-il ?",
      options: ["Le Piano", "La Kora", "La Guitare", "Le Balafon"],
      correctAnswerIndex: 2,
    ),
    Question(
      question: "Quel était l'objectif principal de la 'Bataille du Rail '?",
      options: ["Acheter des trains", "Construire une voie ferrée par le peuple"," Exporter du coton", "Voyager vers Paris"],
      correctAnswerIndex: 1,
    ),
    Question(
      question: "Quel droit Thomas Sankara a-t-il défendu avec ferveur pour les femmes ?",
      options: ["Le droit de vote"," L'accès à l'éducation et l'interdiction de l'excision", "Le droit de conduire, Le droit de voyager"],
      correctAnswerIndex: 1,
    ),
     Question(
      question: "Comment s'appelaient les structures locales chargées de défendre la révolution ?",
      options: ["Les Ministères","Les Mairies", "Les Syndicats"," Les CDR (Comités de Défense de la Révolution) "],
      correctAnswerIndex: 3,
    ),
  ],
  'DIFFICILE': [
    Question(
      question: "Quel était le titre exact du discours célèbre de Sankara à l'ONU en 1984 ?",
      options: ["La dette est une forme de colonialisme", "Le discours d'orientation politique", "Liberté pour l'Afrique", "Le discours du 4 octobre"],
      correctAnswerIndex: 3,
    ),
    Question(
      question: "Quel principe économique prônait la RDP pour sortir de la dépendance ?",
      options: ["L'aide internationale", "Consommons ce que nous produisons", "L'emprunt bancaire, Le libre-échange"],
      correctAnswerIndex: 1,
    ),
    Question(
      question: "Quel nom porte le document qui définit les bases de la révolution de 1983 ?",
      options: ["Le DOP (Discours d'Orientation Politique)","La Constitution" , "Le Manifeste", "La Charte de l'Unité"],
      correctAnswerIndex: 0,
    ),
    Question(
      question: "Quelle grande campagne de santé a permis de vacciner 2,5 millions d'enfants en 15 jours ?",
      options: ["Opération Santé","SOS Enfance" ,"Commando Vaccination" ," Stop Polio"],
      correctAnswerIndex: 2,
    ),
  ],
};