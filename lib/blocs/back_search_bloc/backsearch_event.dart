part of 'backsearch_bloc.dart';

@immutable
sealed class BacksearchEvent {}

final class BackGetAllData extends BacksearchEvent {}

final class Backsearch extends BacksearchEvent {
  final String query;

  Backsearch(this.query);
}
