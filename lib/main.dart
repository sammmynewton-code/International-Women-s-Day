import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/datasources/mock_data_source.dart';
import 'data/repositories/cart_repository_impl.dart';
import 'data/repositories/home_repository_impl.dart';
import 'data/repositories/user_repository_impl.dart';
import 'data/repositories/wishlist_repository_impl.dart';
import 'domain/usecases/get_cart_items.dart';
import 'domain/usecases/get_home_items.dart';
import 'domain/usecases/get_total_price.dart';
import 'domain/usecases/get_user_profile.dart';
import 'domain/usecases/get_wishlist_items.dart';
import 'presentation/bloc/cart/cart_bloc.dart';
import 'presentation/bloc/home/home_bloc.dart';
import 'presentation/bloc/profile/profile_bloc.dart';
import 'presentation/bloc/wishlist/wishlist_bloc.dart';
import 'presentation/screens/cart_screen.dart';
import 'presentation/screens/home_screen.dart';
import 'presentation/screens/user_profile_screen.dart';
import 'presentation/screens/wishlist_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Dependency Injection (simplified for this task)
    final mockDataSource = MockDataSourceImpl();
    final userRepository = UserRepositoryImpl(mockDataSource);
    final cartRepository = CartRepositoryImpl(mockDataSource);
    final homeRepository = HomeRepositoryImpl(mockDataSource);
    final wishlistRepository = WishlistRepositoryImpl(mockDataSource);

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => ProfileBloc(getUserProfile: GetUserProfile(userRepository)),
        ),
        BlocProvider(
          create: (_) => CartBloc(
            getCartItems: GetCartItems(cartRepository),
            getTotalPrice: GetTotalPrice(cartRepository),
          ),
        ),
        BlocProvider(
          create: (_) => HomeBloc(getHomeItems: GetHomeItems(homeRepository)),
        ),
        BlocProvider(
          create: (_) => WishlistBloc(getWishlistItems: GetWishlistItems(wishlistRepository)),
        ),
      ],
      child: MaterialApp(
        title: 'Stitch Flutter App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          fontFamily: 'Plus Jakarta Sans',
          primaryColor: const Color(0xFFE31651),
        ),
        initialRoute: '/home',
        routes: {
          '/profile': (context) => const UserProfileScreen(),
          '/home': (context) => const HomeScreen(),
          '/cart': (context) => const CartScreen(),
          '/wishlist': (context) => const WishlistScreen(),
        },
      ),
    );
  }
}
