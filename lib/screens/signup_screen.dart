import 'package:flutter/material.dart';
import '../utils/constants.dart';

class SignupScreen extends StatefulWidget {
  @override
  _SignupScreenState createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _price20Controller = TextEditingController();
  final TextEditingController _price13Controller = TextEditingController();

  String? _selectedCanSize;

  void _signup() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Registered successfully! Please login.")),
    );
    Navigator.pop(context);
  }

  Widget _buildTextField({
    required String label,
    required IconData icon,
    TextInputType type = TextInputType.text,
    TextEditingController? controller,
    String? prefixText,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label,
          prefixText: prefixText,
          prefixIcon: Icon(icon, color: kPrimaryColor),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
    );
  }

  Widget _buildDropdown() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: DropdownButtonFormField<String>(
        value: _selectedCanSize,
        isExpanded: true,
        icon: const Icon(
          Icons.keyboard_arrow_down_rounded,
          color: kPrimaryColor,
          size: 28,
        ),
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: Colors.black87,
        ),
        decoration: InputDecoration(
          labelText: "Select Can Size",
          labelStyle: TextStyle(
            fontSize: 15,
            color: _selectedCanSize == null ? Colors.grey[600] : kPrimaryColor,
            fontWeight: FontWeight.w500,
          ),
          prefixIcon: const Icon(
            Icons.local_drink_rounded,
            color: kPrimaryColor,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 14,
            horizontal: 10,
          ),
        ),
        items: const [
          DropdownMenuItem(value: "20", child: Text("20 Liter")),
          DropdownMenuItem(value: "13", child: Text("13 Liter")),
          DropdownMenuItem(value: "both", child: Text("Both")),
        ],
        onChanged: (value) {
          setState(() {
            _selectedCanSize = value;
          });
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Register Delivery Agent"),
        elevation: 0,
        backgroundColor: kPrimaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const SizedBox(height: 10),
            Text(
              "Agent Details",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: kPrimaryColor,
              ),
            ),
            const SizedBox(height: 12),
            _buildTextField(
              label: "Full Name",
              icon: Icons.person,
              controller: _nameController,
            ),
            const SizedBox(height: 18),
            _buildTextField(
              label: "Email",
              icon: Icons.email,
              type: TextInputType.emailAddress,
              controller: _emailController,
            ),
            const SizedBox(height: 18),
            _buildTextField(
              label: "Mobile Number",
              icon: Icons.phone,
              type: TextInputType.phone,
              controller: _mobileController,
            ),
            const SizedBox(height: 25),
            Text(
              "Can Details",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: kPrimaryColor,
              ),
            ),
            const SizedBox(height: 12),
            _buildDropdown(),
            const SizedBox(height: 18),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: () {
                if (_selectedCanSize == "20") {
                  return _buildTextField(
                    label: "Price for 20 Liter",
                    icon: Icons.currency_rupee,
                    type: TextInputType.number,
                    controller: _price20Controller,
                    prefixText: "Rs ",
                  );
                } else if (_selectedCanSize == "13") {
                  return _buildTextField(
                    label: "Price for 13 Liter",
                    icon: Icons.currency_rupee,
                    type: TextInputType.number,
                    controller: _price13Controller,
                    prefixText: "Rs ",
                  );
                } else if (_selectedCanSize == "both") {
                  return Column(
                    key: const ValueKey("both"),
                    children: [
                      _buildTextField(
                        label: "Price for 20 Liter",
                        icon: Icons.currency_rupee,
                        type: TextInputType.number,
                        controller: _price20Controller,
                        prefixText: "Rs ",
                      ),
                      const SizedBox(height: 15),
                      _buildTextField(
                        label: "Price for 13 Liter",
                        icon: Icons.currency_rupee,
                        type: TextInputType.number,
                        controller: _price13Controller,
                        prefixText: "Rs ",
                      ),
                    ],
                  );
                }
                return const SizedBox.shrink();
              }(),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                ),
                onPressed: _signup,
                child: const Text(
                  "Register",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
