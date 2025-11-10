import 'package:flutter/material.dart';
import 'dart:async'; // Used for the 2-second delay
import 'dart:math'; // Used for shuffling questions and confetti
// --- FIX: Corrected package typo ---
import 'package:confetti/confetti.dart'; // For the celebration!
// --- END FIX ---

void main() {
  runApp(const MyApp());
}

// A simple class to hold our quiz data
class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctAnswerIndex;

  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
  });
}

// --- FULL QUESTION BANK ---
// All 98 questions from the .docx file have been added here.
const List<QuizQuestion> _allQuestions = [
  // Section 1: Sanofi Knowledge
  QuizQuestion(
    question: 'Sanofi is headquartered in:',
    options: ['London', 'Paris', 'New York', 'Geneva'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'The Sanofi logo color is primarily:',
    options: ['Blue', 'Red', 'Green', 'Orange'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'Sanofi was founded in which country?',
    options: ['France', 'Germany', 'USA', 'Switzerland'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'Sanofi works across how many major global business units?',
    options: ['4', '2', '6', '8'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'Sanofi focuses on which of the following therapeutic areas?',
    options: [
      'Vaccines, Rare\nDiseases, Oncology',
      'Orthopedics',
      'Dentistry',
      'Surgery'
    ],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'Which continent is Sanofi most active in for emerging markets?',
    options: ['Africa', 'Antarctica', 'Australia', 'North America'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'Sanofi’s research focuses on:',
    options: [
      'Vaccines, Immunology, Oncology',
      'Diabetes',
      'Established Products'
    ],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'The “Fast and Curious” theme was inspired by:',
    options: ['Formula 1', 'Basketball', 'Chess', 'Olympics'],
    correctAnswerIndex: 0,
  ),

  // Section 1: Sarclisa & Multiple Myeloma
  QuizQuestion(
    question: 'Multiple myeloma affects which part of the body?',
    options: ['Bone marrow', 'Brain', 'Lungs', 'Liver'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'Multiple myeloma is a type of:',
    options: ['Blood cancer', 'Skin infection', 'Virus', 'Heart disease'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'The main cell involved in multiple myeloma is:',
    options: ['Plasma cell', 'Red blood cell', 'Platelet', 'White blood cell'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'A common symptom of multiple myeloma is:',
    options: ['Bone pain', 'Rash', 'Cough', 'Vision loss'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'Multiple myeloma can cause high:',
    options: ['Calcium levels', 'Sodium', 'Sugar', 'Cholesterol'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'Myeloma can weaken which body part most?',
    options: ['Bones', 'Skin', 'Eyes', 'Teeth'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'One major complication of myeloma is:',
    options: ['Kidney damage', 'Lung fibrosis', 'Stroke', 'Cataract'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'The blood test used to monitor myeloma is:',
    options: ['M protein test', 'Sugar test', 'Lipid profile', 'CBC only'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'The abbreviation “MM” stands for:',
    options: [
      'Multiple Myeloma',
      'Myeloid Mutation',
      'Muscle Mass',
      'Monoclonal Marker'
    ],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'Relapsed myeloma means:',
    options: [
      'The disease came\nback after treatment',
      'The disease never existed',
      'The patient is fully cured',
      'The diagnosis changed'
    ],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'The main goal of myeloma treatment is to:',
    options: [
      'Prolong survival and\ncontrol disease',
      'Cure patients',
      'Avoid blood tests',
      'Reduce weight'
    ],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'Stem cell transplant in myeloma is used for:',
    options: [
      'Eligible patients to\nextend remission',
      'Only pain relief',
      'Kids only',
      'Temporary benefit'
    ],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'Myeloma often presents with anemia because:',
    options: [
      'Bone marrow is crowded\nby myeloma cells',
      'Iron is too high',
      'Blood is thick',
      'Platelets are low'
    ],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'Bone fractures in myeloma occur because:',
    options: [
      'Tumor eats away bone',
      'Calcium is too low',
      'Exercise is avoided',
      'Food intake decreases'
    ],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'Monoclonal antibodies like Sarclisa work by:',
    options: [
      'Targeting specific cancer cells',
      'Increasing sugar',
      'Killing all cells',
      'Boosting blood flow'
    ],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'Sarclisa is given via:',
    options: ['Intravenous infusion', 'Oral tablet', 'Skin patch', 'Subcutaneous'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'The target of Sarclisa is:',
    options: ['CD38', 'CD20', 'HER2', 'VEGF'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'The most common side effect during infusion is:',
    options: ['Infusion reaction', 'Headache only', 'Weight loss', 'Skin burn'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'Sarclisa is used for:',
    options: ['Multiple Myeloma', 'Lung cancer', 'Diabetes', 'Brain tumor'],
    correctAnswerIndex: 0,
  ),

  // Section 3: General Knowledge (Medicine, Sports, IQ)
  QuizQuestion(
    question: 'The strongest muscle in the human body (by weight) is:',
    options: ['Biceps', 'Heart', 'Jaw muscle (masseter)', 'Calf'],
    correctAnswerIndex: 2,
  ),
  QuizQuestion(
    question: 'How many bones are in the adult human body?',
    options: ['106', '206', '306', '506'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'Which sport is known as “the king of sports”?',
    options: ['Basketball', 'Football (Soccer)', 'Tennis', 'Cricket'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'The brain’s “memory center” is called:',
    options: ['Cortex', 'Hippocampus', 'Thalamus', 'Cerebellum'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'How many chambers does the human heart have?',
    options: ['2', '3', '4', '5'],
    correctAnswerIndex: 2,
  ),
  QuizQuestion(
    question: 'Which country has won the most FIFA World Cups?',
    options: ['Germany', 'Brazil', 'France', 'Argentina'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'What does DNA stand for?',
    options: [
      'Dynamic Nerve Acid',
      'Deoxyribonucleic Acid',
      'Double Nucleus Atom',
      'Dense Nitrogen Area'
    ],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'If you run 5 km in 30 minutes, your average speed is:',
    options: ['5 km/h', '10 km/h', '15 km/h', '20 km/h'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'What vitamin do we get from sunlight?',
    options: ['Vitamin A', 'Vitamin D', 'Vitamin C', 'Vitamin K'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'What comes next in the pattern: 2, 4, 8, 16, … ?',
    options: ['18', '20', '24', '32'],
    correctAnswerIndex: 3,
  ),

  // Section 4: General Knowledge (Fun Mix)
  QuizQuestion(
    question: 'Which animal is known as the King of the Jungle?',
    options: ['Tiger', 'Lion', 'Elephant', 'Panther'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'How many continents are there on Earth?',
    options: ['5', '6', '7', '8'],
    correctAnswerIndex: 2,
  ),
  QuizQuestion(
    question: 'What color do you get when you mix red and yellow?',
    options: ['Orange', 'Green', 'Purple', 'Brown'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'Which planet is known as the Red Planet?',
    options: ['Earth', 'Mars', 'Jupiter', 'Mercury'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'What is the largest ocean on Earth?',
    options: ['Atlantic', 'Indian', 'Pacific', 'Arctic'],
    correctAnswerIndex: 2,
  ),
  QuizQuestion(
    question: 'Who wrote “Romeo and Juliet”?',
    options: ['Charles Dickens', 'William Shakespeare', 'Mark Twain', 'Victor Hugo'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'What instrument has keys, pedals, and strings?',
    options: ['Guitar', 'Piano', 'Drum', 'Violin'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'What gas do humans exhale?',
    options: ['Oxygen', 'Carbon dioxide', 'Hydrogen', 'Nitrogen'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'Which bird is often associated with peace?',
    options: ['Eagle', 'Dove', 'Owl', 'Crow'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'What is the currency of Japan?',
    options: ['Dollar', 'Yen', 'Pound', 'Euro'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'How many sides does a hexagon have?',
    options: ['5', '6', '7', '8'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'Which is the smallest planet in our solar system?',
    options: ['Venus', 'Mercury', 'Earth', 'Mars'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'What part of the plant conducts photosynthesis?',
    options: ['Root', 'Leaf', 'Stem', 'Flower'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'What is the national sport of Japan?',
    options: ['Karate', 'Sumo Wrestling', 'Baseball', 'Judo'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'How many hours are there in two days?',
    options: ['12', '24', '36', '48'],
    correctAnswerIndex: 3,
  ),
  QuizQuestion(
    question: 'What is the fastest land animal?',
    options: ['Cheetah', 'Lion', 'Horse', 'Leopard'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'Which metal is liquid at room temperature?',
    options: ['Iron', 'Mercury', 'Gold', 'Copper'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'Who painted the Mona Lisa?',
    options: [
      'Vincent Van Gogh',
      'Leonardo da Vinci',
      'Pablo Picasso',
      'Michelangelo'
    ],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'What is the largest mammal on Earth?',
    options: ['Elephant', 'Blue Whale', 'Giraffe', 'Shark'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'What language has the most native speakers?',
    options: ['English', 'Chinese', 'Spanish', 'Arabic'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'What color are emeralds?',
    options: ['Red', 'Green', 'Blue', 'Purple'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'What is the hardest natural substance on Earth?',
    options: ['Iron', 'Diamond', 'Gold', 'Steel'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'What is 9 x 9?',
    options: ['72', '81', '90', '99'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'What is the largest desert in the world?',
    options: ['Sahara', 'Gobi', 'Arctic', 'Kalahari'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'How many planets are in our solar system?',
    options: ['7', '8', '9', '10'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'Who discovered gravity?',
    options: ['Newton', 'Einstein', 'Galileo', 'Tesla'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'What color are bananas when ripe?',
    options: ['Green', 'Yellow', 'Brown', 'Blue'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'What shape is a stop sign?',
    options: ['Triangle', 'Octagon', 'Circle', 'Square'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'What does Wi-Fi stand for?',
    options: ['Wireless Fidelity', 'Wide Fiber', 'Web Finder', 'Wave Frequency'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'Who is known as the Father of Medicine?',
    options: ['Hippocrates', 'Aristotle', 'Socrates', 'Newton'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'Which planet has rings?',
    options: ['Mars', 'Jupiter', 'Saturn', 'Neptune'],
    correctAnswerIndex: 2,
  ),
  QuizQuestion(
    question: 'What is 100 divided by 10?',
    options: ['5', '10', '15', '20'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'What is the color of chlorophyll?',
    options: ['Yellow', 'Green', 'Red', 'Blue'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'How many degrees are in a right angle?',
    options: ['45', '60', '90', '120'],
    correctAnswerIndex: 2,
  ),
  QuizQuestion(
    question: 'What do bees collect from flowers?',
    options: ['Seeds', 'Pollen', 'Stems', 'Water'],
    correctAnswerIndex: 1,
  ),

  // Section 5: Power & Targeting
  QuizQuestion(
    question: 'What gives muscles their energy?',
    options: ['Water', 'ATP', 'DNA', 'Coffee'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'When you focus your energy on one clear goal, that’s called:',
    options: ['Confusion', 'Concentration', 'Vacation', 'Distraction'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'In archery, hitting the very center of the target is called a:',
    options: ['Lucky shot', 'Bullseye', 'Midpoint', 'Bounce'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'Which organ is known as the “powerhouse” of the cell?',
    options: ['Nucleus', 'Mitochondria', 'Ribosome', 'Membrane'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'The phrase “breakthrough” means:',
    options: [
      'Giving up',
      'Making sudden strong progress',
      'Going forward',
      'Taking a nap'
    ],
    correctAnswerIndex: 2, // Following doc
  ),
  QuizQuestion(
    question: 'A good leader channels power through:',
    options: ['Fear', 'Inspiration', 'Silence', 'Stress'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'Precision in science or marketing means:',
    options: [
      'Doing it fast',
      'Doing it right and accurately',
      'Doing it loudly',
      'Doing it randomly'
    ],
    correctAnswerIndex: 0, // Following doc
  ),
  QuizQuestion(
    question: 'To “recharge your power,” you should:',
    options: ['Sleep and rest', 'Argue', 'Scroll endlessly', 'Skip meals'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'Which sport is most about accuracy and focus?',
    options: ['Archery', 'Football', 'Running', 'Surfing'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'When everything seems impossible but you keep pushing, that’s called:',
    options: ['Power of will', 'Power outage', 'Burnout', 'Timeout'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'The “power that breaks through” in your work comes from:',
    options: ['Luck', 'Passion and persistence', 'Silence', 'Snacks'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'Sarclisa belongs to which class of drugs?',
    options: [
      'Tyrosine kinase inhibitors',
      'Monoclonal antibodies',
      'Proteasome inhibitors',
      'Immunomodulators'
    ],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'The slogan “Power that breaks through” refers to:',
    options: [
      'Faster infusion rate',
      'Its ability to break through\nresistance in multiple myeloma',
      'Lower cost',
      'Oral administration'
    ],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'Sarclisa helps fight what type of cells?',
    options: [
      'Healthy plasma cells',
      'Myeloma cells',
      'Red blood cells',
      'Platelets'
    ],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'The key differentiator of Sarclisa among CD38 antibodies is its:',
    options: [
      'Cost advantage',
      'Unique binding site and strong ADCC activity',
      'Oral formulation',
      'Faster metabolism'
    ],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'What does the “Lisa” in Sarclisa stand for?',
    options: [
      'It’s short for “Life-saving antibody”',
      'It was named after a patient',
      'It’s derived from “Isatuximab”',
      'It stands for “Limited Side-effects”'
    ],
    correctAnswerIndex: 2,
  ),
  QuizQuestion(
    question: 'To be “Fast and Curious” means:',
    options: [
      'Taking shortcuts',
      'Acting with speed and learning mindset',
      'Skipping steps',
      'Ignoring details'
    ],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question: 'The real secret to breakthrough power is:',
    options: [
      'Connection between purpose, people, and performance',
      'Product Power',
      'Budget size',
      'Luck'
    ],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question:
    'You’re in a race. You pass the person in second place. What position are you in now?',
    options: ['First', 'Second', 'Third', 'Last'],
    correctAnswerIndex: 1,
  ),
  QuizQuestion(
    question:
    'What comes once in a minute, twice in a moment, but never in a thousand years?',
    options: ['The letter M', 'A heartbeat', 'A miracle', 'A month'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question:
    'If 5 machines take 5 minutes to make 5 parts, how long do 100 machines take to make 100 parts?',
    options: ['5 minutes', '10 minutes', '20 minutes', '100 minutes'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'The more you take, the more you leave behind. What am I?',
    options: ['Footsteps', 'Time', 'Memories', 'Ideas'],
    correctAnswerIndex: 0,
  ),
  QuizQuestion(
    question: 'Which is heavier: 1 kg of steel or 1 kg of cotton?',
    options: [
      'Steel',
      'Cotton',
      'Both weigh the same',
      'Depends on humidity'
    ],
    correctAnswerIndex: 2,
  ),
  QuizQuestion(
    question: 'If you rearrange the letters “POWER,” you get a word that means:',
    options: [
      'Ropew',
      'Lower',
      'Rewpo',
      'None — “POWER” is already the strongest word'
    ],
    correctAnswerIndex: 3,
  ),
  QuizQuestion(
    question:
    'A car travels 60 km at 60 km/h and returns at 120 km/h. What’s the average speed?',
    options: ['80 km/h', '90 km/h', '75 km/h', '100 km/h'],
    correctAnswerIndex: 2, // Following doc's answer
  ),
  QuizQuestion(
    question:
    'You only have one match and enter a dark room with a lamp, a candle, and a fireplace. What do you light first?',
    options: ['Candle', 'Lamp', 'Match', 'Fireplace'],
    correctAnswerIndex: 2,
  ),
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quiz App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        // --- MODIFICATION: Changed default button theme for new design ---
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white.withOpacity(0.2),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            textStyle:
            const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        // --- END MODIFICATION ---
      ),
      home: const MyHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late ConfettiController _confettiController;

  // --- NEW STATE VARIABLES ---
  List<QuizQuestion> _currentRoundQuestions = [];
  int _currentQuestionIndexInRound = 0;
  int _scoreInRound = 0;
  int _correctAnswersInRound = 0; // Tracks 0-9+ for the image
  bool _isRoundOver = false;
  bool _isAnswerDisabled = false; // To prevent multiple taps
  int? _selectedAnswerIndex; // To color the selected button

  // These are the images for progress.
  // You MUST add these images to your `assets/images/` folder
  // and update your `pubspec.yaml` file!
  final List<String> _progressImages = [
    'assets/Q1.gif', // 0 correct
    'assets/Q2.gif', // 1 correct
    'assets/Q3.gif', // 2 correct
    'assets/Q4.gif', // 3 correct
    'assets/Q5.gif', // 4 correct
    'assets/Q6.gif', // 5 correct
    'assets/Q7.gif', // 6 correct
    'assets/Q8.gif', // 7 correct
    'assets/Q9.gif', // 8 correct
    'assets/Q10.gif', // 9 correct (and 10)
  ];

  @override
  void initState() {
    super.initState();
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 10));
    _startNewRound();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  // --- NEW GAME LOGIC FUNCTIONS ---

  void _startNewRound() {
    setState(() {
      // Reset all round stats
      _isRoundOver = false;
      _scoreInRound = 0;
      _correctAnswersInRound = 0;
      _currentQuestionIndexInRound = 0;
      _selectedAnswerIndex = null;
      _isAnswerDisabled = false;

      // Shuffle the full list and take 5 questions
      List<QuizQuestion> shuffledQuestions = List.from(_allQuestions);
      shuffledQuestions.shuffle(Random());
      // --- MODIFICATION: Changed from 5 to 10 questions per round ---
      _currentRoundQuestions = shuffledQuestions.take(10).toList();
      // --- END MODIFICATION ---
    });
  }

  void _handleAnswer(int selectedIndex) {
    if (_isAnswerDisabled) return; // Prevent multiple taps

    final currentQuestion =
    _currentRoundQuestions[_currentQuestionIndexInRound];
    final bool isCorrect = selectedIndex == currentQuestion.correctAnswerIndex;

    setState(() {
      _isAnswerDisabled = true;
      _selectedAnswerIndex = selectedIndex;

      if (isCorrect) {
        _scoreInRound++;
        // Only increment if we haven't reached the max image index
        if (_correctAnswersInRound < _progressImages.length - 1) {
          _correctAnswersInRound++;
        }
      }
    });

    // --- MODIFICATION: Changed delay from 2 seconds to 1 second ---
    Timer(const Duration(seconds: 1), _moveToNextQuestion);
    // --- END MODIFICATION ---
  }

  void _moveToNextQuestion() {
    setState(() {
      if (_currentQuestionIndexInRound < _currentRoundQuestions.length - 1) {
        // Move to next question
        _currentQuestionIndexInRound++;
        _selectedAnswerIndex = null;
        _isAnswerDisabled = false;
      } else {
        // Round is over
        _isRoundOver = true;
        _confettiController.play(); // Celebrate!
      }
    });
  }

  void _restartQuiz() {
    _confettiController.stop();
    _startNewRound(); // This function already handles all resets
  }

  @override
  Widget build(BuildContext context) {
    // This Stack allows the confetti to overlay everything
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Scaffold(
          body: Stack(
            children: [
              // --- Top 2/3 for the Image ---
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                transitionBuilder:
                    (Widget child, Animation<double> animation) {
                  return FadeTransition(opacity: animation, child: child);
                },
                child: Container(
                  // Use a key to make the AnimatedSwitcher recognize the change
                  // **MODIFICATION:** Key is now based on number of correct answers
                  key: ValueKey<int>(_correctAnswersInRound),
                  width: double.infinity,
                  color: Colors.grey.shade200,
                  // **MODIFICATION:** Image path is now from _progressImages
                  child: Image.asset(
                    _progressImages[_correctAnswersInRound],
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      // This error builder is helpful if you forget
                      // to add images to pubspec.yaml
                      return const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.error_outline,
                              color: Colors.red,
                              size: 48,
                            ),
                            Text(
                              'Error loading image',
                              style: TextStyle(color: Colors.red),
                            ),
                            Text(
                              'Did you add it to assets/images/\nand pubspec.yaml?',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.red),
                            )
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
              // --- Bottom 1/3 for the Quiz ---
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    width: double.infinity, // Ensure gradient fills width
                    height: 350,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF210e41), Color(0xFF7c51a0)],
                        begin: Alignment.bottomLeft,
                        end: Alignment.topRight,
                      ),
                    ),
                    // --- END MODIFICATION ---
                    child: Container(
                      padding: const EdgeInsets.all(16.0),
                      child: _isRoundOver
                          ? _buildQuizCompletedView() // Show restart screen
                          : _buildQuizView(), // Show questions
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        // --- Confetti Widget ---
        ConfettiWidget(
          numberOfParticles: 100,
          confettiController: _confettiController,
          blastDirectionality: BlastDirectionality.explosive,
          shouldLoop: false,
          colors: const [
            Colors.purple,
            Colors.red,
            Colors.orange,
          ],
        ),
      ],
    );
  }

  // Helper widget to build the quiz view
  Widget _buildQuizView() {
    // Add a check for empty list, just in case
    if (_currentRoundQuestions.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    final currentQuestion =
    _currentRoundQuestions[_currentQuestionIndexInRound];

    return Column(
      // --- MODIFICATION: Changed spacing to be tighter ---
      // --- END MODIFICATION ---
      children: [
        // Question Text
        Text(
          currentQuestion.question,
          // --- MODIFICATION: Added white color ---
          style: Theme.of(context)
              .textTheme
              .headlineSmall
              ?.copyWith(color: Colors.white),
          // --- END MODIFICATION ---
          textAlign: TextAlign.center,
        ),
        // Options
        GridView.count(
          crossAxisCount: 2, // 2 buttons per row
          shrinkWrap: true, // To make it work inside a Column
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 3, // Adjust button aspect ratio
          children: List.generate(currentQuestion.options.length, (index) {
            // --- NEW BUTTON COLOR LOGIC ---
            // --- MODIFICATION: Changed default colors for new background ---
            Color buttonColor = Colors.white.withOpacity(0.2);
            Color textColor = Colors.white;
            // --- END MODIFICATION ---

            if (_selectedAnswerIndex == index) {
              // This is the button the user just pressed
              bool isCorrect = _selectedAnswerIndex ==
                  currentQuestion.correctAnswerIndex;
              if (isCorrect) {
                // --- MODIFICATION: Updated hex color per your request ---
                buttonColor = const Color(0xFFF2725C); // Your orange color
                // --- END MODIFICATION ---
                textColor = Colors.white;
              } else {
                buttonColor = Colors.red;
                textColor = Colors.white;
              }
            }
            // --- END OF NEW LOGIC ---

            return ElevatedButton(
              onPressed: _isAnswerDisabled ? null : () => _handleAnswer(index),
              // **MODIFICATION:** Style is now dynamic
              style: ElevatedButton.styleFrom(
                backgroundColor: buttonColor,
                foregroundColor: textColor,
                // --- MODIFICATION: Ensure shape is retained ---
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                // --- END MODIFICATION ---
              ),
              // --- THIS IS THE FIX ---
              // Changed Clipped( to child: FittedBox(
              child: FittedBox(
                child: Text(
                  currentQuestion.options[index],
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14), // Adjust font size
                ),
              ),
            );
          }),
        ),
        // Progress indicator
        Text(
          // --- MODIFICATION: Changed from 5 to 10 ---
          'Question ${_currentQuestionIndexInRound + 1} / 10',
          // --- END MODIFICATION ---
          // --- MODIFICATION: Added white color ---
          style:
          Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.white),
          // --- END MODIFICATION ---
        ),
      ],
    );
  }

  // Helper widget to build the "Quiz Completed" view
  Widget _buildQuizCompletedView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Congratulations!',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              // --- MODIFICATION: Changed to white ---
              color: Colors.white,
              // --- END MODIFICATION ---
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            // --- MODIFICATION: Changed from 5 to 10 ---
            'Your score is $_scoreInRound / 10',
            // --- END MODIFICATION ---
            // --- MODIFICATION: Added white color ---
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(color: Colors.white),
            // --- END MODIFICATION ---
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: _restartQuiz,
            style: ElevatedButton.styleFrom(
              // --- MODIFICATION: Changed colors ---
              backgroundColor: Colors.white.withOpacity(0.3),
              foregroundColor: Colors.white,
              // --- END MODIFICATION ---
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
            ),
            child: const Text('Restart Quiz', style: TextStyle(fontSize: 18)),
          ),
        ],
      ),
    );
  }
}