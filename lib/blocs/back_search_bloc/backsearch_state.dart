part of 'backsearch_bloc.dart';

@immutable
sealed class BacksearchState {}

final class BacksearchInitial extends BacksearchState {}

final class BacksearchSuccess extends BacksearchState {
  final List<ProductModel> products;

  BacksearchSuccess(this.products);
}

final class BacksearchError extends BacksearchState {}

final class BacksearchLoading extends BacksearchState {}

final class BackSearchEmpty extends BacksearchState {}
