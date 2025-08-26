import 'package:equatable/equatable.dart';
import '../models/country_dataModel.dart';

abstract class CountryState extends Equatable {
  const CountryState();

  @override
  List<Object?> get props => [];
}

class CountryInitial extends CountryState {}

class CountryLoading extends CountryState {}

class CountrySuccess extends CountryState {
  final List<Country> countries;

  const CountrySuccess(this.countries);

  @override
  List<Object?> get props => [countries];
}

class CountryError extends CountryState {
  final String errorMessage;

  const CountryError(this.errorMessage);

  @override
  List<Object?> get props => [errorMessage];
}

class SearchQueryUpdated extends CountryState {
  final String query;

  const SearchQueryUpdated(this.query);

  @override
  List<Object?> get props => [query];
}