// Copyright (c) 2025 [Your Name]. All rights reserved.
// CommUnity Project - Embracing CivicSense

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  String? adminPincode;
  final LatLng defaultCenter = const LatLng(13.0827, 80.2707);

  @override
  void initState() {
    super.initState();
    _getAdminData();
  }

  Future<void> _getAdminData() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();

    if (doc.exists) {
      setState(() {
        adminPincode = doc['pincode'];
      });
    }
  }

  Future<void> _launchMap(double lat, double lng, BuildContext context) async {
    final Uri url = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$lat,$lng',
    );

    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (adminPincode == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "ADMIN PANEL ($adminPincode)",
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.indigo,
      ),

      // ================= MAP VIEW =================
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('reports')
            .where('pincode', isEqualTo: adminPincode)
            .snapshots(),
        builder: (context, snapshot) {
          // 🔄 Loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // ✅ EMPTY STATE
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.auto_awesome,
                    size: 80,
                    color: Colors.indigo.withOpacity(0.3),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Everything looks Clean!",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                  const Text(
                    "No pending issues in this area.",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          // 🗺️ MAP MARKERS
          List<Marker> markers = [];

          for (var doc in snapshot.data!.docs) {
            final report = doc.data() as Map<String, dynamic>;
            GeoPoint pos = report['location'];

            markers.add(
              Marker(
                point: LatLng(pos.latitude, pos.longitude),
                width: 45,
                height: 45,
                child: GestureDetector(
                  onTap: () => _launchMap(pos.latitude, pos.longitude, context),
                  child: Icon(
                    Icons.location_on,
                    color: report['status'] == 'Solved'
                        ? Colors.green
                        : Colors.red,
                    size: 45,
                  ),
                ),
              ),
            );
          }

          return FlutterMap(
            options: MapOptions(initialCenter: defaultCenter, initialZoom: 13),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                // CHANGE THIS: Remove 'com.example' and use your project name
                userAgentPackageName: 'com.thanish.community.grievance.admin',
              ),
              MarkerLayer(markers: markers),
            ],
          );
        },
      ),

      // ================= DRAWER =================
      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Colors.indigo),
              accountName: const Text("Authority Admin"),
              accountEmail: Text("Pincode: $adminPincode"),
            ),
            ListTile(
              leading: const Icon(Icons.assignment),
              title: const Text("Area Reports"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AdminReportFeed(pincode: adminPincode!),
                  ),
                );
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Logout"),
              onTap: () => FirebaseAuth.instance.signOut(),
            ),
          ],
        ),
      ),
    );
  }
}

// ===================================================================
// ===================== ADMIN REPORT FEED ============================
// ===================================================================

class AdminReportFeed extends StatelessWidget {
  final String pincode;
  const AdminReportFeed({super.key, required this.pincode});

  Future<void> _openMap(double lat, double lng, BuildContext context) async {
    final Uri url = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=$lat,$lng',
    );
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("AREA REPORTS"),
        backgroundColor: Colors.indigo,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('reports')
            .where('pincode', isEqualTo: pincode)
            .snapshots(),
        builder: (context, snapshot) {
          // 🔄 Loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // ✅ EMPTY STATE
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.auto_awesome,
                    size: 80,
                    color: Colors.indigo.withOpacity(0.3),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Everything looks Clean!",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                  const Text(
                    "No pending issues in this area.",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            );
          }

          // 📋 REPORT LIST
          return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              var doc = snapshot.data!.docs[index];
              GeoPoint loc = doc['location'];

              return Card(
                margin: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    Image.network(
                      doc['imageUrl'],
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    ListTile(
                      title: Text(doc['description']),
                      subtitle: Text("Status: ${doc['status']}"),
                      trailing: IconButton(
                        icon: const Icon(Icons.near_me, color: Colors.blue),
                        onPressed: () =>
                            _openMap(loc.latitude, loc.longitude, context),
                      ),

                      // ✅ STATUS MANAGEMENT DIALOG
                      onTap: () {
                        TextEditingController estimateController =
                            TextEditingController();

                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            title: const Text(
                              "Manage Issue",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text(
                                  "Add a description or estimate for the user:",
                                ),
                                const SizedBox(height: 10),
                                TextField(
                                  controller: estimateController,
                                  decoration: InputDecoration(
                                    hintText: "E.g., 5 days time it'll take",
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            actions: [
                              IconButton(
                                icon: const Icon(
                                  Icons.build,
                                  color: Colors.orange,
                                  size: 30,
                                ),
                                onPressed: () {
                                  FirebaseFirestore.instance
                                      .collection('reports')
                                      .doc(doc.id)
                                      .update({
                                        'status': 'In Progress',
                                        'adminEstimate':
                                            estimateController.text,
                                      });
                                  Navigator.pop(context);
                                },
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                  size: 30,
                                ),
                                onPressed: () {
                                  FirebaseFirestore.instance
                                      .collection('reports')
                                      .doc(doc.id)
                                      .update({
                                        'status': 'Solved',
                                        'adminEstimate':
                                            'Issue Resolved Successfully',
                                      });
                                  Navigator.pop(context);
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              
          );
        },
      ),
    );
  }
}
