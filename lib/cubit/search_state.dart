part of 'search_cubit.dart';

sealed class SearchState extends Equatable {
  const SearchState(this.names);
  final List<String> names;
  @override
  List<Object> get props => [names];
}

final class SearchInitial extends SearchState {
  SearchInitial(super.names);
}

final class SearchLoding extends SearchState {
  SearchLoding(super.names);
}
