import 'package:flutter/material.dart';
import '../models/driver.dart';
import '../data/mock_data.dart';
import '../components/track_widget.dart';

class RaceScreen extends StatefulWidget {
  const RaceScreen({Key? key}) : super(key: key);

  @override
  RaceScreenState createState() => RaceScreenState();
}

class RaceScreenState extends State<RaceScreen> with TickerProviderStateMixin {
  late AnimationController controller;
  late AnimationController panelController;
  late Animation<Offset> panelOffset;
  Driver? selectedDriver;
  bool isPlaying = true;

  @override
  void initState() {
    super.initState();
    selectedDriver = mockDrivers.first;
    
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 15),
    )..repeat();

    panelController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    panelOffset = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: panelController,
      curve: Curves.easeOutBack,
    ));

    panelController.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    panelController.dispose();
    super.dispose();
  }

  void togglePlayPause() {
    setState(() {
      isPlaying = !isPlaying;
      if (isPlaying) {
        controller.repeat();
      } else {
        controller.stop();
      }
    });
  }

  void selectDriver(Driver driver) {
    if (selectedDriver?.id == driver.id) return;
    
    setState(() {
      selectedDriver = driver;
    });
    panelController.reset();
    panelController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF4A4E59), Color(0xFF1E2025)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              buildTopBar(),
              if (selectedDriver != null) buildSelectedDriverHeader(),
              const SizedBox(height: 16),
              Expanded(
                child: GestureDetector(
                  onTap: togglePlayPause,
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedBuilder(
                    animation: controller,
                    builder: (context, child) {
                      return TrackWidget(
                        drivers: mockDrivers,
                        animationValue: controller.value,
                        onDriverSelected: selectDriver,
                        selectedDriverId: selectedDriver?.id,
                      );
                    },
                  ),
                ),
              ),
              if (selectedDriver != null)
                SlideTransition(
                  position: panelOffset,
                  child: buildBottomPanel(),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () {},
          ),
          const Text(
            'Race results',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget buildSelectedDriverHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 15,
            color: Colors.white,
            child: Image.asset(selectedDriver!.flagAsset, fit: BoxFit.cover),
          ),
          const SizedBox(width: 8),
          Text(
            selectedDriver!.name,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),
          ),
          const SizedBox(width: 8),
          Image.asset(selectedDriver!.teamLogoAsset, fit: BoxFit.cover, width: 30),
          const Spacer(),
          const Icon(Icons.timer, size: 14, color: Colors.grey),
          const SizedBox(width: 4),
          const Text(
            '8:24/MI',
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
          const SizedBox(width: 12),
          Text(
            selectedDriver!.gap.isEmpty ? 'LEADER' : selectedDriver!.gap,
            style: const TextStyle(color: Colors.greenAccent, fontWeight: FontWeight.bold, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget buildBottomPanel() {
    return Container(
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF2A2829),
        borderRadius: BorderRadius.circular(8),
      ),
      margin: const EdgeInsets.all(16.0),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text('CURRENT LAP TIME', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    const SizedBox(width: 4),
                    Icon(Icons.arrow_drop_down, color: Colors.red.shade400),
                  ],
                ),
                Text(
                  selectedDriver!.bestLap,
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Courier',
                    color: Colors.white,
                  ),
                ),
                const Spacer(),
                Row(
                  children: [
                    Container(
                      width: 24,
                      height: 16,
                      color: Colors.white,
                      child: Image.asset(selectedDriver!.flagAsset, fit: BoxFit.cover),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      selectedDriver!.fullName,
                      style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500),
                    ),
                  ],
                )
              ],
            ),
          ),
          Positioned(
            right: -20,
            bottom: 0,
            child: SizedBox(
              height: 180,
              child: Container(
                width: 150,
                color: Colors.transparent,
                child: Image.asset(selectedDriver!.photoAsset, fit: BoxFit.cover),
              ),
            ),
          )
        ],
      ),
    );
  }
}
