import 'package:blood_care/blocs/donate/donate_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../blocs/donate/donate_event.dart';
import '../blocs/donate/donate_state.dart';

class DonateBloodScreen extends StatefulWidget {
  const DonateBloodScreen({super.key});

  @override
  State<DonateBloodScreen> createState() => _DonateBloodScreenState();
}

class _DonateBloodScreenState extends State<DonateBloodScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  DateTime? selectedDate;
  String? selectedGroup;

  final List<String> bloodGroups = [
    'A+',
    'B+',
    'AB+',
    'O+',
    'A−',
    'B−',
    'AB−',
    'O−',
  ];

  @override
  Widget build(BuildContext context) {
    final donateBloc = BlocProvider.of<DonateBloc>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Donate Blood")),
      body: BlocConsumer<DonateBloc, DonateState>(
        listener: (context, state) {
          if (state is DonateSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Donation Submitted Successfully!")),
            );
            Navigator.pop(context); // Go back to home
          } else if (state is DonateFailureState) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text("Error: ${state.error}")));
          }
        },
        builder: (context, state) {
          // if (state is DonateLoadingState) {
          //   return const Center(child: CircularProgressIndicator());
          // } else if (state is DonateSuccessState) {
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Form(
              key: _formKey,
              child: ListView(
                children: [
                  TextFormField(
                    controller: nameController,
                    decoration: const InputDecoration(labelText: "Full Name"),
                    validator: (val) => val!.isEmpty ? "Required" : null,
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    value: selectedGroup,
                    hint: const Text("Select Blood Group"),
                    items:
                        bloodGroups.map((bg) {
                          return DropdownMenuItem(value: bg, child: Text(bg));
                        }).toList(),
                    onChanged: (val) => setState(() => selectedGroup = val),
                    validator: (val) => val == null ? "Select a group" : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: "Phone Number",
                    ),
                    validator: (val) => val!.isEmpty ? "Required" : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: cityController,
                    decoration: const InputDecoration(labelText: "City"),
                    validator: (val) => val!.isEmpty ? "Required" : null,
                  ),
                  const SizedBox(height: 10),
                  ListTile(
                    title: Text(
                      selectedDate == null
                          ? "Pick Last Donation Date"
                          : DateFormat('yyyy-MM-dd').format(selectedDate!),
                    ),
                    trailing: const Icon(Icons.calendar_today),
                    onTap: () async {
                      final date = await showDatePicker(
                        context: context,
                        firstDate: DateTime(2020),
                        lastDate: DateTime.now(),
                        initialDate: DateTime.now(),
                      );
                      if (date != null) {
                        setState(() => selectedDate = date);
                      }
                    },
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed:
                        state is DonateLoadingState
                            ? null
                            : () {
                              if (_formKey.currentState!.validate() &&
                                  selectedDate != null) {
                                donateBloc.add(
                                  SubmitDonationEvent(
                                    name: nameController.text,
                                    bloodGroup: selectedGroup!,
                                    phone: phoneController.text,
                                    city: cityController.text,
                                    lastDonationDate: DateFormat(
                                      'yyyy-MM-dd',
                                    ).format(selectedDate!),
                                  ),
                                );
                              }
                            },
                    child:
                        state is DonateLoadingState
                            ? const CircularProgressIndicator(
                              color: Colors.white,
                            )
                            : const Text("Donate Now"),
                  ),
                ],
              ),
            ),
          );
          // } else {
          //   return const SizedBox();
          // }
        },
      ),
    );
  }
}
