import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:plant_link/cubit/order_cubit.dart';
import 'package:plant_link/models/order_model.dart';
import 'package:plant_link/utils/app_assets.dart';
import 'package:plant_link/widgets/app_colors_widget.dart';

const List<OrderModel> dummyOrders = [
  OrderModel(
    id: 1001,
    plantName: 'Syngonuim',
    imagePath: AppAssets.syngonium,
    nursery: 'Kathmandu Nursery',
    quantity: 1,
    pot: 'ceramic pot',
    total: 1450,
    status: 'Processing',
  ),
  OrderModel(
    id: 1002,
    plantName: 'Red Rose',
    imagePath: AppAssets.redRose,
    nursery: 'Kathmandu Nursery',
    quantity: 3,
    pot: 'ceramic pot',
    total: 3000,
    status: 'Processing',
  ),
];

class OrderPage extends StatelessWidget {
  const new({super.key});
  static const statuses = [
    'All',
    'Pending',
    'Processing',
    'Shipping',
    'Delivered',
  ];

  Widget _orderCard(OrderModel order) {
    return Card(
      color: Colors.white,
      margin: const .only(bottom: 24),
      clipBehavior: .antiAlias,
      child: Column(
        children: [
          ListTile(
            title: Text('ORDER ${order.id}'),
            trailing: Chip(
              label: Text(order.status),
              backgroundColor: Color(0xFFB3E1F2),
              side: BorderSide.none,
            ),
          ),
          const Divider(
            height: 1,
          ),
          ListTile(
            contentPadding: const .all(16),
            leading: ClipRRect(
              borderRadius: .circular(8),
              child: Image.asset(
                order.imagePath,
                width: 56,
                height: 56,
                fit: BoxFit.cover,
              ),
            ),
            title: Text(
              order.plantName,
              style: const TextStyle(fontWeight: .w700),
            ),
            subtitle: Text(
              '${order.nursery}\nQty: ${order.quantity} with ${order.pot}',
            ),
          ),
          ColoredBox(
            color: AppColorsWidget.headerBackground,
            child: ListTile(
              title: const Text('Total:'),
              subtitle: Text(
                '${order.total}',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: AppColorsWidget.primary,
                ),
              ),
              trailing: OutlinedButton(
                onPressed: () {},
                child: const Text('View Detail: '),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OrderCubit(),
      child: SafeArea(
        child: BlocBuilder<OrderCubit, String>(
          builder: (context, selected) {
            final orders = dummyOrders
                .where((order) => selected == 'All' || order.status == selected)
                .toList();

            return Column(
              children: [
                const Padding(
                  padding: .all(16),
                  child: Text(
                    'Orders',
                    style: TextStyle(fontSize: 22, fontWeight: .w700),
                  ),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      for (final status in statuses)
                        Padding(
                          padding: const .only(right: 8),
                          child: ChoiceChip(
                            label: Text(status),
                            selected: selected == status,
                            showCheckmark: false,
                            selectedColor: AppColorsWidget.primary,
                            labelStyle: TextStyle(
                              color: selected == status
                                  ? Colors.white
                                  : AppColorsWidget.textDark,
                            ),
                            onSelected: (_) =>
                                context.read<OrderCubit>().select(status),
                          ),
                        ),
                    ],
                  ),
                ),
                Expanded(
                  child: orders.isEmpty
                      ? const Center(child: Text('No irders found'))
                      : ListView(
                          padding: const EdgeInsets.all(16),
                          children: [
                            for (final order in orders) _orderCard(order),
                          ],
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
