import 'package:blood_care/blocs/donor/donor_bloc.dart';
import 'package:blood_care/screens/donor_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/donor_model.dart';

class DonorListScreen extends StatefulWidget {
  const DonorListScreen({super.key});

  @override
  State<DonorListScreen> createState() => _DonorListScreenState();
}

class _DonorListScreenState extends State<DonorListScreen> {

  // String _searchQuery ='';
  // List<DonorModel> _allDonors =[];
  // List<DonorModel> _filteredDonors =[];

  @override
  void initState() {
    super.initState();
    context.read<DonorBloc>().add(DonorFetchEvent());
  }

  // void _filterDonors() {
  //   setState(() {
  //
  //
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Available Donors')),
      body: Column(
        children: [
          // Search Field
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 8),
              child: Row(
                children: [
                  const Icon(Icons.search, color: Colors.white70),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      style: const TextStyle(color: Colors.white),
                      // onChanged: (value) {
                      //   _searchQuery =value;
                      //   _filterDonors();
                      // },
                      decoration: const InputDecoration(
                        hintText: 'Search by blood type, city ,name...',
                        hintStyle: TextStyle(color: Colors.white54),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: BlocConsumer<DonorBloc, DonorState>(
              listener: (context, state) {
                if (state is DonorErrorState) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.message)));
                }
              },
              builder: (context, state) {
                if (state is DonorLoadingState) {
                  return Center(child: const CircularProgressIndicator());
                } else if (state is DonorSuccessState) {
                  if (state.donors.isEmpty) {
                    return Center(child: const Text('No Donors found '));
                  }
                  return ListView.builder(
                    itemCount: state.donors.length,
                    itemBuilder: (context, index) {
                      final donor = state.donors[index];
                      return DonorCard(donor: donor);
                    },
                  );
                } else if (state is DonorErrorState) {
                  return Center(child: Text(state.message));
                }
                return const SizedBox(); // Initial State
              },
            ),
          ),
        ],
      ),
    );
  }
}
