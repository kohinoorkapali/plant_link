class OrderModel{
  final int id;
  final String plantName;
  final String imagePath;
  final String nursery;
  final int quantity;
  final String pot;
  final int total;
  final String status;
  const OrderModel({
    required this.id,
    required this.plantName,
    required this.imagePath,
    required this.nursery,
    required this.quantity,
    required this.pot,
    required this.total,
    required this.status
  });
}