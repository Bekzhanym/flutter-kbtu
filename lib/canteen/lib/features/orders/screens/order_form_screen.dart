import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/api/api_exception.dart';
import 'package:kbtu_canteen/core/api/api_exception_message.dart';
import 'package:kbtu_canteen/core/format/money_format.dart';
import 'package:kbtu_canteen/core/format/time_format.dart';
import 'package:kbtu_canteen/core/l10n/l10n_context.dart';
import 'package:kbtu_canteen/core/snackbar/app_snackbar.dart';
import 'package:kbtu_canteen/core/widgets/confirm_dialog.dart';
import 'package:kbtu_canteen/features/menu/models/meal_model.dart';
import 'package:kbtu_canteen/features/orders/models/order_model.dart';
import 'package:kbtu_canteen/features/orders/providers/orders_provider.dart';
import 'package:kbtu_canteen/features/orders/validation/order_validators.dart';
import 'package:kbtu_canteen/features/orders/widgets/pickup_fields.dart';
import 'package:kbtu_canteen/features/orders/widgets/quantity_stepper.dart';
import 'package:provider/provider.dart';

class OrderFormScreen extends StatefulWidget {
  const OrderFormScreen({super.key, this.meal, this.initial});

  final Meal? meal;
  final Order? initial;

  @override
  State<OrderFormScreen> createState() => _OrderFormScreenState();
}

class _OrderFormScreenState extends State<OrderFormScreen> {
  final _form = GlobalKey<FormState>();
  late final Order? _initial = widget.initial;
  late int _quantity = _initial?.quantity ?? 1;
  late bool _tomorrow = _isTomorrow(_initial?.pickupAt);
  late TimeOfDay? _time = switch (_initial?.pickupAt) {
    final at? => TimeOfDay.fromDateTime(at),
    null => null,
  };
  late final _timeText = TextEditingController(text: _initial?.pickupAt.hm);
  late final _comment = TextEditingController(text: _initial?.comment ?? '');

  bool get _isEdit => _initial != null;

  static bool _isTomorrow(DateTime? at) {
    if (at == null) return false;
    return at.daysFrom(DateTime.now()) == 1;
  }

  DateTime? get _pickupAt {
    final t = _time;
    if (t == null) return null;
    final now = DateTime.now();
    return DateTime(
      now.year,
      now.month,
      now.day + (_tomorrow ? 1 : 0),
      t.hour,
      t.minute,
    );
  }

  String? get _commentValue {
    final v = _comment.text.trim();
    return v.isEmpty ? null : v;
  }

  bool get _dirty =>
      _quantity != (_initial?.quantity ?? 1) ||
      _pickupAt != _initial?.pickupAt ||
      _commentValue != _initial?.comment;

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _time ?? const TimeOfDay(hour: 12, minute: 30),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _time = picked;
      _timeText.text = picked.format(context);
    });
  }

  Future<void> _save() async {
    final at = _pickupAt;
    if (!(_form.currentState?.validate() ?? false) || at == null) return;
    final orders = context.read<OrdersProvider>();
    try {
      final saved = switch ((_initial, widget.meal)) {
        (final o?, _) => await orders.update(
          o.copyWith(
            quantity: _quantity,
            pickupAt: at,
            comment: () => _commentValue,
          ),
        ),
        (null, final m?) => await orders.create(
          Order.draft(
            mealId: m.id,
            quantity: _quantity,
            pickupAt: at,
            createdAt: DateTime.now(),
            comment: _commentValue,
          ),
          m,
        ),
        (null, null) => null,
      };
      if (!mounted) return;
      Navigator.of(context).pop(saved);
    } on ApiException catch (e) {
      if (!mounted) return;
      final l10n = context.l10n;
      AppSnackbar.of(context).error(l10n.notSaved(e.message(l10n)));
    }
  }

  Future<void> _onPop(bool didPop, Order? result) async {
    if (didPop) return;
    final leave = await showConfirmDialog(
      context,
      title: context.l10n.discardTitle,
      message: context.l10n.discardText,
      confirmLabel: context.l10n.discard,
    );
    if (leave && mounted) Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _timeText.dispose();
    _comment.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final saving = context.select<OrdersProvider, bool>((p) => p.saving);
    return ListenableBuilder(
      listenable: _comment,
      builder: (context, _) => PopScope<Order>(
        canPop: !_dirty,
        onPopInvokedWithResult: _onPop,
        child: Scaffold(
          appBar: AppBar(
            title: Text(_isEdit ? l10n.changeOrder : l10n.newOrder),
          ),
          body: Form(
            key: _form,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: ListView(
              padding: const EdgeInsets.all(16),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              children: [
                _dishTile(),
                const SizedBox(height: 16),
                QuantityStepper(
                  value: _quantity,
                  onChanged: (v) => setState(() => _quantity = v),
                ),
                const SizedBox(height: 16),
                PickupFields(
                  tomorrow: _tomorrow,
                  onDayChanged: (v) => setState(() => _tomorrow = v),
                  timeText: _timeText,
                  onPickTime: _pickTime,
                  validator: (_) => OrderValidators.pickup(
                    l10n,
                    _pickupAt,
                    DateTime.now(),
                    unchanged: _initial?.pickupAt,
                  ),
                ),
                const SizedBox(height: 16),
                _commentField(),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: saving ? null : _save,
                  child: Text(_isEdit ? l10n.saveChanges : l10n.placeOrder),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _dishTile() {
    final meal = widget.meal;
    final price = meal?.price;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.restaurant_menu),
      title: Text(meal?.name ?? context.l10n.dishNumber('${_initial?.mealId}')),
      subtitle: price == null
          ? null
          : Text('${price.tenge} × $_quantity = ${(price * _quantity).tenge}'),
    );
  }

  Widget _commentField() => TextFormField(
    controller: _comment,
    validator: (v) => OrderValidators.comment(context.l10n, v),
    maxLines: 3,
    maxLength: OrderValidators.commentMax,
    textInputAction: TextInputAction.done,
    onTapOutside: (_) => FocusScope.of(context).unfocus(),
    decoration: InputDecoration(
      labelText: context.l10n.kitchenComment,
      hintText: context.l10n.optional,
      alignLabelWithHint: true,
      border: const OutlineInputBorder(),
    ),
  );
}
