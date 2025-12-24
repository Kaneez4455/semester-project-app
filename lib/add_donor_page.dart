import 'package:flutter/material.dart';
import 'database_helper.dart';
import 'donor_model.dart';

class AddDonorPage extends StatefulWidget {
  const AddDonorPage({super.key});

  @override
  State<AddDonorPage> createState() => _AddDonorPageState();
}

class _AddDonorPageState extends State<AddDonorPage> {
  final TextEditingController nameCtrl = TextEditingController();
  final TextEditingController cityCtrl = TextEditingController();
  final TextEditingController phoneCtrl = TextEditingController();

  String blood = 'A+';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.red.shade400, Colors.red.shade900],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// 🔙 Back Button
                IconButton(
                  onPressed: () {
                    Navigator.pop(context); // Go back to Home page
                  },
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                ),

                const SizedBox(height: 10),

                /// Title
                const Center(
                  child: Text(
                    'Add Donor',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                _inputField(
                  controller: nameCtrl,
                  label: 'Full Name',
                  icon: Icons.person,
                ),

                const SizedBox(height: 20),

                /// Blood Group Dropdown
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: DropdownButtonFormField<String>(
                    value: blood,
                    dropdownColor: Colors.red.shade800,
                    iconEnabledColor: Colors.white,
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      labelText: 'Blood Group',
                      labelStyle: TextStyle(color: Colors.white70),
                    ),
                    items: [
                      'A+','A-','B+','B-','AB+','AB-','O+','O-'
                    ].map((e) {
                      return DropdownMenuItem(
                        value: e,
                        child: Text(
                          e,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        blood = value!;
                      });
                    },
                  ),
                ),

                const SizedBox(height: 20),

                _inputField(
                  controller: cityCtrl,
                  label: 'City',
                  icon: Icons.location_city,
                ),

                const SizedBox(height: 20),

                _inputField(
                  controller: phoneCtrl,
                  label: 'Phone Number',
                  icon: Icons.phone,
                  keyboardType: TextInputType.phone,
                ),

                const SizedBox(height: 35),

                /// Save Donor Button
                Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.yellow.shade700,
                      foregroundColor: Colors.red.shade900,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 60, vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      elevation: 8,
                    ),
                    onPressed: () async {
                      if (nameCtrl.text.isEmpty ||
                          cityCtrl.text.isEmpty ||
                          phoneCtrl.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Please fill all fields'),
                          ),
                        );
                        return;
                      }

                      Donor donor = Donor(
                        name: nameCtrl.text,
                        bloodGroup: blood,
                        city: cityCtrl.text,
                        phone: phoneCtrl.text,
                      );

                      await DatabaseHelper.instance.insertDonor(donor);

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Donor Saved Successfully'),
                        ),
                      );

                      nameCtrl.clear();
                      cityCtrl.clear();
                      phoneCtrl.clear();

                      setState(() {
                        blood = 'A+';
                      });
                    },
                    child: const Text(
                      'Save Donor',
                      style:
                      TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Custom Input Field
  Widget _inputField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.white70),
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: Colors.white.withOpacity(0.15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
