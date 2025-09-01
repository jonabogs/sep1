import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // Pastel teal primary swatch custom color
  static const MaterialColor pastelTeal = MaterialColor(
    0xFFA7D8D8,
    <int, Color>{
      50: Color(0xFFE4F2F2),
      100: Color(0xFFB9DDDD),
      200: Color(0xFF8ECCCD),
      300: Color(0xFF60BEC0),
      400: Color(0xFF42B3B6),
      500: Color(0xFFA7D8D8), // main pastel teal
      600: Color(0xFF3AA6A5),
      700: Color(0xFF2D8E8D),
      800: Color(0xFF236E6E),
      900: Color(0xFF154D4D),
    },
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Custom Flutter App',
      theme: ThemeData(
        primarySwatch: pastelTeal,
        scaffoldBackgroundColor: const Color(0xFFFDF9F6), // pastel cream background
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  // Pastel color palette
  static const pastelAmber = Color(0xFFFFE0B2);
  static const pastelBlue = Color(0xFFAEDFF7);
  static const pastelPink = Color(0xFFF8C8DC);
  static const pastelGreen = Color(0xFFC6E7D9);
  static const pastelOrange = Color(0xFFFFD8B1);
  static const pastelPurple = Color(0xFFD1C4E9);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Flutter App'),
        backgroundColor: pastelAmber,
        foregroundColor: Colors.black87,
        actions: [
          Tooltip(
            message: 'Search',
            child: IconButton(
              icon: const Icon(Icons.search),
              color: Colors.black87,
              onPressed: () {},
            ),
          ),
          Tooltip(
            message: 'Notifications',
            child: IconButton(
              icon: const Icon(Icons.notifications),
              color: Colors.black87,
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const Text(
            'Welcome to the App!',
            style: TextStyle(
              fontSize: 20,
              color: pastelPurple,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 20),
          Image.network(
            'https://natureconservancy-h.assetsadobe.com/is/image/content/dam/tnc/nature/en/photos/z/u/Zugpsitze_mountain.jpg?crop=0%2C214%2C3008%2C1579&wid=1200&hei=630&scl=2.506666666666667&fbclid=IwY2xjawMiJ3xleHRuA2FlbQIxMABicmlkETFwejAydHQ4dzBveVB2R3NLAR7mG2IEf2g1qE0vrXy70l4ESaskU7mFd-oamUoMZtHnBvSS_2Z4sovXZHp7VQ_aem_gK1EiinVdqH76B1dYZGbFw',
              height: 200,
            width: 300,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Tooltip(
                message: 'Edit',
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.edit),
                  label: const Text('Edit'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: pastelGreen,
                    foregroundColor: Colors.black87,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Tooltip(
                message: 'Delete',
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.delete),
                  label: const Text('Delete'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: pastelPink,
                    foregroundColor: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        color: pastelAmber,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Tooltip(
                message: 'Profile',
                child: IconButton(
                  icon: const Icon(Icons.person),
                  color: Colors.black87,
                  onPressed: () {},
                ),
              ),
              Tooltip(
                message: 'Home',
                child: IconButton(
                  icon: const Icon(Icons.home),
                  color: Colors.black87,
                  onPressed: () {},
                ),
              ),
              Tooltip(
                message: 'Settings',
                child: IconButton(
                  icon: const Icon(Icons.settings),
                  color: Colors.black87,
                  onPressed: () {},
                ),
              ),
              const Spacer(),
              Image.asset(
                'assets/download (1).jpeg',
                height: 40,
                width: 40,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
