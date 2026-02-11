import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const SimpleFortfolioApp());
}

class SimpleFortfolioApp extends StatelessWidget {
  const SimpleFortfolioApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portfolio',
      theme: ThemeData(brightness: Brightness.dark), // Added for a cleaner dark look
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedPage = 'Home';
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  // Proper cleanup to avoid memory leaks
  @override
  void dispose() {
    _scrollController.dispose(); 
    super.dispose();
  }

  Widget _buildContent() {
    if (selectedPage == 'Home') {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipOval(
            child: Image.asset(
              'lib/assets/images/profile.jpg',
              width: 120,
              height: 120,
              fit: BoxFit.cover,
              // Fallback if image is missing
              errorBuilder: (context, error, stackTrace) => 
                const Icon(Icons.account_circle, size: 120, color: Colors.white),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Your Full Name',
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Flutter Developer',
            style: GoogleFonts.roboto(
              fontSize: 16,
              color: Colors.grey[400],
            ),
          ),
        ],
      );
    }
    if (selectedPage == 'About Me') {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 16),
          Text(
            'I am Acier Jan P. Andres and skilled coder',
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Flutter Developer',
            style: GoogleFonts.roboto(
              fontSize: 16,
              color: Colors.grey[400],
            ),
          ),
        ],
      );
    }
    return Center(
      child: Text(
        'Coming soon: $selectedPage',
        style: const TextStyle(fontSize: 20, color: Colors.white),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 18, 18, 18), // Slightly cleaner dark hex
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Portfolio',
          style: GoogleFonts.poppins(fontSize: 25, fontWeight: FontWeight.w600),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Colors.blueAccent),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: const [
                  Text('Yo Nim', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text('Flutter Developer', style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
            // Added clickable items to make the drawer functional
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () {
                setState(() => selectedPage = 'Home');
                Navigator.pop(context); // Closes drawer
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('About Me'),
              onTap: () {
                setState(() => selectedPage = 'About Me');
                Navigator.pop(context); // Closes drawer
              },
            ),
            ListTile(
              leading: const Icon(Icons.lightbulb),
              title: const Text('Skills'),
              onTap: () {
                setState(() => selectedPage = 'Skills');
                Navigator.pop(context); // Closes drawer
              },
            ),
            ListTile(
              leading: const Icon(Icons.email),
              title: const Text('Contact'),
              onTap: () {
                setState(() => selectedPage = 'Contact');
                Navigator.pop(context); // Closes drawer
              },
            ),
            ListTile(
              leading: const Icon(Icons.work),
              title: const Text('Projects'),
              onTap: () {
                setState(() => selectedPage = 'Projects');
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: _buildContent(),
          ),
        ),
      ),
    );
  }
}