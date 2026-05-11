import 'package:adventurer_guild/pages/login_page.dart';
import 'package:adventurer_guild/pages/quest_page.dart';
import 'package:adventurer_guild/pages/detail_quest_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD4AF37), // Gold seed
          brightness: Brightness.dark,
          primary: const Color(0xFFD4AF37), // Gold
          surface: const Color(0xFF121212), // Very dark grey
          onSurface: const Color(0xFFE0E0E0),
          secondary: const Color(0xFF8B0000), // Dark Red
        ),
        textTheme: GoogleFonts.latoTextTheme(ThemeData.dark().textTheme),
        appBarTheme: AppBarTheme(
          scrolledUnderElevation: 0,
          backgroundColor: const Color(0xFF1A1A1A),
          centerTitle: true,
          titleTextStyle: GoogleFonts.cinzel(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: const Color(0xFFD4AF37),
          ),
        ),
      ),
      initialRoute: "/",
      onGenerateRoute: (settings) {
        if (settings.name == "/") {
          if (settings.arguments == null || settings.arguments is! Map) {
            return MaterialPageRoute(builder: (context) => const LoginPage());
          }
          final args = Map<String, dynamic>.from(settings.arguments as Map);
          return MaterialPageRoute(builder: (context) => MyApp(userData: args));
        }

        if (settings.name == "/login") {
          return MaterialPageRoute(builder: (context) => const LoginPage());
        }

        if (settings.name == "/detail") {
          final args = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (context) => DetailQuestPage(
              questData: args,
            ),
          );
        }
        return null;
      },
    ),
  );
}

class MyApp extends StatefulWidget {
  final Map<String, dynamic> userData;
  const MyApp({super.key, required this.userData});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Move dataQuest here to manage state
  final Map<String, Map<String, dynamic>> dataQuest = {
    '1': {'id': '1', 'complete': true, 'rank': "D", 'title': "Hunt 10 Wolf", 'reward': "50 Silver", 'desc': "The village needs help with a wolf pack. Hunt 10 of them.", 'image': "https://images.unsplash.com/photo-1590424744257-f571b764bf04?auto=format&fit=crop&q=80&w=800"},
    '2': {'id': '2', 'complete': false, 'rank': "S", 'title': "Defeat Fire Dragon", 'reward': "5000 Gold", 'desc': "A terrifying fire dragon is terrorizing the eastern mountains. Slay it!", 'image': "https://images.unsplash.com/photo-1574131599810-74673898256e?auto=format&fit=crop&q=80&w=800"},
    '3': {'id': '3', 'complete': false, 'rank': "C", 'title': "Hunt 3 Black Bear", 'reward': "200 Silver", 'desc': "Black bears have been stealing food from the merchants. Take out 3.", 'image': "https://images.unsplash.com/photo-1563286014-cb919240b9ce?auto=format&fit=crop&q=80&w=800"},
    '4': {'id': '4', 'complete': true, 'rank': "F", 'title': "Gather 12 Herb", 'reward': "20 Bronze", 'desc': "The alchemist needs fresh healing herbs. Gather 12 from the forest.", 'image': "https://images.unsplash.com/photo-1542385151-efd9000785a0?auto=format&fit=crop&q=80&w=800"},
    '5': {'id': '5', 'complete': true, 'rank': "F", 'title': "Deliver Secret Message", 'reward': "50 Bronze", 'desc': "Deliver this sealed scroll to the Lord of the neighboring town.", 'image': "https://images.unsplash.com/photo-1586075010923-2dd4570fb338?auto=format&fit=crop&q=80&w=800"},
    '6': {'id': '6', 'complete': false, 'rank': "B", 'title': "Defend Village from Bandit", 'reward': "500 Silver", 'desc': "Bandits are planning a raid tonight. Defend the villagers.", 'image': "https://images.unsplash.com/photo-1558564254-8e10e40ddb94?auto=format&fit=crop&q=80&w=800"},
    '7': {'id': '7', 'complete': false, 'rank': "B", 'title': "Kill 30 Goblins", 'reward': "400 Silver", 'desc': "Goblin infestation in the old mines. Clear them out.", 'image': "https://images.unsplash.com/photo-1605806616949-1e87b487cb2a?auto=format&fit=crop&q=80&w=800"},
    '8': {'id': '8', 'complete': true, 'rank': "F", 'title': "Find Lost Cat", 'reward': "10 Bronze", 'desc': "Little Timmy lost his cat near the forest edge. Please find it.", 'image': "https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?auto=format&fit=crop&q=80&w=800"},
    '9': {'id': '9', 'complete': false, 'rank': "SS", 'title': "Defeat Ancient Dragon", 'reward': "10000 Gold", 'desc': "The calamity awakens. Slay the ancient dragon before it destroys the continent.", 'image': "https://images.unsplash.com/photo-1605380582846-9f170cfd0ec1?auto=format&fit=crop&q=80&w=800"},
    '10': {'id': '10', 'complete': false, 'rank': "SSS", 'title': "Recruit Frieren to Party", 'reward': "Priceless", 'desc': "Find the legendary elven mage and convince her to join the guild.", 'image': "https://images.unsplash.com/photo-1518709268805-4e9042af9f23?auto=format&fit=crop&q=80&w=800"},
  };

  void takeQuest(String questId) {
    setState(() {
      dataQuest[questId]!['complete'] = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final String name = widget.userData['name'];
    final int level = widget.userData['level'];
    final String rank = widget.userData['rank'];
    final String role = widget.userData['role'];
    
    return Scaffold(
      appBar: AppBar(
        title: const Text("Adventure Guild"),
        elevation: 4,
        shadowColor: Colors.black.withOpacity(0.5),
      ),
      body: QuestPage(
        name: name, 
        level: level, 
        rank: rank, 
        role: role,
        dataQuest: dataQuest,
        onQuestTaken: takeQuest,
      ),
    );
  }
}
