import 'dart:ui';
import 'package:blood_care/screens/map_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> selectedGroups = [];

  final List<String> bloodGroups = ['A+', 'B-', 'AB+', 'O-'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Blood Donor',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // Background map image or blur effect
          Positioned.fill(
            child: Image.asset('assets/images/map.jpg', fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
              child: Container(color: Colors.black.withOpacity(0.3)),
            ),
          ),
          // Main Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hello, Donor!',
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 20),

                  const Text('Select the Blood Group ',style:  TextStyle(color:  Colors.white,fontSize: 18),),

                  // // Search Bar & Filter
                  // Container(
                  //   decoration: BoxDecoration(
                  //     color: Colors.white.withOpacity(0.1),
                  //     borderRadius: BorderRadius.circular(16),
                  //   ),
                  //   padding: const EdgeInsets.symmetric(
                  //     horizontal: 16,
                  //     vertical: 8,
                  //   ),
                  //   child: Row(
                  //     children: [
                  //       const Icon(Icons.search, color: Colors.white70),
                  //       const SizedBox(width: 10),
                  //       Expanded(
                  //         child: TextField(
                  //           style: const TextStyle(color: Colors.white),
                  //           decoration: const InputDecoration(
                  //             hintText: 'Search by blood type, city...',
                  //             hintStyle: TextStyle(color: Colors.white54),
                  //             border: InputBorder.none,
                  //           ),
                  //         ),
                  //       ),
                  //     ],
                  //   ),
                  // ),

                  const SizedBox(height: 10),

                  // Blood Group Filters
                  SizedBox(
                    height: 50,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildFilterChip('A+'),
                        _buildFilterChip('B−'),
                        _buildFilterChip('AB+'),
                        _buildFilterChip('O−'),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Glassmorphic Button Grid
                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      children: [
                        _buildDashboardButton(
                          context,
                          icon: Icons.search,
                          title: 'Find Donor',
                          onTap:
                              () => Navigator.pushNamed(context, '/find-donor'),
                        ),
                        _buildDashboardButton(
                          context,
                          icon: Icons.bloodtype,
                          title: 'Donate Blood',
                          onTap: () => Navigator.pushNamed(context, '/donate'),
                        ),
                        _buildDashboardButton(
                          context,
                          icon: Icons.map,
                          title: 'Nearby Camps',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) =>
                                        MapScreen(filterGroups: selectedGroups),
                              ),
                            );
                          },
                        ),
                        _buildDashboardButton(
                          context,
                          icon: Icons.history,
                          title: 'Donation History',
                          onTap: () => Navigator.pushNamed(context, '/history'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void toggleGroup(String group) {
    setState(() {
      if (selectedGroups.contains(group)) {
        selectedGroups.remove(group);
      } else {
        selectedGroups.add(group);
      }
    });
  }

  Widget _buildFilterChip(String label) {
    final isSelected = selectedGroups.contains(label);
    return Padding(
      padding: const EdgeInsets.only(right: 12.0),
      child: ChoiceChip(
        label: Text(label, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.redAccent.withOpacity(0.7),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        selected: isSelected,
        onSelected: (value) => toggleGroup(label),
        selectedColor: Colors.redAccent.withOpacity(0.8),
      ),
    );
  }

  Widget _buildDashboardButton(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withOpacity(0.2)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 36, color: Colors.redAccent),
            const SizedBox(height: 10),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
