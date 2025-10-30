import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/data_provider.dart';
import '../widgets/list_card.dart';
import 'themes_screen.dart';
import '../services/api_service.dart';

class PhasesScreen extends StatefulWidget {
  final String token;
  const PhasesScreen({super.key, required this.token});

  @override
  State<PhasesScreen> createState() => _PhasesScreenState();
}

class _PhasesScreenState extends State<PhasesScreen> {
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final dp = Provider.of<DataProvider>(context, listen: false);
    await dp.loadPhases();
    setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    final dp = Provider.of<DataProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Phases du Quiz')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: dp.phases
                  .map(
                    (p) => ListCard(
                      title: p.title ?? 'Sans titre',
                      subtitle: p.description ?? '',
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ChangeNotifierProvider(
                            create: (_) => DataProvider(apiService: ApiService(token: widget.token)),
                            child: ThemesScreen(token: widget.token, phaseId: p.id, phaseTitle: p.title ?? ''),
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
    );
  }
}
