enum OrderStatus {
  placed,
  ready,
  collected,
  cancelled;

  bool get isActive => this == placed || this == ready;
}
