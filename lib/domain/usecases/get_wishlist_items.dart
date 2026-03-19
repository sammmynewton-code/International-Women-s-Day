import '../../core/usecases/usecase.dart';
import '../entities/wishlist_item.dart';
import '../repositories/wishlist_repository.dart';

class GetWishlistItems implements UseCase<List<WishlistItem>, NoParams> {
  final WishlistRepository repository;

  GetWishlistItems(this.repository);

  @override
  Future<List<WishlistItem>> call(NoParams params) async {
    return await repository.getWishlistItems();
  }
}
