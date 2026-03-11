import 'package:flutter/material.dart';

class profil extends StatelessWidget {
  const profil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        title: Container(
          child: Row(
            children: [
              Icon( Icons.account_circle, color: Colors.white),
              SizedBox(width: 10),
              Text(
                'Profile',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 112, 152, 212),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(30),
          ),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          onTop(),
          const SizedBox(height: 10),
          Center(
            child: Column(
              children: [
                const Text(
                  'Adriel Chrito Lumbantoruan',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 0),
                const Text(
                  'UB | Software Engineer',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  width: 200,
                  height: 50,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 112, 152, 212),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: const Center(
                    child: Text(
                      'Follow',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  constraints: BoxConstraints(
                    maxWidth: 300,
                  ),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 228, 224, 224),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: new Column(
                    children: [
                      SizedBox(height: 20),
                      Text(
                        'About Me',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Welcome to my profile! I am a passionate software engineer with a love for creating innovative solutions. With experience in various programming languages and frameworks, I enjoy tackling complex problems and building user-friendly applications. In my free time, I like to explore new technologies and contribute to open-source projects. Feel free to connect with me and check out my work!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 50),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class onTop extends StatelessWidget {
  const onTop({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
        children: [
          buildCoverImage(),
          Positioned.fill(
            top: 250, // Mulai menimpa dari jarak 250 pixel dari atas
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xfff8fafc), // Warna "Halaman" penimpa
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30), // Lengkungan kiri atas
                  topRight: Radius.circular(30), // Lengkungan kanan atas
                ),
              ),
            ),
          ),
          buildCoveredImage(),
        ],
    );
  }
}

class buildCoverImage extends StatelessWidget {
  const buildCoverImage({super.key});
  final double coverHeight = 300;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: coverHeight,
      width: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
            'https://images.unsplash.com/photo-1503264116251-35a269479413?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8cHJvZmlsZXxlbnwwfHwwfHx8MA%3D%3D&auto=format&fit=crop&w=500&q=60',
          ),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

class buildCoveredImage extends StatelessWidget {
  const buildCoveredImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 180, left: 100),
      width: 150,
      height: 150,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        image: DecorationImage(
          image: NetworkImage(
            'https://images.unsplash.com/photo-1592194996308-7b43878e84a6?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
          ),
          fit: BoxFit.cover,
        ),
        border: Border.all(color: Colors.white, width: 4),
      ),
    );
  }
}
