import 'package:flutter/material.dart';
import 'package:projet_signe/theme/app_theme.dart';
// ignore: unused_import
import 'package:projet_signe/component/Background_Painter.dart';


class FirstPage extends StatefulWidget {
  const FirstPage({super.key});

  @override
  _FirstPageState createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppTheme.primaryColor,
              AppTheme.secondaryColor,
              AppTheme.accentColor,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                children: [
                  Text(
                    'Sign Language\nLearning',
                    textAlign: TextAlign.center,
                    style: Theme.of(
                      context,
                    ).textTheme.displayLarge?.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Learn sign language in a fun and interactive way',
                    textAlign: TextAlign.center,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(color: Colors.white70),
                  ),
                ],
              ),
              Container(
                width: MediaQuery.of(context).size.width * 0.7,
                height: MediaQuery.of(context).size.width * 0.7,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset('images/photo1.jpg', fit: BoxFit.cover),
                ),
              ),
             const SizedBox(height: 15),
              // زر Sign Up
              SizedBox(
                width: 175,
                height: 40,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/signup');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF1649F1), // لون الزر أزرق
                    foregroundColor: Colors.white, // لون النص أبيض
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Sign up',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              // زر Login
              SizedBox(
                width: 175,
                height: 40,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/login');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white, // لون الزر أبيض
                    foregroundColor: Color(0xFF1649F1), // لون النص أزرق
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                      side: const BorderSide(
                        color: Color(0xFF1649F1),
                        width: 2,
                      ),
                    ),
                  ),
                  child: const Text(
                    'Login',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
             /* // ✅ Connexion Admin (corrigé)
              const SizedBox(height: 15),
              // ✅ Connexion Admin avec mot de passe via boîte de dialogue
              TextButton(
                onPressed: () {
                  final TextEditingController passwordController =
                      TextEditingController();
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text('Authentification Admin'),
                        content: TextField(
                          controller: passwordController,
                          obscureText: true,
                          decoration: const InputDecoration(
                            labelText: 'Mot de passe',
                            border: OutlineInputBorder(),
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: const Text('Annuler'),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              const String adminPassword =
                                  'admin123'; // 🔐 Mot de passe admin
                              if (passwordController.text == adminPassword) {
                                Navigator.of(
                                  context,
                                ).pop(); // Fermer la boîte de dialogue
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => AdminDashboard(),
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Mot de passe incorrect'),
                                  ),
                                );
                              }
                            },
                            child: const Text('Se connecter'),
                          ),
                        ],
                      );
                    },
                  );
                },
                child: const Text(
                  'Connexion Admin',
                  style: TextStyle(color: Colors.blue),
                ),
              ),*/
            ],
          ),
          ),
      ),
    );
  }
  }
