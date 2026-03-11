import 'package:e_commerce/blocs/favorite_bloc/favorite_bloc.dart';
import 'package:e_commerce/widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SavedItemView extends StatelessWidget {
  const SavedItemView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: context.read<FavoriteBloc>(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          title: Center(
            child: Text(
              'Saved Items',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 26,
                color: Color(0xff1A1A1A),
              ),
            ),
          ),
          actions: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.notifications_none_outlined),
            ),
          ],
        ),
        body: BlocBuilder<FavoriteBloc, FavoriteState>(
          builder: (context, state) {
            switch (state) {
              case FavoriteInitial():
                return Center(child: CircularProgressIndicator());
              case FavoriteLoaded():
                {
                  if (state.products.isEmpty) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.favorite_border_outlined,
                              size: 100,
                              color: Color(0xffB3B3B3),
                            ),
                            Text(
                              'No Saved Items!',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 20,
                              ),
                            ),
                            SizedBox(
                              width: 252,
                              child: Text(
                                'You don’t have any saved items. Go to home and add some.',
                                style: TextStyle(
                                  color: Color(0xff808080),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w400,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
                  } else {
                    return GridView.builder(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                      ),
                      itemCount: state.products.length,
                      itemBuilder: (context, index) {
                        return ProductCard(product: state.products[index]);
                      },
                    );
                  }
                }
            }
          },
        ),
      ),
    );
  }
}
