class OrderStageItem {
  String? type;
  String? name;
  String? info;
  bool? isFilled;

  OrderStageItem({
    required this.name,
    required this.isFilled,
    this.info,
    this.type,
  });
}
