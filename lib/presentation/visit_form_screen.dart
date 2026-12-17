import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../data/sync_controller.dart';

const visitOutcomes = [
  'Successful',
  'Follow-up required',
  'Not interested',
  'Shop closed',
  'Other',
];

class VisitFormScreen extends ConsumerStatefulWidget {
  const VisitFormScreen({super.key});

  @override
  ConsumerState<VisitFormScreen> createState() => _VisitFormScreenState();
}

class _VisitFormScreenState extends ConsumerState<VisitFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _shopController = TextEditingController();
  final _noteController = TextEditingController();
  String? _outcome;
  bool _saving = false;

  @override
  void dispose() {
    _shopController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate() || _outcome == null || _saving) {
      if (_outcome == null) setState(() {});
      return;
    }

    setState(() => _saving = true);
    try {
      final now = DateTime.now().toUtc();
      await ref
          .read(appDatabaseProvider)
          .saveVisit(
            id: const Uuid().v4(),
            shopName: _shopController.text,
            outcome: _outcome!,
            note: _noteController.text,
            createdAt: now,
          );
      ref.read(syncControllerProvider.notifier).syncPending();
      if (mounted) Navigator.of(context).pop(true);
    } catch (_) {
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text(
              'Visit could not be saved. Check available storage and try again.',
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Cancel',
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          icon: const Icon(Icons.close_rounded),
        ),
        title: const Text(
          'New visit',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(22, 20, 22, 28),
            children: [
              const Text(
                'Capture the details',
                style: TextStyle(
                  color: Color(0xFF1D2B26),
                  fontSize: 29,
                  height: 1.15,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.8,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'This visit is saved on your phone before it tries to sync.',
                style: TextStyle(
                  color: Color(0xFF77807B),
                  fontSize: 14,
                  height: 1.45,
                ),
              ),
              const SizedBox(height: 29),
              const _FieldLabel('Shop name', required: true),
              const SizedBox(height: 8),
              TextFormField(
                controller: _shopController,
                autofocus: true,
                textCapitalization: TextCapitalization.words,
                maxLength: 100,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  hintText: 'e.g. Greenway Market',
                ),
                validator: (value) {
                  final text = value?.trim() ?? '';
                  if (text.isEmpty) return 'Enter a shop name.';
                  if (text.length > 100) return 'Use 100 characters or fewer.';
                  return null;
                },
              ),
              const SizedBox(height: 14),
              const _FieldLabel('Visit outcome', required: true),
              const SizedBox(height: 9),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: visitOutcomes.map((outcome) {
                  final selected = outcome == _outcome;
                  return ChoiceChip(
                    label: Text(outcome),
                    selected: selected,
                    showCheckmark: false,
                    onSelected: _saving
                        ? null
                        : (_) => setState(
                            () => _outcome = selected ? null : outcome,
                          ),
                    backgroundColor: Colors.white,
                    selectedColor: const Color(0xFFDDE9E1),
                    side: BorderSide(
                      color: selected
                          ? const Color(0xFF6D8A7C)
                          : const Color(0xFFE5E8E3),
                    ),
                    labelStyle: TextStyle(
                      color: selected
                          ? const Color(0xFF183B34)
                          : const Color(0xFF4F5B55),
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                    ),
                  );
                }).toList(),
              ),
              if (_outcome == null)
                const Padding(
                  padding: EdgeInsets.only(top: 7, left: 4),
                  child: Text(
                    'Choose an outcome.',
                    style: TextStyle(color: Color(0xFFB3261E), fontSize: 12),
                  ),
                ),
              const SizedBox(height: 25),
              const _FieldLabel('Note', detail: 'Optional'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _noteController,
                minLines: 3,
                maxLines: 5,
                maxLength: 1000,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(
                  hintText: 'Add anything worth remembering…',
                  alignLabelWithHint: true,
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                height: 56,
                child: FilledButton(
                  onPressed: _saving ? null : _save,
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF183B34),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(17),
                    ),
                  ),
                  child: _saving
                      ? const SizedBox.square(
                          dimension: 21,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text(
                          'Save visit',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'You can leave this screen and sync later. Your saved visit stays here.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF7B847F),
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text, {this.required = false, this.detail});

  final String text;
  final bool required;
  final String? detail;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          text,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
        ),
        if (required)
          const Text(
            ' *',
            style: TextStyle(color: Color(0xFF8B4D21), fontSize: 14),
          ),
        if (detail != null) ...[
          const SizedBox(width: 7),
          Text(
            detail!,
            style: const TextStyle(color: Color(0xFF828A85), fontSize: 12),
          ),
        ],
      ],
    );
  }
}
