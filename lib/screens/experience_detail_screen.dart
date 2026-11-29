import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/forms/experience_validation.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/widgets/date_time_form_field.dart';

class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({required this.experience, super.key});
  final Experience experience;

  @override
  Widget build(BuildContext context) {
    final thumbnail = experience.thumbnail?.trim();
    final imageUri = thumbnail == null ? null : Uri.tryParse(thumbnail);
    final canShowImage =
        imageUri != null &&
        ['http', 'https'].contains(imageUri.scheme) &&
        imageUri.host.isNotEmpty;
    final details = {
      'ID': experience.id ?? 'Tidak tersedia',
      'Kategori': experience.categoryLabel.isEmpty
          ? ExperienceValidation.categories[experience.category] ??
                experience.category
          : experience.categoryLabel,
      'Kode kategori': experience.category,
      'Deskripsi': experience.description,
      'Poin deskripsi': experience.descriptionPoints.isEmpty
          ? 'Tidak tersedia'
          : experience.descriptionPoints.join('\n'),
      'URL thumbnail': thumbnail == null || thumbnail.isEmpty
          ? 'Tidak diisi'
          : thumbnail,
      'Waktu mulai': formatLocalDateTime(experience.startedAt.toLocal()),
      'Waktu selesai': experience.endedAt == null
          ? 'Masih berlangsung'
          : formatLocalDateTime(experience.endedAt!.toLocal()),
      'Status': experience.isOngoing ? 'Masih berlangsung' : 'Selesai',
      'Jumlah star': experience.starCount.toString(),
      'Star pada respons ini': experience.isStarred ? 'Ya' : 'Tidak',
    };
    return Scaffold(
      appBar: AppBar(title: const Text('Detail pengalaman')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 920),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (canShowImage) ...[
                  Image.network(
                    thumbnail!,
                    webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
                    height: 220,
                    fit: BoxFit.cover,
                    semanticLabel: 'Gambar ${experience.title}',
                    errorBuilder: (_, error, stack) => const SizedBox(
                      height: 100,
                      child: Center(child: Text('Gambar tidak tersedia.')),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
                Text(
                  experience.title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                const Text('Tanggal dan jam mengikuti zona waktu perangkat.'),
                const SizedBox(height: 24),
                for (final entry in details.entries) ...[
                  Text(
                    entry.key,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 6),
                  SelectableText(entry.value),
                  const SizedBox(height: 24),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
