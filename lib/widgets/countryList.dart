import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/countryBloc.dart';
import '../blocs/countryEvent.dart';
import '../blocs/countryState.dart';
import '../widgets/countryListItem.dart';
import 'searchBarWidget.dart';

class CountryList extends StatelessWidget {
  const CountryList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SearchBarWidget(),
        Expanded(
          child: BlocBuilder<CountryBloc, CountryState>(
            builder: (context, state) {
              if (state is CountryLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is CountrySuccess) {
                return _buildRefreshIndicator(context, state);
              } else if (state is CountryError) {
                return _buildErrorWidget(state.errorMessage, context);
              } else {
                return const Center(child: Text('No countries loaded'));
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildRefreshIndicator(BuildContext context, CountrySuccess state) {
    return RefreshIndicator(
      onRefresh: () async {
        // Trigger the bloc to fetch countries again
        context.read<CountryBloc>().add(const FetchCountries());
        // Wait until the fetch completes (optional: you could await a bloc stream if needed)
        await Future.delayed(const Duration(seconds: 1));
      },
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: state.countries.length,
        itemBuilder: (context, index) {
          final country = state.countries[index];
          return CountryListItem(country: country);
        },
      ),
    );
  }

  Widget _buildErrorWidget(String message, BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: Colors.red[400]),
          const SizedBox(height: 16),
          const Text(
            'Error loading countries',
            style: TextStyle(fontSize: 18, color: Colors.red),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: const TextStyle(fontSize: 14, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              context.read<CountryBloc>().add(const FetchCountries());
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
