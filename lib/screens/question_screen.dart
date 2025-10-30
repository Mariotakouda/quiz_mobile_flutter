import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/data_provider.dart';
import 'result_screen.dart';

class QuestionsScreen extends StatefulWidget {
  final String token;
  final int themeId;
  final String themeTitle;

  const QuestionsScreen({
    super.key,
    required this.token,
    required this.themeId,
    required this.themeTitle,
  });

  @override
  State<QuestionsScreen> createState() => _QuestionsScreenState();
}

class _QuestionsScreenState extends State<QuestionsScreen> {
  bool _loading = false;
  int currentIndex = 0;
  int score = 0;
  bool answered = false;

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  Future<void> _loadQuestions() async {
    setState(() => _loading = true);
    await Provider.of<DataProvider>(context, listen: false).loadQuestions(widget.themeId);
    setState(() => _loading = false);
  }

  void _nextQuestion(bool isCorrect) {
    if (answered) return;
    if (isCorrect) score++;
    setState(() => answered = true);

    Future.delayed(const Duration(seconds: 1), () {
      setState(() {
        answered = false;
        if (currentIndex + 1 < Provider.of<DataProvider>(context, listen: false).questions.length) {
          currentIndex++;
        } else {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => ResultScreen(score: score)),
          );
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final dp = Provider.of<DataProvider>(context);
    final questions = dp.questions;

    return Scaffold(
      appBar: AppBar(title: Text(widget.themeTitle)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : questions.isEmpty
              ? const Center(child: Text("Aucune question disponible"))
              : Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Question ${currentIndex + 1}/${questions.length}",
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                      const SizedBox(height: 16),
                      Text(questions[currentIndex].text, style: const TextStyle(fontSize: 16)),
                      const SizedBox(height: 16),
                      ...questions[currentIndex].options.map(
                        (o) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: answered
                                  ? (o.isCorrect ? Colors.green : Colors.red)
                                  : Colors.blue,
                            ),
                            onPressed: () => _nextQuestion(o.isCorrect),
                            child: Text(o.text),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
    );
  }
}
