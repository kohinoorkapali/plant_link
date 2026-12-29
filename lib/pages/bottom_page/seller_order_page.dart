import 'package:material_ui/material_ui.dart';
import 'package:plant_link/models/seller_order_model.dart';
import 'package:plant_link/pages/bottom_page/seller_home_page.dart';
import 'package:plant_link/widgets/app_colors_widget.dart';
import 'package:plant_link/widgets/search_bar_widget.dart';

class SellerOrderPage extends StatelessWidget {
  const new({super.key});

  Widget _chip(String label, bool selected) {
    return Padding(
      padding: const .only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        showCheckmark: false,
        selectedColor: AppColorsWidget.primary,
        labelStyle: TextStyle(
          color: selected ? Colors.white : AppColorsWidget.textDark,
        ),
        onSelected: (_) {},
      ),
    );
  }

  Widget _orderCard(SellerOrderModel order) {
    return Card(
      color: Colors.white,
      margin: const .only(bottom: 12),
      child: ListTile(
        title: Text(order.buyerName, style: const TextStyle(fontWeight: .bold)),
        subtitle: Text('${order.id}\n ${order.time} ${order.items} items'),
        trailing: Column(
          mainAxisAlignment: .center,
          crossAxisAlignment: .end,
          children: [
            Container(
              padding: const .symmetric(horizontal: 10, vertical: 2),
              decoration: BoxDecoration(
                color: Color(0xFFFFF4C2),
                borderRadius: .circular(8),
              ),
              child: Text(order.status),
            ),
            Text(
              'Rs ${order.total}',
              style: TextStyle(fontWeight: .bold),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox.expand(
        child: ListView(
          padding: .all(16),
          children: [
            Center(child: Text('Customer Orders', style: TextStyle(fontSize: 22, fontWeight: .bold)),),
            const SizedBox(height: 16),
            SearchBarWidget(onChanged: (value){}),
            const SizedBox(height: 16),
            SingleChildScrollView(
              scrollDirection: .horizontal,
              child: Row(
                children: [
                  _chip('All', true),
                  _chip('Pending', false),
                  _chip('Processing', false),
                  _chip('Shippin', false)
                ],
              ),
            ),
            const SizedBox(height: 16),
            for(final order in recentOrders) _orderCard(order),
          ],
        ),
      ),
    );
  }
}
