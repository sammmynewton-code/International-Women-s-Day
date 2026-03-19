import '../../domain/entities/cart_item.dart';
import '../../domain/repositories/cart_repository.dart';
import '../datasources/mock_data_source.dart';

class CartRepositoryImpl implements CartRepository {
  final MockDataSource dataSource;

  CartRepositoryImpl(this.dataSource);

  @override
  Future<List<CartItem>> getCartItems() async {
    return await dataSource.getCartItems();
  }

  @override
  Future<double> getTotalPrice() async {
    final items = await dataSource.getCartItems();
    return items.fold<double>(0, (sum, item) => sum + (item.price * item.quantity));
  }
}
