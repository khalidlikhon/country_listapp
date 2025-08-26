import 'package:country_listapp/blocs/countryBloc.dart';
import 'package:country_listapp/blocs/countryEvent.dart';
import 'package:country_listapp/models/apiClient.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/countryState.dart';
import '../widgets/countryList.dart';

class CountryScreen extends StatelessWidget {
  const CountryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CountryBloc(countryRepository: apiClient())..add(const FetchCountries()),
      child: BlocBuilder<CountryBloc, CountryState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.grey[50],
            appBar: AppBar(
              title: const Text(
                'Countries of the World',
                style: TextStyle(fontWeight: FontWeight.w500, color: Colors.white),
              ),
              backgroundColor: Colors.blue[600],
              elevation: 0,
              centerTitle: true,
              actions: [
                IconButton(
                  icon: const Icon(Icons.refresh, color: Colors.white),
                  onPressed: () {
                    context.read<CountryBloc>().add(FetchCountries());
                  },
                  tooltip: 'Refresh countries',
                ),
              ],
            ),
            body: const SafeArea(child: CountryList()),
          );
        },
      ),
    );
  }
}