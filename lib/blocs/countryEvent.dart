import 'package:equatable/equatable.dart';

abstract class CountryEvent extends Equatable {
  const CountryEvent();

  @override
  List<Object?> get props => [];
}

class FetchCountries extends CountryEvent {
  const FetchCountries();
}

class SearchCountry extends CountryEvent {
  final String query;
  const SearchCountry(this.query);
}

