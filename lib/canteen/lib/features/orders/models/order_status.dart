enum OrderStatus {
  placed('Placed'),
  ready('Ready'),
  collected('Collected'),
  cancelled('Cancelled');

  const OrderStatus(this.label);

  final String label;

  bool get isActive => this == placed || this == ready;
}
