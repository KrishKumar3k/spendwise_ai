import 'dart:convert';

import 'package:demo_client/demo_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../app/format.dart';
import '../app/providers.dart';
import '../app/theme.dart';
import '../client.dart';
import '../widgets/editorial.dart';

Future<void> showAddTransactionSheet(
  BuildContext context,
  WidgetRef ref, {
  SpendTransaction? existing,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (context) => FractionallySizedBox(
      heightFactor: 0.92,
      child: AddTransactionSheet(existing: existing),
    ),
  );
}

class AddTransactionSheet extends ConsumerStatefulWidget {
  const AddTransactionSheet({super.key, this.prefill, this.existing});

  final ReceiptScanResult? prefill;
  final SpendTransaction? existing;

  @override
  ConsumerState<AddTransactionSheet> createState() =>
      _AddTransactionSheetState();
}

class _AddTransactionSheetState extends ConsumerState<AddTransactionSheet> {
  final _formKey = GlobalKey<FormState>();
  final _amount = TextEditingController();
  final _description = TextEditingController();
  final _merchant = TextEditingController();
  TransactionType _type = TransactionType.expense;
  int? _categoryId;
  DateTime _occurredAt = DateTime.now();
  bool _saving = false;
  bool _scanning = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final existing = widget.existing;
    if (existing != null) {
      _type = existing.type;
      _amount.text = (existing.amountMinor / 100).toStringAsFixed(2);
      _description.text = existing.description;
      _merchant.text = existing.merchant ?? '';
      _categoryId = existing.categoryId;
      _occurredAt = existing.occurredAt.toLocal();
    }
    final prefill = widget.prefill;
    if (prefill != null) {
      if (prefill.amountMinor != null) {
        _amount.text = (prefill.amountMinor! / 100).toStringAsFixed(2);
      }
      _description.text = prefill.merchant ?? 'Scanned receipt';
      _merchant.text = prefill.merchant ?? '';
      if (prefill.occurredAt != null) {
        _occurredAt = prefill.occurredAt!.toLocal();
      }
    }
  }

  @override
  void dispose() {
    _amount.dispose();
    _description.dispose();
    _merchant.dispose();
    super.dispose();
  }

  Future<void> _scanReceipt() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1600,
      imageQuality: 85,
    );
    if (file == null) return;
    setState(() {
      _scanning = true;
      _error = null;
    });
    try {
      final bytes = await file.readAsBytes();
      final lowerName = file.name.toLowerCase();
      final mimeType =
          file.mimeType ??
          (lowerName.endsWith('.png')
              ? 'image/png'
              : lowerName.endsWith('.webp')
              ? 'image/webp'
              : 'image/jpeg');
      final result = await client.ai.scanReceipt(
        base64Image: base64Encode(bytes),
        mimeType: mimeType,
      );
      if (!mounted) return;
      final nothingExtracted =
          result.confidence == 0 &&
          result.amountMinor == null &&
          (result.merchant == null || result.merchant!.isEmpty);
      if (nothingExtracted) {
        setState(() {
          _error =
              result.rawText ??
              'Could not extract receipt details. Try a clearer photo or enter manually.';
        });
        return;
      }
      setState(() {
        if (result.amountMinor != null) {
          _amount.text = (result.amountMinor! / 100).toStringAsFixed(2);
        }
        if (result.merchant != null && result.merchant!.isNotEmpty) {
          _merchant.text = result.merchant!;
          _description.text = result.merchant!;
        }
        if (result.occurredAt != null) {
          _occurredAt = result.occurredAt!.toLocal();
        }
      });
      final categories = ref.read(categoriesProvider).value ?? [];
      final match = categories.where(
        (c) =>
            c.name.toLowerCase() == (result.categoryName ?? '').toLowerCase(),
      );
      if (match.isNotEmpty) setState(() => _categoryId = match.first.id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Receipt read with ${result.confidence}% confidence. Check the details.',
            ),
          ),
        );
      }
    } catch (error) {
      if (mounted) setState(() => _error = '$error');
    } finally {
      if (mounted) setState(() => _scanning = false);
    }
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _occurredAt,
      firstDate: DateTime(2020),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (date != null) setState(() => _occurredAt = date);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final amount = parseMinorAmount(_amount.text);
    if (amount == null || amount <= 0) {
      setState(() => _error = 'Enter a valid amount.');
      return;
    }
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final existing = widget.existing;
      if (existing?.id != null) {
        await client.transaction.update(
          transactionId: existing!.id!,
          amountMinor: amount,
          description: _description.text.trim(),
          type: _type,
          categoryId: _categoryId,
          merchant: _merchant.text.trim().isEmpty
              ? null
              : _merchant.text.trim(),
          occurredAt: _occurredAt,
        );
      } else {
        await client.transaction.create(
          amountMinor: amount,
          description: _description.text.trim(),
          type: _type,
          categoryId: _categoryId,
          merchant: _merchant.text.trim().isEmpty
              ? null
              : _merchant.text.trim(),
          occurredAt: _occurredAt,
        );
      }
      refreshFinancialData(ref);
      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _type == TransactionType.expense
                  ? 'Expense logged. Your ledger is up to date.'
                  : 'Income added. Nice work.',
            ),
          ),
        );
      }
    } catch (error) {
      if (mounted) setState(() => _error = '$error');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final categories = ref.watch(categoriesProvider);
    final profile = ref.watch(profileProvider).value;
    final currency = profile?.currencyCode ?? 'INR';
    final filtered =
        categories.value
            ?.where(
              (c) => _type == TransactionType.expense
                  ? c.kind == CategoryKind.expense
                  : c.kind == CategoryKind.income,
            )
            .toList() ??
        [];

    return Padding(
      padding: EdgeInsets.fromLTRB(
        22,
        12,
        22,
        MediaQuery.viewInsetsOf(context).bottom + 22,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 44,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.line,
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.existing == null
                          ? 'Log money movement'
                          : 'Edit entry',
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _scanning ? null : _scanReceipt,
                    icon: _scanning
                        ? const SizedBox(
                            width: 14,
                            height: 14,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.ink,
                            ),
                          )
                        : const Icon(Icons.document_scanner_outlined, size: 18),
                    label: Text(_scanning ? 'Reading...' : 'Scan receipt'),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                'One clear entry now keeps the monthly picture honest later.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: _TypeToggle(
                      selected: _type,
                      onChanged: (value) => setState(() {
                        _type = value;
                        _categoryId = null;
                      }),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _amount,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                style: Theme.of(context).textTheme.headlineMedium,
                decoration: InputDecoration(
                  labelText: 'Amount',
                  prefixText: '${currencySymbol(currency)} ',
                  hintText: '0.00',
                ),
                validator: (value) {
                  final minor = parseMinorAmount(value ?? '');
                  if (minor == null || minor <= 0) return 'Enter an amount';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _description,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(labelText: 'Description'),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? 'Add a label'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _merchant,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Merchant (optional)',
                ),
              ),
              const SizedBox(height: 12),
              categories.when(
                data: (_) => DropdownButtonFormField<int>(
                  initialValue: _categoryId,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'Category'),
                  items: [
                    for (final category in filtered)
                      DropdownMenuItem(
                        value: category.id,
                        child: Row(
                          children: [
                            CategoryGlyph(
                              icon: category.icon,
                              color: category.colorHex,
                              size: 28,
                            ),
                            const SizedBox(width: 10),
                            Text(category.name),
                          ],
                        ),
                      ),
                  ],
                  onChanged: (value) => setState(() => _categoryId = value),
                ),
                loading: () => const LinearProgressIndicator(minHeight: 2),
                error: (error, _) => AppErrorCard(error: error),
              ),
              const SizedBox(height: 12),
              InkWell(
                onTap: _pickDate,
                borderRadius: BorderRadius.circular(14),
                child: InputDecorator(
                  decoration: const InputDecoration(labelText: 'When'),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_today_rounded, size: 17),
                      const SizedBox(width: 9),
                      Text(weekdayDate(_occurredAt)),
                      const Spacer(),
                      const Icon(Icons.expand_more_rounded, size: 18),
                    ],
                  ),
                ),
              ),
              if (_error != null) ...[
                const SizedBox(height: 14),
                AppErrorCard(error: _error!),
              ],
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _saving ? null : _save,
                  icon: _saving
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.white,
                          ),
                        )
                      : const Icon(Icons.check_rounded),
                  label: Text(
                    _saving
                        ? 'Saving...'
                        : widget.existing == null
                        ? 'Save entry'
                        : 'Save changes',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TypeToggle extends StatelessWidget {
  const _TypeToggle({required this.selected, required this.onChanged});

  final TransactionType selected;
  final ValueChanged<TransactionType> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.paperDeep,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          for (final type in const [
            TransactionType.expense,
            TransactionType.income,
          ])
            Expanded(
              child: InkWell(
                onTap: () => onChanged(type),
                borderRadius: BorderRadius.circular(10),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: selected == type
                        ? (type == TransactionType.expense
                              ? AppColors.coral
                              : AppColors.mint)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    type == TransactionType.expense ? 'Expense' : 'Income',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: AppColors.ink,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
