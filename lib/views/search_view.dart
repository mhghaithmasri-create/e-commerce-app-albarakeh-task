import 'package:e_commerce/blocs/back_search_bloc/backsearch_bloc.dart';
import 'package:e_commerce/main.dart';
import 'package:e_commerce/widgets/product_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.white,
            title: Center(
              child: Text(
                'Search',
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
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: searchcontroller,
                        decoration: InputDecoration(
                          prefixIcon: Icon(
                            Icons.search,
                            color: Color(0xff99A1AF),
                          ),
                          suffixIcon: Icon(Icons.mic_rounded),
                          filled: true,
                          fillColor: Color(0xffF9FAFB),
                          hintText: 'Search Performs...',
                          hintStyle: TextStyle(color: Color(0xff99A1AF)),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xff99A1AF)),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    IconButton(
                      onPressed: () {
                        if (searchcontroller.text.isNotEmpty) {
                          context.read<BacksearchBloc>().add(
                            Backsearch(searchcontroller.text),
                          );
                        }
                      },
                      icon: Icon(Icons.search),
                      style: IconButton.styleFrom(
                        backgroundColor: Color(0xffF9FAFB),
                        foregroundColor: Color(0xff1A1A1A),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: BlocBuilder<BacksearchBloc, BacksearchState>(
                  builder: (context, state) {
                    if (state is BacksearchInitial) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (state is BacksearchLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state is BacksearchSuccess) {
                      if (state.products.isEmpty) {
                        return Center(child: Text('No Results Found!'));
                      }
                      return GridView.builder(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 8,
                        ),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                        ),
                        itemCount: state.products.length,
                        itemBuilder: (context, index) {
                          return ProductCard(product: state.products[index]);
                        },
                      );
                    } else if (state is BackSearchEmpty) {
                      return Column(
                        children: [
                          SizedBox(height: 150),
                          Icon(
                            Icons.search,
                            size: 100,
                            color: Color(0xffB3B3B3),
                          ),
                          Text(
                            'No Results Found!',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 20,
                            ),
                          ),
                          SizedBox(
                            width: 252,
                            child: Text(
                              'Try a similar word or something more general.',
                              style: TextStyle(
                                color: Color(0xff808080),
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ],
                      );
                    }

                    return Center(child: Text("Error"));
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
