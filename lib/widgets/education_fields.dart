import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/education.dart';

class EducationFields extends StatelessWidget {
  const EducationFields({super.key, required this.entry, this.showId = false});

  final Education entry;
  final bool showId;

  @override
  Widget build(BuildContext context) {
    final description = entry.description;
    final id = entry.id;
    final graduationYear = entry.graduationYear;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        _Field(label: 'Institusi', value: entry.institution),
        _Field(label: 'Jenjang', value: entry.level),
        _Field(label: 'Jurusan', value: entry.major),
        _Field(label: 'Tahun masuk', value: '${entry.startYear}'),
        _Field(
          label: 'Status',
          value: switch ((entry.isOngoing, graduationYear)) {
            (true, _) => 'Sedang berlangsung',
            (_, final int year) => 'Lulus tahun $year',
            _ => 'Tahun lulus belum dicatat',
          },
        ),
        if (description != null && description.isNotEmpty)
          _Field(label: 'Deskripsi / pencapaian', value: description),
        if (showId && id != null) _Field(label: 'ID entri', value: id),
      ],
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: 2),
          SelectableText(value),
        ],
      ),
    );
  }
}
