import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Liverpool FC App Wireframe',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          titleTextStyle: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.normal),
        ),
      ),
      home: const WireframePresentationView(),
      debugShowCheckedModeBanner: false,
    );
  }
}

Widget _buildContentBlock(double width, double height, {bool isCircle = false}) {
  return Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: Colors.grey[300],
      borderRadius: isCircle ? null : BorderRadius.circular(8),
      shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
      border: isCircle ? Border.all(color: Colors.grey.shade400, width: 1) : null,
    ),
  );
}

class _DeviceFrameWrapper extends StatelessWidget {
  final Widget child;
  final String title;
  const _DeviceFrameWrapper({required this.child, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12.0),
          child: Text(
            title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87),
          ),
        ),
        Container(
          width: 250,
          height: 480,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(15),
            boxShadow: const [
              BoxShadow(
                color: Colors.black45,
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: child,
          ),
        ),
      ],
    );
  }
}

// --- Halaman 1: Menu Utama ---
class HomeWireframe extends StatelessWidget {
  const HomeWireframe({super.key});

  Widget _buildNavItem(String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          width: 35,
          height: 35,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey.shade400, width: 2),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 9, color: Colors.black)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    const double contentHeight = 70; // Diperkecil agar pas (70px * 4 = 280px)

    return Scaffold(
      body: Column(
        children: <Widget>[
          const SizedBox(height: 25), 
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                const Text('Saturday\n27/09/2025', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                _buildContentBlock(30, 30, isCircle: true), 
                const Text('Log In', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              ],
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15.0),
            child: Column(
              children: <Widget>[
                for (int i = 0; i < 4; i++) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: <Widget>[
                      _buildContentBlock(100, contentHeight), 
                      _buildContentBlock(100, contentHeight), 
                    ],
                  ),
                  if (i < 3) const SizedBox(height: 15),
                ]
              ],
            ),
          ),
          
          const Spacer(),

          Container(
            height: 60,
            color: Colors.grey[200],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                _buildNavItem('Profile'),
                _buildNavItem('Fixtures'),
                _buildNavItem('Home'),
                _buildNavItem('Shop'),
                _buildNavItem('History'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// --- Halaman 2: Log In ---
class LoginWireframe extends StatelessWidget {
  const LoginWireframe({super.key});

  Widget _buildLabeledInput(String label) {
    return Container(
      height: 40,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      padding: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          Text(label, style: const TextStyle(color: Colors.black54, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildLabeledButton(String text) {
    return Container(
      width: 100,
      height: 35,
      margin: const EdgeInsets.only(top: 20.0, bottom: 15.0),
      decoration: BoxDecoration(
        color: Colors.grey[300], 
        borderRadius: BorderRadius.circular(4),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.normal, fontSize: 14),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            _buildContentBlock(double.infinity, 120),
            const SizedBox(height: 30),
            Container(width: double.infinity, height: 1, color: Colors.black87),
            const SizedBox(height: 40),
            _buildLabeledInput('Username'),
            _buildLabeledInput('Password'),
            _buildLabeledButton('Login'),
            const SizedBox(height: 10),
            const Text(
              'Belum punya akun? Daftar',
              style: TextStyle(color: Colors.black, fontWeight: FontWeight.normal, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

// --- Halaman 3: Register ---
class RegisterWireframe extends StatelessWidget {
  const RegisterWireframe({super.key});

  Widget _buildLabeledInput(String label) {
    return Container(
      height: 40,
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      padding: const EdgeInsets.only(right: 10),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          Text(label, style: const TextStyle(color: Colors.black54, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildLabeledButton(String text) {
    return Container(
      width: 100,
      height: 35,
      margin: const EdgeInsets.only(top: 20.0, bottom: 15.0),
      decoration: BoxDecoration(
        color: Colors.grey[300], 
        borderRadius: BorderRadius.circular(4),
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.normal, fontSize: 14),
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            _buildContentBlock(double.infinity, 120),
            const SizedBox(height: 30),
            Container(width: double.infinity, height: 1, color: Colors.black87),
            const SizedBox(height: 40),
            _buildLabeledInput('Username'),
            _buildLabeledInput('Password'),
            _buildLabeledButton('Register'),
          ],
        ),
      ),
    );
  }
}

// --- Kelas Presentasi Utama ---
class WireframePresentationView extends StatelessWidget {
  const WireframePresentationView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Widget> flowElements = [
      _DeviceFrameWrapper(
        title: 'Halaman 1: Menu Utama',
        child: const HomeWireframe(),
      ),
      _DeviceFrameWrapper(
        title: 'Halaman 2: Log In',
        child: const LoginWireframe(),
      ),
      _DeviceFrameWrapper(
        title: 'Halaman 3: Register',
        child: const RegisterWireframe(),
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('3-in-1 Wireframe Flow'),
        backgroundColor: Colors.grey[700],
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal, 
        padding: const EdgeInsets.all(20.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: flowElements
              .map(
                (element) => Padding(
                  padding: const EdgeInsets.only(right: 50.0), 
                  child: element,
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}