import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../domain/usecases/get_cart_items.dart';
import '../../../../domain/usecases/get_total_price.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final GetCartItems getCartItems;
  final GetTotalPrice getTotalPrice;

  CartBloc({required this.getCartItems, required this.getTotalPrice}) : super(CartInitial()) {
    on<LoadCart>((event, emit) async {
      emit(CartLoading());
      try {
        final items = await getCartItems(NoParams());
        final price = await getTotalPrice(NoParams());
        emit(CartLoaded(items: items, totalPrice: price));
      } catch (e) {
        emit(CartError(e.toString()));
      }
    });
  }
}
