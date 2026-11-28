import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/education.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/validators/education_form_validators.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:myportofolio_mobile/widgets/education_summary_dialog.dart';
import 'package:myportofolio_mobile/widgets/education_write_error.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:provider/provider.dart';

class EducationFormPage extends StatefulWidget {
  const EducationFormPage({super.key, this.drawer, this.entry});

  final LeftDrawer? drawer;
  final Education? entry;

  @override
  State<EducationFormPage> createState() => _EducationFormPageState();
}

class _EducationFormPageState extends State<EducationFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _institutionController = TextEditingController();
  final _majorController = TextEditingController();
  final _startYearController = TextEditingController();
  final _graduationYearController = TextEditingController();
  final _descriptionController = TextEditingController();

  String? _selectedLevel;
  bool _isOngoing = false;
  bool _isSaving = false;
  bool _hasSubmitted = false;
  int _resetGeneration = 0;

  int get _currentYear => DateTime.now().year;

  @override
  void initState() {
    super.initState();
    _restoreInitialValues();
  }

  void _restoreInitialValues() {
    final entry = widget.entry;
    _institutionController.text = entry?.institution ?? '';
    _majorController.text = entry?.major ?? '';
    _startYearController.text = entry?.startYear.toString() ?? '';
    _graduationYearController.text = entry?.graduationYear?.toString() ?? '';
    _descriptionController.text = entry?.description ?? '';
    _selectedLevel = entry?.level;
    _isOngoing = entry?.isOngoing ?? false;
  }

  @override
  void dispose() {
    _institutionController.dispose();
    _majorController.dispose();
    _startYearController.dispose();
    _graduationYearController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return PopScope(
      canPop: !_isSaving,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.entry == null ? 'Tambah Pendidikan' : 'Edit Pendidikan',
          ),
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
        ),
        drawer: _isSaving ? null : widget.drawer,
        body: SafeArea(
          child: Form(
            key: _formKey,
            autovalidateMode: _hasSubmitted
                ? AutovalidateMode.onUserInteraction
                : AutovalidateMode.disabled,
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.all(20),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 680),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _FormIntroduction(colorScheme: colorScheme),
                      const SizedBox(height: 24),
                      TextFormField(
                        key: const ValueKey('institution-field'),
                        controller: _institutionController,
                        textCapitalization: TextCapitalization.words,
                        maxLength: EducationFormValidators.institutionMaxLength,
                        decoration: _fieldDecoration(
                          label: 'Nama institusi',
                          hint: 'Contoh: Universitas Indonesia',
                          icon: Icons.account_balance_outlined,
                        ),
                        validator: EducationFormValidators.institution,
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        key: ValueKey('education-level-$_resetGeneration'),
                        initialValue: _selectedLevel,
                        isExpanded: true,
                        decoration: _fieldDecoration(
                          label: 'Jenjang pendidikan',
                          icon: Icons.school_outlined,
                        ),
                        items: Education.levels
                            .map(
                              (level) => DropdownMenuItem(
                                value: level,
                                child: Text(level),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          setState(() => _selectedLevel = value);
                        },
                        validator: EducationFormValidators.level,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        key: const ValueKey('major-field'),
                        controller: _majorController,
                        textCapitalization: TextCapitalization.words,
                        maxLength: EducationFormValidators.majorMaxLength,
                        decoration: _fieldDecoration(
                          label: 'Jurusan / program studi',
                          hint: 'Contoh: Ilmu Komputer',
                          icon: Icons.menu_book_outlined,
                        ),
                        validator: EducationFormValidators.major,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        key: const ValueKey('start-year-field'),
                        controller: _startYearController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: false,
                          signed: false,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(4),
                        ],
                        decoration: _fieldDecoration(
                          label: 'Tahun masuk',
                          hint: 'Contoh: 2022',
                          icon: Icons.calendar_today_outlined,
                        ),
                        validator: (value) => EducationFormValidators.startYear(
                          value,
                          currentYear: _currentYear,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _OngoingEducationTile(
                        value: _isOngoing,
                        onChanged: (value) {
                          setState(() => _isOngoing = value);
                        },
                      ),
                      if (!_isOngoing) ...[
                        const SizedBox(height: 16),
                        TextFormField(
                          key: ValueKey('graduation-year-$_isOngoing'),
                          controller: _graduationYearController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: false,
                            signed: false,
                          ),
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(4),
                          ],
                          decoration: _fieldDecoration(
                            label: 'Tahun lulus',
                            hint: 'Contoh: 2026',
                            icon: Icons.event_available_outlined,
                          ),
                          validator: (value) =>
                              EducationFormValidators.graduationYear(
                                value,
                                currentYear: _currentYear,
                                startYear: int.tryParse(
                                  _startYearController.text.trim(),
                                ),
                                isOngoing: _isOngoing,
                              ),
                        ),
                      ],
                      const SizedBox(height: 16),
                      TextFormField(
                        key: const ValueKey('description-field'),
                        controller: _descriptionController,
                        minLines: 3,
                        maxLines: 5,
                        maxLength: EducationFormValidators.descriptionMaxLength,
                        keyboardType: TextInputType.multiline,
                        textCapitalization: TextCapitalization.sentences,
                        decoration: _fieldDecoration(
                          label: 'Deskripsi / pencapaian (opsional)',
                          hint: 'Ceritakan fokus studi, pencapaian, atau kegiatan yang relevan.',
                          icon: Icons.notes_outlined,
                        ).copyWith(counterText: ''),
                        validator: EducationFormValidators.description,
                        onChanged: (_) => setState(() {}),
                      ),
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: Text(
                          '${_descriptionController.text.length}/'
                          '${EducationFormValidators.descriptionMaxLength} karakter',
                          key: const ValueKey('description-counter'),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _FormActions(
                        onSave: _isSaving ? null : _submitForm,
                        onReset: _isSaving ? null : _confirmReset,
                        isSaving: _isSaving,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _fieldDecoration({
    required String label,
    required IconData icon,
    String? hint,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      alignLabelWithHint: true,
    );
  }

  Future<void> _submitForm() async {
    if (_isSaving) return;
    setState(() => _hasSubmitted = true);
    if (!_formKey.currentState!.validate()) return;

    final description = _descriptionController.text.trim();
    final entry = Education(
      institution: _institutionController.text.trim(),
      level: _selectedLevel!,
      major: _majorController.text.trim(),
      startYear: int.parse(_startYearController.text.trim()),
      graduationYear: _isOngoing
          ? null
          : int.parse(_graduationYearController.text.trim()),
      isOngoing: _isOngoing,
      description: description.isEmpty ? null : description,
    );
    final id = widget.entry?.id;
    FocusScope.of(context).unfocus();
    setState(() => _isSaving = true);

    try {
      if (!await ensureLoggedIn(context) || !mounted) return;
      final api = context.read<ApiClient>();
      final token = context.read<AuthState>().token;
      if (token == null) return;

      final Education saved;
      try {
        saved = id == null
            ? await api.createEducation(entry, token: token)
            : await api.updateEducation(id, entry, token: token);
      } on Exception catch (error) {
        if (!mounted) return;
        await handleEducationWriteError(
          context,
          error,
          action: 'menyimpan pendidikan',
          token: token,
        );
        return;
      }
      if (!mounted) return;

      await showDialog<void>(
        context: context,
        builder: (_) => EducationSummaryDialog(
          entry: saved,
          confirmation: id == null
              ? 'Pendidikan berhasil ditambahkan.'
              : 'Pendidikan berhasil diperbarui.',
        ),
      );
      if (mounted) Navigator.pop(context, saved);
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _confirmReset() async {
    final shouldReset = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Reset formulir?'),
        content: const Text('Semua isian akan dikembalikan ke nilai awal.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          FilledButton.tonal(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );

    if (shouldReset != true || !mounted) return;

    _formKey.currentState!.reset();
    setState(() {
      _restoreInitialValues();
      _hasSubmitted = false;
      _resetGeneration++;
    });
  }
}

class _FormIntroduction extends StatelessWidget {
  const _FormIntroduction({required this.colorScheme});

  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.school_outlined, color: colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Riwayat pendidikan',
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Isi informasi pendidikan untuk melengkapi portofolio. '
                  'Kolom bertanda opsional boleh dikosongkan.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OngoingEducationTile extends StatelessWidget {
  const _OngoingEducationTile({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: SwitchListTile.adaptive(
        key: const ValueKey('ongoing-switch'),
        value: value,
        onChanged: onChanged,
        title: const Text('Pendidikan masih berlangsung'),
        subtitle: const Text('Tahun lulus tidak diperlukan selama aktif.'),
        secondary: const Icon(Icons.autorenew),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      ),
    );
  }
}

class _FormActions extends StatelessWidget {
  const _FormActions({
    required this.onSave,
    required this.onReset,
    required this.isSaving,
  });

  final VoidCallback? onSave;
  final VoidCallback? onReset;
  final bool isSaving;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: onReset,
            icon: const Icon(Icons.restart_alt),
            label: const Text('Reset'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: FilledButton.icon(
            onPressed: onSave,
            icon: const Icon(Icons.save_outlined),
            label: Text(isSaving ? 'Menyimpan…' : 'Simpan'),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ),
      ],
    );
  }
}
