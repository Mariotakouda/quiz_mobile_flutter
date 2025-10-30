import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quizz_mobile/screens/question_screen.dart';
import '../providers/data_provider.dart';
import '../widgets/list_card.dart';
import '../services/api_service.dart';

class ThemesScreen extends StatefulWidget {
  final String token;
  final int phaseId;
  final String phaseTitle;

  const ThemesScreen({
    super.key,
    required this.token,
    required this.phaseId,
    required this.phaseTitle,
  });

  @override
  State<ThemesScreen> createState() => _ThemesScreenState();
}

class _ThemesScreenState extends State<ThemesScreen> {
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _loadThemes();
  }

  Future<void> _loadThemes() async {
    setState(() => _loading = true);
    await Provider.of<DataProvider>(context, listen: false).loadThemes(widget.phaseId);
    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    final dp = Provider.of<DataProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text(widget.phaseTitle)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: dp.themes
                  .map((t) => ListCard(
                        title: t.title ?? 'Sans titre',
                        subtitle: t.description ?? '',
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ChangeNotifierProvider(
                              create: (_) => DataProvider(apiService: ApiService(token: widget.token)),
                              child: QuestionsScreen(token: widget.token, themeId: t.id, themeTitle: t.title ?? ''),
                            ),
                          ),
                        ),
                      ))
                  .toList(),
            ),
    );
  }
}
