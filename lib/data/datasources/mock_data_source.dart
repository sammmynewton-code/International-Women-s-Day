import '../models/cart_item_model.dart';
import '../models/home_item_model.dart';
import '../models/user_model.dart';
import '../models/wishlist_item_model.dart';

abstract class MockDataSource {
  Future<UserModel> getUserProfile();
  Future<List<CartItemModel>> getCartItems();
  Future<List<HomeItemModel>> getHomeItems();
  Future<List<WishlistItemModel>> getWishlistItems();
}

class MockDataSourceImpl implements MockDataSource {
  @override
  Future<List<CartItemModel>> getCartItems() async {
    // Return mock data mimicking Stitch Cart screen
    return [
      const CartItemModel(
        id: '1',
        name: 'Lavender Essential Oil',
        price: 15.99,
        quantity: 2,
        imageUrl: 'assets/lavender.png',
      ),
      const CartItemModel(
        id: '2',
        name: 'Yoga Mat',
        price: 35.00,
        quantity: 1,
        imageUrl: 'assets/yoga_mat.png',
      ),
    ];
  }

  @override
  Future<List<HomeItemModel>> getHomeItems() async {
     // Return mock data for Home screen
     return [
      const HomeItemModel(
        id: '1',
        title: 'Morning Meditation',
        description: 'Start your day with clarity.',
        category: 'Meditation',
        imageUrl: 'assets/meditation.png',
      ),
      const HomeItemModel(
        id: '2',
        title: 'Evening Relax',
        description: 'Unwind before bed.',
        category: 'Relaxation',
        imageUrl: 'assets/relax.png',
      ),
    ];
  }

  @override
  Future<UserModel> getUserProfile() async {
     // Return mock data for Profile
     return const UserModel(
        id: 'u1',
        name: 'Jane Doe',
        email: 'jane.doe@example.com',
        profileImageUrl: 'assets/profile.png'
     );
  }

  @override
  Future<List<WishlistItemModel>> getWishlistItems() async {
    // Return mock data for Wishlist
     return [
      const WishlistItemModel(
        id: 'w1',
        name: 'Silk Sleep Mask',
        price: 25.0,
        imageUrl: 'assets/sleep_mask.png',
      ),
      const WishlistItemModel(
        id: 'w2',
        name: 'Aromatherapy Diffuser',
        price: 45.0,
        imageUrl: 'assets/diffuser.png',
      ),
     ];
  }
}
