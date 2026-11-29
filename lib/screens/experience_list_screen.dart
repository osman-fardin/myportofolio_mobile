import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:myportofolio_mobile/forms/experience_validation.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/screens/experience_detail_screen.dart';
import 'package:myportofolio_mobile/screens/experience_form.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';

class ExperienceListScreen extends StatefulWidget {
  const ExperienceListScreen({super.key});
  @override
  State<ExperienceListScreen> createState() => _ExperienceListScreenState();
}

class _ExperienceListScreenState extends State<ExperienceListScreen> {
  late Future<List<Experience>> _future;
  @override
  void initState() {
    super.initState();
    _future = context.read<ApiClient>().getExperiences();
  }

  Future<void> _reload() async {
    final next = context.read<ApiClient>().getExperiences();
    setState(() {
      _future = next;
    });
    try {
      await next;
    } on ApiException {
      /* Rendered by FutureBuilder. */
    }
  }

  Future<void> _add() async {
    if (!await ensureLoggedIn(context) || !mounted) return;
    final created = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => const ExperienceFormPage(returnToList: true),
      ),
    );
    if (mounted && created == true) await _reload();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Pengalaman'),
      actions: [
        IconButton(
          onPressed: _reload,
          tooltip: 'Refresh pengalaman',
          icon: const Icon(Icons.refresh),
        ),
      ],
    ),
    drawer: const LeftDrawer(destination: PortfolioDestination.experiences),
    floatingActionButton: FloatingActionButton(
      onPressed: _add,
      tooltip: 'Tambah Pengalaman',
      child: const Icon(Icons.add),
    ),
    body: FutureBuilder<List<Experience>>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        final items = snapshot.data ?? const <Experience>[];
        return RefreshIndicator(
          onRefresh: _reload,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
            children: snapshot.hasError
                ? [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 48),
                      child: Column(
                        children: [
                          Text(
                            snapshot.error is ApiException
                                ? (snapshot.error! as ApiException).message
                                : 'Pengalaman belum dapat dimuat.',
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: _reload,
                            child: const Text('Coba lagi'),
                          ),
                        ],
                      ),
                    ),
                  ]
                : items.isEmpty
                ? [
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 64),
                      child: Text(
                        'Belum ada pengalaman.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ]
                : items
                      .map(
                        (item) => Card(
                          child: ListTile(
                            title: Text(item.title),
                            subtitle: Text(
                              '${ExperienceValidation.categories[item.category] ?? item.category}\n${item.description}',
                              maxLines: 4,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: const Icon(Icons.arrow_forward),
                            onTap: () => Navigator.push<void>(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    ExperienceDetailScreen(experience: item),
                              ),
                            ),
                          ),
                        ),
                      )
                      .toList(),
          ),
        );
      },
    ),
  );
}
