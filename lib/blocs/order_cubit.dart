import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/menu_model.dart';

class OrderState {
  final Map<MenuModel, int> items;

  OrderState(this.items);

  OrderState copyWith(Map<MenuModel, int> newItems) {
    return OrderState(newItems);
  }
}

class OrderCubit extends Cubit<OrderState> {
  OrderCubit() : super(OrderState({}));

  void addToOrder(MenuModel menu) {
    final updated = Map<MenuModel, int>.from(state.items);
    updated[menu] = (updated[menu] ?? 0) + 1;
    emit(state.copyWith(updated));
  }

  void removeFromOrder(MenuModel menu) {
    final updated = Map<MenuModel, int>.from(state.items);
    updated.remove(menu);
    emit(state.copyWith(updated));
  }

  void updateQuantity(MenuModel menu, int qty) {
    final updated = Map<MenuModel, int>.from(state.items);
    if (qty <= 0) {
      updated.remove(menu);
    } else {
      updated[menu] = qty;
    }
    emit(state.copyWith(updated));
  }

  int getTotalPrice() {
    int total = 0;

    state.items.forEach((menu, qty) {
      total += menu.getDiscountedPrice() * qty;
    });

    // BONUS 10% DISKON
    if (total > 100000) {
      total = (total * 0.9).toInt();
    }

    return total;
  }

  void clearOrder() {
    emit(OrderState({}));
  }
}
