class SellerOrderModel{
  final String id;
  final String buyerName;
  final String time;
  final int items;
  final int total;
  final String status;

  const SellerOrderModel({
    required this.id,
    required this.buyerName,
    required this.time,
    required this.items,
    required this.total,
    this.status ='Pending',
  });
}
