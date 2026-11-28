import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/education.dart';
import 'package:myportofolio_mobile/screens/education_detail_screen.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:provider/provider.dart';

class EducationListScreen extends StatefulWidget {
  const EducationListScreen({super.key, required this.drawerBuilder});

  final LeftDrawer Function(VoidCallback onSaved) drawerBuilder;

  @override
  State<EducationListScreen> createState() => _EducationListScreenState();
}

class _EducationListScreenState extends State<EducationListScreen> {
  late Future<List<Education>> _education;

  @override
  void initState() {
    super.initState();
    _education = context.read<ApiClient>().getEducation();
  }

  void _reload() {
    final future = context.read<ApiClient>().getEducation();
    setState(() {
      _education = future;
    });
  }

  Future<void> _refresh() async {
    _reload();
    try {
      await _education;
    } on Exception {
      // FutureBuilder displays the error and keeps Retry available.
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final drawer = widget.drawerBuilder(_reload);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Pendidikan'),
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
      ),
      drawer: drawer,
      floatingActionButton: FloatingActionButton(
        onPressed: () => drawer.openEducationForm(context),
        tooltip: 'Tambah Pendidikan',
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _refresh,
          child: FutureBuilder<List<Education>>(
            future: _education,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return _EducationListMessage(
                  child: const CircularProgressIndicator(
                    semanticsLabel: 'Memuat riwayat pendidikan',
                  ),
                );
              }
              if (snapshot.hasError) {
                final error = snapshot.error;
                final status = error is ApiException
                    ? ' (HTTP ${error.statusCode})'
                    : '';
                return _EducationListMessage(
                  child: Column(
                    children: [
                      Text('Gagal memuat pendidikan$status.'),
                      const SizedBox(height: 8),
                      FilledButton.tonal(
                        onPressed: _reload,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              }
              final entries = snapshot.requireData;
              if (entries.isEmpty) {
                return const _EducationListMessage(
                  child: Text('Belum ada riwayat pendidikan.'),
                );
              }
              return ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
                itemCount: entries.length,
                itemBuilder: (context, index) {
                  final entry = entries[index];
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.school_outlined),
                      title: Text(entry.institution),
                      subtitle: Text(
                        '${entry.level} · ${entry.major}\n'
                        '${entry.startYear}–${entry.graduationYear ?? 'sekarang'}',
                      ),
                      isThreeLine: true,
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.push<void>(
                        context,
                        MaterialPageRoute(
                          builder: (_) => EducationDetailScreen(
                            entry: entry,
                            onChanged: _reload,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

class _EducationListMessage extends StatelessWidget {
  const _EducationListMessage({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: Center(
            child: Padding(padding: const EdgeInsets.all(24), child: child),
          ),
        ),
      ),
    );
  }
}
