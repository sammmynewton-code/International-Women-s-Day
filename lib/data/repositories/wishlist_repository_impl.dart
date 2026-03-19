import '../../domain/entities/wishlist_item.dart';
import '../../domain/repositories/wishlist_repository.dart';
import '../datasources/mock_data_source.dart';

class WishlistRepositoryImpl implements WishlistRepository {
  final MockDataSource dataSource;

  WishlistRepositoryImpl(this.dataSource);

  @override
  Future<List<WishlistItem>> getWishlistItems() async {
    return await dataSource.getWishlistItems();
  }
}
