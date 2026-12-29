import 'package:material_ui/material_ui.dart';
import 'package:plant_link/models/seller_order_model.dart';
import 'package:plant_link/widgets/home_page_header_widget.dart';

const List<SellerOrderModel> recentOrders = [
  SellerOrderModel(
    id: 'PL-2001',
    buyerName: 'Aarav Shrestha',
    time: 'Today, 12:56 PM',
    items: 2,
    total: 1700,
  ),
  SellerOrderModel(
    id: 'PL-2002',
    buyerName: 'Salina Shrestha',
    time: 'Today, 11:56 PM',
    items: 4,
    total: 2700,
  ),
];

class SellerHomePage extends StatelessWidget {
  const new({super.key});

  Widget _statCard(IconData icon, String number, String label, Color color) {
    return Expanded(
      child: Card(
        color: Colors.white,
        child: ListTile(
          leading: Container(
            padding: const .all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15), //light bg
              borderRadius: .circular(8),
            ),
            child: Icon(
              icon,
              color: color,
            ),
          ),
          title: Text(
            number,
            style: const TextStyle(fontSize: 19, fontWeight: .bold),
          ),
          subtitle: Text(label, style: const TextStyle(fontSize: 11)),
        ),
      ),
    );
  }

  Widget _orderCard(SellerOrderModel order) {
    return Card(
      color: Colors.white,
      margin: const .only(bottom: 12),
      child: Padding(
        padding: const .all(14),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(order.id),
                  Text(
                    order.buyerName,
                    style: const TextStyle(fontWeight: .bold),
                  ),
                  Text('${order.time} ${order.items}items'),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: .end,
              children: [
                Container(
                  padding: const .symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF4C2),
                    borderRadius: .circular(15),
                  ),
                  child: Text(order.status),
                ),
                const SizedBox(
                  height: 14,
                ),
                Text('Rs ${order.total}'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Column(
        children: [
          TopBarHomePage(
            Icons.add,
            'Add plant',
            Icons.notifications_none,
            'Notificactions',
          ),
          Expanded(
            child: ListView(
              padding: const .all(16),
              children: [
                const Text(
                  'Business Overview',
                  style: TextStyle(fontSize: 19, fontWeight: .bold),
                ),
                const SizedBox(
                  height: 12,
                ),
                Row(
                  children: [
                    _statCard(
                      Icons.shopping_bag_outlined,
                      '9',
                      'Total Plants',
                      Colors.green,
                    ),
                    _statCard(
                      Icons.access_time,
                      '5',
                      'Pending Order',
                      Colors.orange,
                    ),
                  ],
                ),
                Row(
                  children: [
                    _statCard(
                      Icons.inventory_2_outlined,
                      '2',
                      'Processing',
                      Colors.blue,
                    ),
                    _statCard(
                      Icons.chat_bubble_outline,
                      '3',
                      'Unread Chat',
                      Colors.pink,
                    ),
                  ],
                ),
                const SizedBox(
                  height: 24,
                ),
                const Text(
                  'Rececnt Orders',
                  style: TextStyle(fontSize: 19, fontWeight: .bold),
                ),
                const SizedBox(height: 12),
                for (final order in recentOrders) _orderCard(order),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
