// Copyright (c) 2025 [Your Name]. All rights reserved.
// CommUnity Project - Embracing CivicSense

import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AnimeLoginScreen extends StatefulWidget {
  const AnimeLoginScreen({super.key});

  @override
  State<AnimeLoginScreen> createState() => _AnimeLoginScreenState();
}

class _AnimeLoginScreenState extends State<AnimeLoginScreen> {
  final _email = TextEditingController();
  final _pass = TextEditingController();
  final _pincode = TextEditingController();

  bool isSignUp = false;
  bool isAdminPortal = false;

  Future<void> _submit() async {
    try {
      if (isSignUp) {
        UserCredential user =
            await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: _email.text.trim(),
          password: _pass.text.trim(),
        );

        await FirebaseFirestore.instance
            .collection('users')
            .doc(user.user!.uid)
            .set({
          'email': _email.text.trim(),
          'pincode': _pincode.text.trim(),
          'role': isAdminPortal ? 'admin' : 'user',
        });
      } else {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: _email.text.trim(),
          password: _pass.text.trim(),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              isAdminPortal ? Colors.indigo.shade50 : Colors.teal.shade50,
              Colors.white,
            ],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            children: [
              const SizedBox(height: 70),

              // LOGO
              Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: (isAdminPortal ? Colors.indigo : Colors.teal)
                          .withOpacity(0.25),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Icon(
                  isAdminPortal
                      ? Icons.admin_panel_settings
                      : Icons.shield_rounded,
                  size: 70,
                  color: isAdminPortal ? Colors.indigo : Colors.teal,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                "CommUnity",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  color: isAdminPortal ? Colors.indigo : Colors.teal,
                ),
              ),
              Text(
                isAdminPortal ? "ADMIN AUTHORITY" : "CITIZEN PORTAL",
                style: const TextStyle(
                    color: Colors.grey, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _portalButton("CITIZEN", !isAdminPortal),
                  const SizedBox(width: 10),
                  _portalButton("ADMIN", isAdminPortal),
                ],
              ),

              const SizedBox(height: 40),

              _modernInput("Email Address", _email, Icons.email_outlined, false),
              const SizedBox(height: 15),
              _modernInput("Password", _pass, Icons.lock_outline, true),
              const SizedBox(height: 15),

              if (isSignUp)
                _modernInput(
                    "Area Pincode (6 digits)", _pincode, Icons.pin_drop, false),

              const SizedBox(height: 30),

              ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      isAdminPortal ? Colors.indigo : Colors.teal,
                  minimumSize: const Size(double.infinity, 60),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                child: Text(
                  isSignUp ? "CREATE ACCOUNT" : "LOGIN TO SYSTEM",
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),

              TextButton(
                onPressed: () => setState(() => isSignUp = !isSignUp),
                child: Text(
                  isSignUp
                      ? "Already a Hero? Login"
                      : "New Hero? Join the Squad",
                  style: TextStyle(
                      color:
                          isAdminPortal ? Colors.indigo : Colors.teal),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _portalButton(String label, bool active) {
    return GestureDetector(
      onTap: () => setState(() => isAdminPortal = label == "ADMIN"),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
        decoration: BoxDecoration(
          color: active ? Colors.black : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(width: 2),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: active ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  // ✅ FIXED MODERN INPUT (NO ERROR)
  Widget _modernInput(
    String hint,
    TextEditingController controller,
    IconData icon,
    bool hide,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: hide,
        decoration: InputDecoration(
          prefixIcon: Icon(icon),
          hintText: hint,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
