import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../model/donor_model.dart';
import 'chat_screen.dart';

class DonorCard extends StatelessWidget {
  final DonorModel donor;
  const DonorCard({super.key, required this.donor});

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri phoneUri = Uri.parse("tel:$phoneNumber");
    if (!await launchUrl(phoneUri, mode: LaunchMode.externalApplication)) {
      throw Exception("Could not launch dialer");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 4,
      color: Colors.black87,
      child: Column(
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.redAccent,
              child: Text(donor.bloodGroup),
            ),
            title: Text(
              donor.name,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 21,
              ),
            ),
            subtitle: RichText(
              text: TextSpan(
                style: Theme.of(context).textTheme.bodyMedium, // default style
                children: [
                  const TextSpan(
                    text: 'City: ',
                    style: const TextStyle(color: Colors.white),
                  ),
                  TextSpan(
                    text: donor.city,
                    style: TextStyle(color: Colors.blue),
                  ),
                  const TextSpan(
                    text: ' | Contact: ',
                    style: TextStyle(color: Colors.white),
                  ),
                  TextSpan(
                    text: donor.phone,
                    style: TextStyle(color: Colors.green),
                  ),
                ],
              ),
            ),
            // Text('City: ${donor.city} |  Contact: ${donor.phone}',style: TextStyle(color: Colors.green),),
          ),
          const Divider(color: Colors.white),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              InkWell(
                onTap: () {
                  if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
                    _makePhoneCall(donor.phone);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Phone calls not supported on this platform")),
                    );
                  }
                },
                child: Row(
                  children: const[
                    Icon(Icons.phone, color: Colors.green),
                    SizedBox(width: 8),
                    Text('Call', style: TextStyle(color: Colors.green)),
                  ],
                ),
              ),
              InkWell(
                onTap: () async {
                  // Handle message action
                  final currentUserId =
                      await FirebaseAuth.instance.currentUser!.uid;
                  final chatRoomId = getChatRoomId(currentUserId, donor.uid);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (_) => ChatScreen(
                            chatRoomId: chatRoomId,
                            recipientName: donor.name,
                            recipientId: donor.uid,
                          ),
                    ),
                  );
                },
                child: Row(
                  children: [
                    Icon(Icons.message, color: Colors.yellow),
                    const SizedBox(width: 8),
                    Text('Message', style: TextStyle(color: Colors.yellow)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String getChatRoomId(String uid1, String uid2) {
    List<String> uids = [uid1, uid2]..sort(); // alphabetical sort
    return "${uids[0]}_${uids[1]}"; // return joined string
  }
}
