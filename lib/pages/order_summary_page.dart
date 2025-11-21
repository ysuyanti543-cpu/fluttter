import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/order_cubit.dart';

class OrderSummaryPage extends StatelessWidget {
  const OrderSummaryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ringkasan Pesanan")),
      body: BlocBuilder<OrderCubit, OrderState>(
        builder: (context, state) {
          final total = context.read<OrderCubit>().getTotalPrice();

          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    children: state.items.entries.map((e) {
                      return ListTile(
                        title: Text(e.key.name),
                        subtitle: Text("Qty: ${e.value}"),
                        trailing: Text("Rp ${e.key.getDiscountedPrice() * e.value}"),
                      );
                    }).toList(),
                  ),
                ),
                const Divider(),
                Text(
                  "TOTAL: Rp $total",
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => context.read<OrderCubit>().clearOrder(),
                  child: const Text("Bersihkan Pesanan"),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
