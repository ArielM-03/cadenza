import 'package:flutter/material.dart';
import '../data/questions.dart';
import '../models/sound_profile.dart';
import 'results_screen.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestion = 0;
  int? selectedAnswer;
  Map<String, int> scores = {
    'Wanderer': 0,
    'Bard': 0,
    'Arcanist': 0,
    'Berserker': 0,
    'Sage': 0,
  };

  void answerSelected(int index) {
    setState(() {
      selectedAnswer = index;
    });
  }

  void nextQuestion() {
    if (selectedAnswer == null) return;

    final answer = quizQuestions[currentQuestion]['answers'][selectedAnswer!];
    final profile = answer['profile'] as String;
    scores[profile] = (scores[profile] ?? 0) + 2;

    if (currentQuestion < quizQuestions.length - 1) {
      setState(() {
        currentQuestion++;
        selectedAnswer = null;
      });
    } else {
      final topProfile = scores.entries
          .reduce((a, b) => a.value >= b.value ? a : b)
          .key;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ResultsScreen(
            profile: soundProfiles[topProfile]!,
          ),
        ),
      );
    }
  }

  void previousQuestion() {
    if (currentQuestion > 0) {
      setState(() {
        currentQuestion--;
        selectedAnswer = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = quizQuestions[currentQuestion];
    final answers = question['answers'] as List;
    final progress = (currentQuestion + 1) / quizQuestions.length;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Progress Indicator
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Question ${currentQuestion + 1} of ${quizQuestions.length}',
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      color: Color(0xFF9E8E8A),
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    '${((progress) * 100).toInt()}%',
                    style: const TextStyle(
                      fontFamily: 'Inter',
                      color: Color(0xFFC4737A),
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Progress Bar
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progress,
                  backgroundColor: const Color(0xFF242020),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    Color(0xFFC4737A),
                  ),
                  minHeight: 6,
                ),
              ),

              const SizedBox(height: 32),

              // Question Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFF242020),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: const Color(0xFFC4737A).withOpacity(0.3),
                    width: 1.5,
                  ),
                ),
                child: Text(
                  question['question'] as String,
                  style: const TextStyle(
                    fontFamily: 'PlayfairDisplay',
                    color: Color(0xFFF0EAE4),
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Answer Cards
              Expanded(
                child: ListView.separated(
                  itemCount: answers.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final isSelected = selectedAnswer == index;
                    return GestureDetector(
                      onTap: () => answerSelected(index),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFFC4737A)
                              : const Color(0xFF242020),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFFC4737A)
                                : const Color(0xFFC4737A).withOpacity(0.2),
                            width: 1.5,
                          ),
                        ),
                        child: Text(
                          answers[index]['text'] as String,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            color: isSelected
                                ? const Color(0xFFF0EAE4)
                                : const Color(0xFF9E8E8A),
                            fontSize: 15,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 16),

              // Navigation Buttons
              Row(
                children: [
                  if (currentQuestion > 0)
                    Expanded(
                      child: OutlinedButton(
                        onPressed: previousQuestion,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFFC4737A),
                          side: const BorderSide(color: Color(0xFFC4737A)),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          'Back',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  if (currentQuestion > 0) const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: selectedAnswer != null ? nextQuestion : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFC4737A),
                        disabledBackgroundColor: const Color(0xFF242020),
                        foregroundColor: const Color(0xFFF0EAE4),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        currentQuestion < quizQuestions.length - 1
                            ? 'Next'
                            : 'See My Results',
                        style: const TextStyle(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}