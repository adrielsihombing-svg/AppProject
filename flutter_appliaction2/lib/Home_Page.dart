import 'package:flutter/material.dart';
import 'About_Analys.dart' as analys;
import 'About_contact.dart' as contact;
import 'About_copilot.dart';
import 'profil.dart';

class Home_Page extends StatefulWidget {
  const Home_Page({super.key});

  @override
  State<Home_Page> createState() => _Home_PageState();
}

class _Home_PageState extends State<Home_Page>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return new Scaffold(
      backgroundColor: const Color.fromARGB(255, 204, 216, 235),
      appBar: AppBar(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
        ),
        backgroundColor: const Color.fromARGB(255, 112, 152, 212),
        leading: IconButton(
          icon: Icon(Icons.home, color: Colors.white),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const Home_Page()),
            );
          },
        ),
        title: const Center(
          child: Text(
            "Apps Bar",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20.0,
              fontWeight: FontWeight.bold,
              fontStyle: FontStyle.normal,
            ),
          ),
        ),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(
              Icons.account_circle_outlined,
              color: Colors.white,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const profil()),
              );
            },
          ),
        ],
      ),

      extendBody: true,
      floatingActionButton: Padding (
      padding: const EdgeInsetsGeometry.only(top:50),
      child: FloatingActionButton(
        backgroundColor: const Color(0xFF1A73E8),
        elevation: 4,
        child: const Icon(Icons.adb, color: Colors.white, size: 32),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AboutCopilot()),
          );
        },
      ),
      ),
      
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: SafeArea(
        bottom:
            true, // Ini akan memberikan jarak otomatis di atas tombol home device
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 40, vertical: 8),
          decoration: BoxDecoration(
            color: const Color.fromARGB(
              255,
              103,
              186,
              225,
              // ignore: deprecated_member_use
            ).withOpacity(0.4), // Membuatnya lebih hitam/gelap
            borderRadius: BorderRadius.circular(15),
          ),
          child: TabBar(
            controller: tabController,
            tabs: <Widget>[
              new Tab(
                icon: Icon(Icons.analytics, color: Colors.white, size: 30.0),
              ),
              
              new Tab(
                icon: Icon(
                  Icons.contact_phone,
                  color: Colors.white,
                  size: 30.0,
                ),
              ),
            ],
          ),
        ),
      ),

      body: TabBarView(
        controller: tabController,
        children: <Widget>[
          analys.AboutAnalys(),
          contact.AboutContact(),
        ],
      ),
    );
  }
}
