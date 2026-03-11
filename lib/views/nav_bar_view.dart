import 'package:e_commerce/blocs/product_bloc/product_bloc.dart';
import 'package:e_commerce/core/config/di.dart';
import 'package:e_commerce/services/product_service.dart';
import 'package:e_commerce/views/account_view.dart';
import 'package:e_commerce/views/cart_view.dart';
import 'package:e_commerce/views/home_view.dart';
import 'package:e_commerce/views/saved_item_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NavBarView extends StatefulWidget {
  const NavBarView({super.key});

  @override
  State<NavBarView> createState() => _NavBarViewState();
}

class _NavBarViewState extends State<NavBarView> {
  int currentPage = 0;
  final List<Widget> pages = [
    HomeView(),
    SavedItemView(),
    CartView(),
    AccountView(),
  ];
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ProductBloc(getIt.get<ProductService>())..add(GetAllProducts()),
      child: Scaffold(
        body: pages[currentPage],
        bottomNavigationBar: NavigationBar(
          selectedIndex: currentPage,
          onDestinationSelected: (index) {
            setState(() {
              currentPage = index;
            });
          },
          destinations: [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.favorite_outline),
              selectedIcon: Icon(Icons.favorite),
              label: 'saved',
            ),
            NavigationDestination(
              icon: Icon(Icons.shopping_cart_outlined),
              selectedIcon: Icon(Icons.shopping_cart),
              label: 'cart',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Account',
            ),
          ],
        ),
      ),
    );
  }
}
