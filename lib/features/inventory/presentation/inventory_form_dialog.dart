import 'package:fluent_ui/fluent_ui.dart' as fluent;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/constants/enums.dart';
import '../../../core/database/app_database.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/providers/database_providers.dart';
import '../../../core/widgets/app_form.dart';
import '../../../core/widgets/app_info_bar.dart';

/// Adds or edits an inventory / asset item.
Future<void> showInventoryFormDialog(
  BuildContext context,
  WidgetRef ref, {
  InventoryItem? existing,
}) {
  return fluent.showDialog<void>(
    context: context,
    builder: (_) => _InventoryFormDialog(existing: existing),
  );
}

class _InventoryFormDialog extends ConsumerStatefulWidget {
  const _InventoryFormDialog({this.existing});
  final InventoryItem? existing;

  @override
  ConsumerState<_InventoryFormDialog> createState() =>
      _InventoryFormDialogState();
}

class _InventoryFormDialogState extends ConsumerState<_InventoryFormDialog> {
  late final TextEditingController _name;
  late final TextEditingController _quantity;
  late final TextEditingController _price;
  late final TextEditingController _notes;
  late String _category;
  late AssetCondition _condition;
  String? _roomNo;
  DateTime? _purchaseDate;
  bool _saving = false;

  bool get _isEdit => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final it = widget.existing;
    _name = TextEditingController(text: it?.itemName ?? '');
    _quantity = TextEditingController(text: '${it?.quantity ?? 1}');
    _price = TextEditingController(
        text: it?.purchasePrice == null ? '' : it!.purchasePrice!.toStringAsFixed(0));
    _notes = TextEditingController(text: it?.notes ?? '');
    _category = it?.category ?? AppConstants.inventoryCategories.first;
    _condition = it?.condition ?? AssetCondition.good;
    _roomNo = it?.assignedRoomNo;
    _purchaseDate = it?.purchaseDate;
  }

  @override
  void dispose() {
    _name.dispose();
    _quantity.dispose();
    _price.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    final repo = ref.read(inventoryRepositoryProvider);
    final qty = int.tryParse(_quantity.text.trim()) ?? 1;
    final price = double.tryParse(_price.text.trim());
    try {
      if (_isEdit) {
        await repo.updateItem(
          widget.existing!,
          itemName: _name.text,
          category: _category,
          quantity: qty,
          condition: _condition,
          assignedRoomNo: _roomNo,
          purchaseDate: _purchaseDate,
          purchasePrice: price,
          notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
        );
      } else {
        await repo.addItem(
          itemName: _name.text,
          category: _category,
          quantity: qty,
          condition: _condition,
          assignedRoomNo: _roomNo,
          purchaseDate: _purchaseDate,
          purchasePrice: price,
          notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
        );
      }
      if (!mounted) return;
      Navigator.of(context).pop();
      AppInfo.success(context, _isEdit ? 'Item updated.' : 'Item added.');
    } on ValidationException catch (e) {
      if (mounted) AppInfo.error(context, e.message);
    } catch (e) {
      if (mounted) AppInfo.error(context, '$e');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final rooms = ref.watch(roomsOccupancyStreamProvider).asData?.value ?? [];
    return fluent.ContentDialog(
      constraints: const BoxConstraints(maxWidth: 520, maxHeight: 640),
      title: Text(_isEdit ? 'Edit Item' : 'Add Item'),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LabeledField(
              label: 'Item Name',
              isRequired: true,
              child: fluent.TextBox(controller: _name),
            ),
            FormRow(
              left: LabeledField(
                label: 'Category',
                child: fluent.ComboBox<String>(
                  isExpanded: true,
                  value: _category,
                  items: [
                    for (final c in AppConstants.inventoryCategories)
                      fluent.ComboBoxItem(value: c, child: Text(c)),
                  ],
                  onChanged: (v) => setState(() => _category = v ?? _category),
                ),
              ),
              right: LabeledField(
                label: 'Quantity',
                child: fluent.TextBox(
                    controller: _quantity, keyboardType: TextInputType.number),
              ),
            ),
            FormRow(
              left: LabeledField(
                label: 'Condition',
                child: fluent.ComboBox<AssetCondition>(
                  isExpanded: true,
                  value: _condition,
                  items: [
                    for (final c in AssetCondition.values)
                      fluent.ComboBoxItem(value: c, child: Text(c.label)),
                  ],
                  onChanged: (v) => setState(() => _condition = v ?? _condition),
                ),
              ),
              right: LabeledField(
                label: 'Assigned Room',
                child: fluent.ComboBox<String?>(
                  isExpanded: true,
                  value: _roomNo,
                  placeholder: const Text('None'),
                  items: [
                    const fluent.ComboBoxItem(value: null, child: Text('None')),
                    for (final r in rooms)
                      fluent.ComboBoxItem(
                          value: r.room.roomNo,
                          child: Text('Room ${r.room.roomNo}')),
                  ],
                  onChanged: (v) => setState(() => _roomNo = v),
                ),
              ),
            ),
            FormRow(
              left: LabeledField(
                label: 'Purchase Date',
                child: fluent.DatePicker(
                  selected: _purchaseDate ?? DateTime.now(),
                  onChanged: (d) => setState(() => _purchaseDate = d),
                ),
              ),
              right: LabeledField(
                label: 'Purchase Price',
                child: fluent.TextBox(
                    controller: _price, keyboardType: TextInputType.number),
              ),
            ),
            LabeledField(
              label: 'Notes',
              child: fluent.TextBox(controller: _notes, maxLines: 2),
            ),
          ],
        ),
      ),
      actions: [
        fluent.Button(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        fluent.FilledButton(
          onPressed: _saving ? null : _save,
          child: Text(_isEdit ? 'Save Changes' : 'Add Item'),
        ),
      ],
    );
  }
}
