import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/apiClient.dart';
import '../models/country_dataModel.dart';
import 'countryEvent.dart';
import 'countryState.dart';
import 'dart:developer' as dev;

class CountryBloc extends Bloc<CountryEvent, CountryState> {
  final apiClient _countryRepository;
  List<Country> _allCountries = [];
  String _currentQuery = '';

  CountryBloc({required apiClient countryRepository})
      : _countryRepository = countryRepository,
        super(CountryInitial()) {
    on<FetchCountries>(_onFetchCountries);
    on<SearchCountry>(_onSearchCountry);
  }

  Future<void> _onFetchCountries(
      FetchCountries event,
      Emitter<CountryState> emit,
      ) async {
    dev.log('Fetching countries...');
    emit(CountryLoading());
    try {
      _allCountries = await _countryRepository.getCountryList();
      emit(CountrySuccess(_allCountries));
    } catch (e) {
      emit(CountryError(_userFriendlyError(e.toString())));
    }
  }

  Future<void> _onSearchCountry(
      SearchCountry event,
      Emitter<CountryState> emit,
      ) async {
    _currentQuery = event.query;
    dev.log('Searching with query: $_currentQuery');
    emit(SearchQueryUpdated(_currentQuery));

    if (_currentQuery.isEmpty) {
      emit(CountrySuccess(_allCountries));
      return;
    }

    try {
      final filtered = await _countryRepository.getSearchCountry(_currentQuery);
      // dev.log('Search returned ${filtered.length} results');
      emit(CountrySuccess(filtered));
    } catch (e) {
      dev.log('Search error, falling back to client-side: $e');
      final lowerQuery = _currentQuery.toLowerCase();
      final filtered = _allCountries.where((c) {
        return c.name.toLowerCase().contains(lowerQuery) ||
            c.capital.toLowerCase().contains(lowerQuery) ||
            c.shortDescription.toLowerCase().contains(lowerQuery);
      }).toList();
      emit(CountrySuccess(filtered));
      emit(CountryError('Server search failed, using local filtering: $e'));
    }
  }

  String _userFriendlyError(String error) {
    if (error.contains('SocketException') ||
        error.contains('Network') ||
        error.contains('Unable to connect')) {
      return 'Failed to connect to the server. Please check your internet connection.';
    } else if (error.contains('HTTP')) {
      return 'Server error: $error';
    } else if (error.contains('Invalid response format')) {
      return 'Received invalid data from the server.';
    }
    return 'An error occurred while fetching countries.';
  }
}