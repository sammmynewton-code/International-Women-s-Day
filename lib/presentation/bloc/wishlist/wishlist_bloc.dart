import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../domain/usecases/get_wishlist_items.dart';
import 'wishlist_event.dart';
import 'wishlist_state.dart';

class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
  final GetWishlistItems getWishlistItems;

  WishlistBloc({required this.getWishlistItems}) : super(WishlistInitial()) {
    on<LoadWishlist>((event, emit) async {
      emit(WishlistLoading());
      try {
        final items = await getWishlistItems(NoParams());
        emit(WishlistLoaded(items));
      } catch (e) {
        emit(WishlistError(e.toString()));
      }
    });
  }
}
