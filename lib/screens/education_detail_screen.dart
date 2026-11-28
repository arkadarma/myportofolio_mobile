import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/education.dart';
import 'package:myportofolio_mobile/screens/education_form.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/education_fields.dart';
import 'package:myportofolio_mobile/widgets/education_write_error.dart';
import 'package:provider/provider.dart';

class EducationDetailScreen extends StatefulWidget {
  const EducationDetailScreen({
    super.key,
    required this.entry,
    required this.onChanged,
  });

  final Education entry;
  final VoidCallback onChanged;

  @override
  State<EducationDetailScreen> createState() => _EducationDetailScreenState();
}

class _EducationDetailScreenState extends State<EducationDetailScreen> {
  late Education _entry = widget.entry;
  Future<({bool canEdit, bool canDelete})>? _permissions;
  String? _permissionsToken;
  bool _isDeleting = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final token = context.watch<AuthState>().token;
    if (token == _permissionsToken) return;
    _permissionsToken = token;
    _permissions = token == null ? null : _loadPermissions(token);
  }

  Future<({bool canEdit, bool canDelete})> _loadPermissions(
    String token,
  ) async {
    try {
      return await context.read<ApiClient>().getEducationPermissions(
        token: token,
      );
    } on ApiException catch (error) {
      if (error.statusCode == 401 && mounted && _permissionsToken == token) {
        await handleEducationWriteError(
          context,
          error,
          action: 'memeriksa izin pendidikan',
          token: token,
        );
      }
      rethrow;
    }
  }

  Future<void> _edit() async {
    final saved = await Navigator.push<Education>(
      context,
      MaterialPageRoute(builder: (_) => EducationFormPage(entry: _entry)),
    );
    if (!mounted || saved == null) return;
    setState(() => _entry = saved);
    widget.onChanged();
  }

  Future<void> _delete() async {
    final id = _entry.id;
    final token = context.read<AuthState>().token;
    if (id == null || token == null || _isDeleting) return;

    setState(() => _isDeleting = true);
    try {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Hapus pendidikan?'),
          content: Text('Hapus riwayat di ${_entry.institution}?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Batal'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Hapus'),
            ),
          ],
        ),
      );
      if (!mounted || confirmed != true) return;
      if (context.read<AuthState>().token != token) return;

      try {
        await context.read<ApiClient>().deleteEducation(id, token: token);
      } on Exception catch (error) {
        if (!mounted) return;
        await handleEducationWriteError(
          context,
          error,
          action: 'menghapus pendidikan',
          token: token,
        );
        return;
      }
      if (!mounted) return;

      widget.onChanged();
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(content: Text('Pendidikan berhasil dihapus.')),
        );
      Navigator.pop(context);
    } finally {
      if (mounted) setState(() => _isDeleting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final permissions = _permissions;

    return PopScope(
      canPop: !_isDeleting,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Detail Pendidikan'),
          backgroundColor: colors.primary,
          foregroundColor: colors.onPrimary,
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 680),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          EducationFields(entry: _entry, showId: true),
                          if (_entry.id != null && permissions != null)
                            _writeActions(permissions),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _writeActions(Future<({bool canEdit, bool canDelete})> permissions) {
    return FutureBuilder<({bool canEdit, bool canDelete})>(
      future: permissions,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const SizedBox.shrink();
        }
        if (snapshot.hasError) {
          return TextButton(
            onPressed: _isDeleting
                ? null
                : () {
                    final token = _permissionsToken;
                    if (token != null) {
                      final future = _loadPermissions(token);
                      setState(() {
                        _permissions = future;
                      });
                    }
                  },
            child: const Text('Gagal memeriksa izin. Coba lagi'),
          );
        }
        final rights = snapshot.requireData;
        if (!rights.canEdit && !rights.canDelete) {
          return const SizedBox.shrink();
        }
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            if (rights.canEdit)
              FilledButton.tonalIcon(
                onPressed: _isDeleting ? null : _edit,
                label: const Text('Edit Pendidikan'),
                icon: const Icon(Icons.edit_outlined),
              ),
            if (rights.canDelete)
              OutlinedButton.icon(
                onPressed: _isDeleting ? null : _delete,
                label: Text(_isDeleting ? 'Menghapus…' : 'Hapus Pendidikan'),
                icon: const Icon(Icons.delete_outline),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Theme.of(context).colorScheme.error,
                ),
              ),
          ],
        );
      },
    );
  }
}
