import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'signup_screen.dart';
import 'main_screen.dart';
import '../utils/constants.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isOtpLogin = false;
  final TextEditingController _emailOrMobileController = TextEditingController();
  final TextEditingController _passwordOrOtpController = TextEditingController();

  void _login() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => MainScreen(userName: "Danish")),
    );
  }

  void _goToSignup() {
    Navigator.push(context, MaterialPageRoute(builder: (_) => SignupScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Container(
              constraints: const BoxConstraints(maxWidth: 400),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Water Delivery Tracker",
                    style: GoogleFonts.poppins(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: kPrimaryColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isOtpLogin ? "Login with OTP" : "Login to Your Account",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 30),
                  TextField(
                    controller: _emailOrMobileController,
                    keyboardType:
                        isOtpLogin ? TextInputType.phone : TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: isOtpLogin ? "Mobile Number" : "Email",
                      prefixIcon: Icon(isOtpLogin ? Icons.phone : Icons.email),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _passwordOrOtpController,
                    keyboardType:
                        isOtpLogin ? TextInputType.number : TextInputType.text,
                    obscureText: !isOtpLogin,
                    decoration: InputDecoration(
                      labelText: isOtpLogin ? "OTP" : "Password",
                      prefixIcon: Icon(isOtpLogin ? Icons.lock_clock : Icons.lock),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _login,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kPrimaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: Text(
                        isOtpLogin ? "Verify OTP" : "Login",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      setState(() {
                        isOtpLogin = !isOtpLogin;
                        _passwordOrOtpController.clear();
                        _emailOrMobileController.clear();
                      });
                    },
                    child: Text(
                      isOtpLogin
                          ? "Login with Email & Password"
                          : "Login with OTP instead",
                      style: GoogleFonts.poppins(
                        color: kPrimaryColor,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: _goToSignup,
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(color: kPrimaryColor, width: 1.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: Text(
                        "Register New Delivery Agent",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: kPrimaryColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
