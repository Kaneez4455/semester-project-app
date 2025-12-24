import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'database_helper.dart';

class DonorListPage extends StatelessWidget {
  final String blood;
  final String city;

  DonorListPage(this.blood, this.city);

  // Function to open SMS app
  Future<void> _sendMessage(String phone) async {
    final Uri smsUri = Uri(
      scheme: 'sms',
      path: phone,
      queryParameters: {
        'body': 'Hello! I need blood donation help. Are you available?'
      },
    );

    if (await canLaunchUrl(smsUri)) {
      await launchUrl(smsUri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Donor List'),
        backgroundColor: Colors.red.shade800,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.red.shade200, Colors.red.shade700],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: FutureBuilder(
          future: DatabaseHelper.instance.searchDonors(blood, city),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final donors = snapshot.data as List<Map<String, dynamic>>;

            if (donors.isEmpty) {
              return const Center(
                child: Text(
                  'No donors found',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: donors.length,
              itemBuilder: (context, i) {
                return Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  color: Colors.white.withOpacity(0.95),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.red.shade800,
                      radius: 28,
                      child: Text(
                        donors[i]['bloodGroup'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    title: Text(
                      donors[i]['name'],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.red.shade900,
                      ),
                    ),
                    subtitle: Text(
                      '${donors[i]['city']} | ${donors[i]['phone']}',
                      style: const TextStyle(
                        fontSize: 15,
                        color: Colors.black87,
                      ),
                    ),
                    trailing: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade600,
                        foregroundColor: Colors.white,
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),
                      ),
                      onPressed: () =>
                          _sendMessage(donors[i]['phone']),
                      child: const Icon(Icons.message, size: 26),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
