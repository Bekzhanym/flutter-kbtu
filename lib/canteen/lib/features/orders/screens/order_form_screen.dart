import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/api/api_exception.dart';
import 'package:kbtu_canteen/core/api/api_exception_message.dart';
import 'package:kbtu_canteen/core/format/money_format.dart';
import 'package:kbtu_canteen/core/format/time_format.dart';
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
    return at.dayLabel(DateTime.now()) == 'Tomorrow';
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
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Not saved. ${e.message}')));
    }
  }

  Future<void> _onPop(bool didPop, Order? result) async {
    if (didPop) return;
    final leave = await showConfirmDialog(
      context,
      title: 'Discard this order?',
      message: 'What you changed here will be lost.',
      confirmLabel: 'Discard',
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
    final saving = context.select<OrdersProvider, bool>((p) => p.saving);
    return ListenableBuilder(
      listenable: _comment,
      builder: (context, _) => PopScope<Order>(
        canPop: !_dirty,
        onPopInvokedWithResult: _onPop,
        child: Scaffold(
          appBar: AppBar(title: Text(_isEdit ? 'Change order' : 'New order')),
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
                  child: Text(_isEdit ? 'Save changes' : 'Place order'),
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
      title: Text(meal?.name ?? 'Dish #${_initial?.mealId}'),
      subtitle: price == null
          ? null
          : Text('${price.tenge} × $_quantity = ${(price * _quantity).tenge}'),
    );
  }

  Widget _commentField() => TextFormField(
    controller: _comment,
    validator: OrderValidators.comment,
    maxLines: 3,
    maxLength: OrderValidators.commentMax,
    textInputAction: TextInputAction.done,
    onTapOutside: (_) => FocusScope.of(context).unfocus(),
    decoration: const InputDecoration(
      labelText: 'Comment for the kitchen',
      hintText: 'Optional',
      alignLabelWithHint: true,
      border: OutlineInputBorder(),
    ),
  );
}
