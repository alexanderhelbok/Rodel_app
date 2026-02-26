import 'package:flutter/material.dart';
import '../models/sled.dart';
import '../widgets/g_plot.dart';
import '../widgets/color_bar_slider.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

class SledDetailScreen extends StatefulWidget {
  final Sled sled;

  const SledDetailScreen({super.key, required this.sled});

  @override
  State<SledDetailScreen> createState() => _SledDetailScreenState();
}

class _SledDetailScreenState extends State<SledDetailScreen> {
  double gx = 0.0;
  double gy = 0.0;

  int _selectedIndex = 0;

  // Frontlight
  double frontlightValue = 0; // -100 to +100

  // RGB strip
  double stripBrightness = 50;
  String selectedEffect = "Static";
  Color selectedColor = Colors.blue;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  void initState() {
    super.initState();

    // Simulated live updates (replace later with BLE stream)
    Stream.periodic(const Duration(milliseconds: 100), (i) {
      return (
        (i % 100) / 50 - 1,
        ((i * 1.3) % 100) / 50 - 1,
      );
    }).listen((value) {
      setState(() {
        gx = value.$1;
        gy = value.$2;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final sled = widget.sled; // <-- IMPORTANT change

    return Scaffold(
      appBar: AppBar(
        title: Text(sled.name),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: "Overview",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.lightbulb),
            label: "LEDs",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.sensors),
            label: "Sensors",
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: _buildSelectedTab(),
      ),
    );
  }

  Widget _buildSelectedTab() {
    switch (_selectedIndex) {
      case 0:
        return _buildOverview();
      case 1:
        return _buildLedControl();
      case 2:
        return const Center(child: Text("Sensors coming soon"));
      default:
        return const SizedBox();
    }
  }

  Widget _buildOverview() {
    final sled = widget.sled;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Image.asset(
                sled.imagePath,
                height: 200,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Text(
                  "Battery: 80%\n"
                  "Total Distance: 12.5 km\n"
                  "Total Time: 45 minutes\n"
                  "Last Ride: 2024-06-01\n",
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text("Live Acceleration (G-Plot)"),
          const SizedBox(height: 12),
          GPlot(gx: gx, gy: gy),
        ],
      ),
    );
  }

  Widget _buildLedControl() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// FRONTLIGHT SECTION
          Text("Frontlight", style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),

          Text("Brightness / Mode"),
          ColorBarSlider(
            value: frontlightValue,
            min: -100,
            max: 100,
            gradient: frontlightValue >= 0
              ? LinearGradient(colors: [Colors.green, Colors.lightGreen])
              : LinearGradient(colors: [Colors.orange, Colors.red]),
            onChanged: (val) {
              setState(() {
                frontlightValue = val;
              });
            },
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text("Mode 1"),
              Text("OFF"),
              Text("Mode 2"),
            ],
          ),

          const SizedBox(height: 40),

          /// RGB STRIP SECTION
          Text("RGB Strip", style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),

          Text("Brightness"),
          ColorBarSlider(
            value: stripBrightness,
            min: 0,
            max: 100,
            gradient: LinearGradient(
              colors: [Colors.blue, Colors.cyan],
            ),
            onChanged: (val) {
              setState(() {
                stripBrightness = val;
              });
            },
          ),

          const SizedBox(height: 16),

          Text("Effect"),
          DropdownButton<String>(
            value: selectedEffect,
            isExpanded: true,
            items: [
              "Static",
              "Breathing",
              "Rainbow",
              "Police",
              "Strobe"
            ].map((effect) {
              return DropdownMenuItem(
                value: effect,
                child: Text(effect),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                selectedEffect = value!;
              });
            },
          ),

          const SizedBox(height: 24),

          Text("Color"),
          const SizedBox(height: 12),

          _buildColorWheel(),
        ],
      ),
    );
  }

  Widget _buildColorWheel() {
    return ColorPicker(
      pickerColor: selectedColor,
      onColorChanged: (color) {
        setState(() {
          selectedColor = color;
        });
      },
      enableAlpha: false,
      labelTypes: const [],
      pickerAreaHeightPercent: 0.7,
    );
  }
}