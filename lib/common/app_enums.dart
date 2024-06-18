enum IdType {
  ghanaCard("GHANA CARD"),
  passport("PASSPORT");

  const IdType(this.name);
  final String name;
}

enum OrderAction {
  payment("PAYMENT"),
  track("TRACK"),
  updateAddress("ADDRESS"),
  cancel("CANCEL"),
  selected("SELECTED"),
  share("SHARE");

  const OrderAction(this.name);
  final String name;
}

enum ProductAction {
  add("add"),
  subtract("subtract"),
  custom("custom");

  const ProductAction(this.name);
  final String name;
}

enum PaymentTypes {
  card("CARD"),
  mobileMoney("MOBILE_MONEY"),
  cash("CASH");

  const PaymentTypes(this.name);
  final String name;
}

enum OrderStatus {
  pending("PENDING"),
  completed("COMPLETED"),
  inProgress("IN_PROGRESS");

  const OrderStatus(this.name);
  final String name;
}

enum PaymentStatus {
  pending("PENDING"),
  success("SUCCESS"),
  failed("FAILED");

  const PaymentStatus(this.name);
  final String name;
}

enum InvoiceStatus {
  draft("DRAFT"),
  pending("PENDING"),
  issued("ISSUED"),
  partiallyPaid("PARTIALLY_PAID"),
  overDue("OVERDUE"),
  cancelled("CANCELLED"),
  paid("PAID");

  const InvoiceStatus(this.name);
  final String name;
}
