import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/education.dart';
import 'package:myportofolio_mobile/widgets/education_fields.dart';

/// Scrollable confirmation of the values saved by the server.
class EducationSummaryDialog extends StatelessWidget {
  const EducationSummaryDialog({
    super.key,
    required this.entry,
    required this.confirmation,
  });

  final Education entry;
  final String confirmation;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      icon: const Icon(Icons.school_outlined),
      title: const Text('Ringkasan Pendidikan'),
      content: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.42,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(confirmation, style: Theme.of(context).textTheme.titleSmall),
              const SizedBox(height: 12),
              EducationFields(entry: entry),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Tutup'),
        ),
      ],
    );
  }
}
