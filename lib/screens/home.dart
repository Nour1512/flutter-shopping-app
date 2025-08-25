import 'package:flutter/material.dart';
import 'package:my_first_app/screens/favourite.dart';
import 'package:my_first_app/screens/profile.dart';
import 'package:my_first_app/screens/home_content.dart';
import 'package:my_first_app/screens/cart_datails.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int currentIndex = 0;

  List screens = [const Homecontent(), const Favourites(), const Myprofile()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 13, 94, 214),
        title: const Text("Hello, User!"),
        centerTitle: true,
        automaticallyImplyLeading: false, // 🚀 hides the back button
        actions: [
          IconButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CartDetails()),
            ),
            icon: const Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (value) {
          setState(() => currentIndex = value);
        },
        selectedItemColor: const Color.fromARGB(255, 13, 94, 214),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Favorites",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
