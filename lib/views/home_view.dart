import 'package:e_commerce/blocs/back_search_bloc/backsearch_bloc.dart';
import 'package:e_commerce/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:e_commerce/blocs/product_bloc/product_bloc.dart';
import 'package:e_commerce/views/search_view.dart';
import 'package:e_commerce/widgets/product_card.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  ScrollController scrollController = ScrollController();
  bool _listenerAdded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_listenerAdded) {
      scrollController.addListener(() {
        if (scrollController.position.pixels >=
            scrollController.position.maxScrollExtent - 200) {
          context.read<ProductBloc>().add(GetAllProducts());
        }
      });
      _listenerAdded = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Center(child: Text('Discover')),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications_none_outlined),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: SizedBox(
                  width: 260,
                  height: 50,
                  child: TextField(
                    readOnly: false,
                    controller: searchcontroller,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Color(0xffF9FAFB),
                      enabled: true,
                      label: Row(
                        children: [
                          Icon(Icons.search),
                          SizedBox(width: 4),
                          Text("Search Products..."),
                        ],
                      ),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xff99A1AF)),
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: 50,
                height: 50,
                child: FloatingActionButton(
                  backgroundColor: Color(0xff1A1A1A),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => BlocProvider(
                          create: (context) =>
                              BacksearchBloc()
                                ..add(Backsearch(searchcontroller.text)),
                          child: SearchView(),
                        ),
                      ),
                    );
                  },
                  child: Icon(Icons.filter_alt_outlined, color: Colors.white),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Container(
            height: 50,
            margin: EdgeInsets.symmetric(vertical: 8),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: 4,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {},
                  child: Container(
                    width: 90,
                    height: 36,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(1),
                    ),
                    child: Center(child: Text("T_SHIRT")),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<ProductBloc, ProductState>(
              builder: (context, state) {
                switch (state.productStatus) {
                  case ProductStatus.initial:
                    return Center(child: CircularProgressIndicator());
                  case ProductStatus.success:
                    {
                      if (state.products.isEmpty) {
                        return Center(child: Text("No Data"));
                      } else {
                        return GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                              ),
                          controller: scrollController,
                          itemCount: state.hasReachedMax
                              ? state.products.length
                              : state.products.length + 1,
                          itemBuilder: (context, index) {
                            if (index >= state.products.length) {
                              return Center(child: CircularProgressIndicator());
                            } else {
                              return ProductCard(
                                product: state.products[index],
                              );
                            }
                          },
                        );
                      }
                    }
                  case ProductStatus.failure:
                    return Center(
                      child: Text(state.errorMessage ?? "Error Message"),
                    );
                  case ProductStatus.loading:
                    {
                      if (state.products.isEmpty) {
                        return Center(child: CircularProgressIndicator());
                      } else {
                        return GridView.builder(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                              ),
                          controller: scrollController,
                          itemCount: state.hasReachedMax
                              ? state.products.length
                              : state.products.length + 1,
                          itemBuilder: (context, index) {
                            if (index >= state.products.length) {
                              return Center(child: CircularProgressIndicator());
                            } else {
                              return ProductCard(
                                product: state.products[index],
                              );
                            }
                          },
                        );
                      }
                    }
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
