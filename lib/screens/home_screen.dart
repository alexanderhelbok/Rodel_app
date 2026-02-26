import 'package:flutter/material.dart';
import '../models/sled.dart';
import '../widgets/sled_card.dart';
import 'sled_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Sled> sleds = [
      Sled(
        id: "SLED-001",
        name: "Red Lightning",
        imagePath: "assets/images/Rodel_rot.png",
      ),
      Sled(
        id: "SLED-002",
        name: "Blue Thunder",
        imagePath: "assets/images/Rodel_blau.png",
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Techified Sleds"),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: sleds.length,
              itemBuilder: (context, index) {
                return SledCard(
                  sled: sleds[index],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            SledDetailScreen(sled: sleds[index]),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton.icon(
              onPressed: () {
                // Later: trigger Bluetooth scan
              },
              icon: const Icon(Icons.bluetooth),
              label: const Text("Connect New Sled"),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
            ),
          ),
        ],
      ),
    );
  }
}