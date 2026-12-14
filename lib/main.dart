
import 'package:flutter/material.dart';

void main() {
  runApp(const PrimeLauncher());
}

class PrimeLauncher extends StatelessWidget {
  const PrimeLauncher({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Prime Roleplay',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF080E1B),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF29B9F2),
          brightness: Brightness.dark,
        ),
      ),
      home: const LauncherHome(),
    );
  }
}

class LauncherHome extends StatefulWidget {
  const LauncherHome({super.key});

  @override
  State<LauncherHome> createState() => _LauncherHomeState();
}

class _LauncherHomeState extends State<LauncherHome> {
  int page = 0;
  final nameController = TextEditingController();

  final titles = ['HOME', 'INFO', 'DISCORD', 'SETTINGS'];

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.of(context).size.width > 700;

    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
            if (wide) _sidebar(),
            Expanded(
              child: Column(
                children: [
                  _header(),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(22),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 850),
                          child: _content(),
                        ),
                      ),
                    ),
                  ),
                  if (!wide) _bottomBar(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFF20344A)),
        ),
      ),
      child: const Row(
        children: [
          Icon(Icons.shield, color: Color(0xFF29B9F2), size: 32),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('PRIME ROLEPLAY',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    )),
                Text('OFFICIAL SA-MP CLIENT',
                    style: TextStyle(color: Colors.blueGrey, fontSize: 10)),
              ],
            ),
          ),
          Text('V1.0.0', style: TextStyle(color: Colors.blueGrey)),
        ],
      ),
    );
  }

  Widget _sidebar() {
    return NavigationRail(
      backgroundColor: const Color(0xFF060D18),
      selectedIndex: page,
      onDestinationSelected: (v) => setState(() => page = v),
      labelType: NavigationRailLabelType.all,
      destinations: const [
        NavigationRailDestination(
          icon: Icon(Icons.home),
          label: Text('HOME'),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.info_outline),
          label: Text('INFO'),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.discord),
          label: Text('DISCORD'),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.settings),
          label: Text('SETTINGS'),
        ),
      ],
    );
  }

  Widget _bottomBar() {
    return NavigationBar(
      selectedIndex: page,
      onDestinationSelected: (v) => setState(() => page = v),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.info), label: 'Info'),
        NavigationDestination(icon: Icon(Icons.chat), label: 'Discord'),
        NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
      ],
    );
  }

  Widget _content() {
    switch (page) {
      case 1:
        return _card(
          'SERVER INFORMATION',
          const Text(
            'Prime Roleplay\\nSA-MP Multiplayer\\nServer connection: Not configured',
          ),
        );
      case 2:
        return _card(
          'DISCORD LOGIN',
          const Column(
            children: [
              Icon(Icons.chat, size: 65, color: Color(0xFF7289DA)),
              SizedBox(height: 15),
              Text('Connect with Discord to enter the city'),
              SizedBox(height: 15),
              Text('OAuth2 integration coming soon'),
            ],
          ),
        );
      case 3:
        return _card(
          'CLIENT SETTINGS',
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Graphics Mode: Full'),
              SizedBox(height: 15),
              Text('Launcher Version: 1.0.0'),
              SizedBox(height: 15),
              Text('Anti-cheat: Not configured'),
            ],
          ),
        );
      default:
        return _home();
    }
  }

  Widget _home() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'SAN ANDREAS MULTIPLAYER',
          style: TextStyle(
            color: Color(0xFF29B9F2),
            letterSpacing: 2,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        _card(
          'WELCOME TO PRIME',
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.shield, size: 85, color: Color(0xFF29B9F2)),
              const SizedBox(height: 15),
              const Text(
                'Your Roleplay Journey Starts Here',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 25),
              const Text('IN-GAME CHARACTER NAME'),
              const SizedBox(height: 10),
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  hintText: 'Firstname_Lastname',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              const Text('SERVER STATUS: OFFLINE',
                  style: TextStyle(color: Colors.redAccent)),
              const SizedBox(height: 20),
              const FilledButton(
                onPressed: null,
                child: Padding(
                  padding: EdgeInsets.all(14),
                  child: Text('PLAY'),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Game connection will be enabled after server setup.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.blueGrey, fontSize: 11),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _card(String title, Widget child) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF101A2A),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF20364D)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Color(0xFF29B9F2),
              )),
          const SizedBox(height: 25),
          child,
        ],
      ),
    );
  }
}
