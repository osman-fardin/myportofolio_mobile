import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:myportofolio_mobile/models/experience.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:myportofolio_mobile/screens/experience_list_screen.dart';
import 'package:myportofolio_mobile/forms/experience_validation.dart';
import 'package:myportofolio_mobile/theme/portfolio_theme.dart';
import 'package:myportofolio_mobile/widgets/date_time_form_field.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';

class ExperienceFormPage extends StatefulWidget {
  const ExperienceFormPage({this.returnToList = false, super.key});
  final bool returnToList;

  @override
  State<ExperienceFormPage> createState() => _ExperienceFormPageState();
}

class _ExperienceFormPageState extends State<ExperienceFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _startKey = GlobalKey<FormFieldState<DateTime>>();
  final _endKey = GlobalKey<FormFieldState<DateTime>>();
  final _values = <String, String>{};
  late final DateTime _initialStart;
  bool _submitting = false;
  String _category = ExperienceValidation.defaultCategory;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _initialStart = DateTime(
      now.year,
      now.month,
      now.day,
      now.hour,
      now.minute,
    );
  }

  InputDecoration _decoration(String label, {String? hint}) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      floatingLabelBehavior: FloatingLabelBehavior.always,
      filled: true,
      fillColor: PortfolioColors.surface,
      errorMaxLines: 3,
      border: const OutlineInputBorder(borderRadius: PortfolioTheme.radius),
      enabledBorder: const OutlineInputBorder(
        borderRadius: PortfolioTheme.radius,
        borderSide: BorderSide(color: PortfolioColors.line),
      ),
      contentPadding: const EdgeInsets.all(16),
    );
  }

  Widget _textInput(
    String field,
    String label,
    FormFieldValidator<String> validator, {
    int lines = 1,
    String? hint,
    TextInputType? keyboardType,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: TextFormField(
        key: ValueKey('experience-$field'),
        minLines: lines,
        maxLines: lines == 1 ? 1 : null,
        keyboardType: keyboardType,
        textInputAction: lines == 1
            ? TextInputAction.next
            : TextInputAction.newline,
        decoration: _decoration(label, hint: hint),
        validator: validator,
        onSaved: (value) => _values[field] = (value ?? '').trim(),
      ),
    );
  }

  Future<void> _save() async {
    if (_submitting) return;
    final form = _formKey.currentState!;
    if (!form.validate()) return;
    form.save();
    FocusScope.of(context).unfocus();
    if (!await ensureLoggedIn(context) || !mounted) return;
    final auth = context.read<AuthState>();
    final draft = Experience(
      title: _values['title']!,
      description: _values['description']!,
      category: _category,
      thumbnail: _values['thumbnail']!.isEmpty ? null : _values['thumbnail'],
      startedAt: _startKey.currentState!.value!,
      endedAt: _endKey.currentState!.value,
    );
    setState(() {
      _submitting = true;
    });
    late Experience created;
    try {
      created = await context.read<ApiClient>().createExperience(
        draft,
        token: auth.token!,
      );
    } on ApiException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..clearSnackBars()
        ..showSnackBar(SnackBar(content: Text(error.message)));
      if (error.statusCode == 401) {
        auth.invalidate();
        await ensureLoggedIn(context);
      }
      return;
    } finally {
      if (mounted) {
        setState(() {
          _submitting = false;
        });
      }
    }
    if (!mounted) return;
    final summary = {
      'Judul pengalaman': created.title,
      'Deskripsi': created.description,
      'Kategori': created.categoryLabel.isEmpty
          ? ExperienceValidation.categories[created.category] ??
                created.category
          : created.categoryLabel,
      'URL thumbnail': created.thumbnail == null || created.thumbnail!.isEmpty
          ? 'Tidak diisi'
          : created.thumbnail!,
      'Waktu mulai': formatLocalDateTime(created.startedAt.toLocal()),
      'Waktu selesai': created.endedAt == null
          ? 'Masih berlangsung'
          : formatLocalDateTime(created.endedAt!.toLocal()),
    };
    final showList = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        scrollable: true,
        title: const Text('Pengalaman berhasil disimpan'),
        content: SizedBox(
          width: 560,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Server mengonfirmasi pengalaman telah disimpan. '
                  'Tanggal dan jam mengikuti zona waktu perangkat.',
                ),
                const SizedBox(height: 24),
                for (final entry in summary.entries) ...[
                  Text(
                    entry.key,
                    style: Theme.of(dialogContext).textTheme.titleSmall,
                  ),
                  Text(entry.value),
                  const SizedBox(height: 16),
                ],
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Lihat daftar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('OK'),
          ),
        ],
      ),
    );
    if (!mounted || showList != true) return;
    if (widget.returnToList) {
      Navigator.pop(context, true);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute<void>(builder: (_) => const ExperienceListScreen()),
      );
    }
  }

  Future<void> _confirmReset() async {
    if (_submitting) return;
    FocusScope.of(context).unfocus();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Reset formulir?'),
        content: const Text(
          'Semua isian draft akan dikembalikan ke nilai awal.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (!mounted || confirmed != true) return;

    // Form.reset juga mereset field tanggal dan error, bukan hanya teks.
    _formKey.currentState!.reset();
    _values.clear();
    _category = ExperienceValidation.defaultCategory;
  }

  @override
  Widget build(BuildContext context) {
    final canGoBack = ModalRoute.of(context)?.canPop ?? false;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tambah Pengalaman',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        leading: canGoBack ? const BackButton() : const DrawerButton(),
        actions: [if (canGoBack) const DrawerButton()],
      ),
      drawer: const LeftDrawer(destination: PortfolioDestination.addExperience),
      body: Stack(
        fit: StackFit.expand,
        children: [
          Offstage(
            offstage: !context.watch<AuthState>().isLoggedIn,
            child: AbsorbPointer(
              absorbing: _submitting,
              child: SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 28,
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 720),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              'Detail pengalaman',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Isi pengalaman dan tanggung jawabmu. Tanggal dan jam '
                              'mengikuti zona waktu perangkat. Waktu selesai boleh '
                              'kosong jika masih berlangsung.',
                            ),
                            const SizedBox(height: 28),
                            _textInput(
                              'title',
                              'Judul pengalaman',
                              ExperienceValidation.title,
                            ),
                            _textInput(
                              'description',
                              'Deskripsi',
                              ExperienceValidation.description,
                              lines: 4,
                              hint: 'Tulis satu tanggung jawab atau pencapaian per baris',
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 20),
                              child: DropdownButtonFormField<String>(
                                key: const ValueKey('experience-category'),
                                initialValue:
                                    ExperienceValidation.defaultCategory,
                                isExpanded: true,
                                itemHeight: null,
                                decoration: _decoration('Kategori'),
                                items: ExperienceValidation.categories.entries
                                    .map(
                                      (entry) => DropdownMenuItem(
                                        value: entry.key,
                                        child: Text(entry.value),
                                      ),
                                    )
                                    .toList(),
                                validator: ExperienceValidation.category,
                                onChanged: (value) {
                                  if (value != null) _category = value;
                                },
                              ),
                            ),
                            _textInput(
                              'thumbnail',
                              'URL thumbnail (opsional)',
                              ExperienceValidation.thumbnail,
                              hint: 'https://example.com/photo.jpg',
                              keyboardType: TextInputType.url,
                            ),
                            DateTimeFormField(
                              key: _startKey,
                              label: 'Waktu mulai',
                              emptyText: 'Belum dipilih',
                              initialValue: _initialStart,
                              validator: ExperienceValidation.startedAt,
                              // Mulai yang baru dapat membuat waktu akhir lama tidak valid.
                              onChanged: (_) =>
                                  _endKey.currentState?.validate(),
                            ),
                            const SizedBox(height: 20),
                            DateTimeFormField(
                              key: _endKey,
                              label: 'Waktu selesai (opsional)',
                              emptyText: 'Masih berlangsung',
                              allowClear: true,
                              validator: (value) =>
                                  ExperienceValidation.endedAt(
                                    value,
                                    startedAt: _startKey.currentState?.value,
                                  ),
                            ),
                            const SizedBox(height: 24),
                            ElevatedButton(
                              onPressed: _submitting ? null : _save,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: PortfolioColors.navy,
                                foregroundColor: PortfolioColors.surface,
                                padding: const EdgeInsets.all(18),
                                shape: const RoundedRectangleBorder(
                                  borderRadius: PortfolioTheme.radius,
                                ),
                              ),
                              child: _submitting
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Text('Simpan'),
                            ),
                            const SizedBox(height: 12),
                            OutlinedButton(
                              onPressed: _submitting ? null : _confirmReset,
                              child: const Text('Reset formulir'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (!context.watch<AuthState>().isLoggedIn)
            const LoginRequired(
              message: 'Login untuk membuka formulir pengalaman.',
            ),
        ],
      ),
    );
  }
}
