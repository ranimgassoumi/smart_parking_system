import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:smart_park/api/api_service.dart';
import 'package:smart_park/pages/MapPage.dart';
import 'package:smart_park/pages/PayPage.dart';
import 'package:smart_park/pages/ProfilePage.dart';
import 'package:smart_park/pages/login_page.dart';
import 'package:smart_park/pages/parking.dart';

class DashboardPage extends StatefulWidget {
  final ApiService apiService;
  final String userName;
  final String userEmail;

  const DashboardPage({
    super.key,
    required this.apiService,
    required this.userName,
    required this.userEmail,
  });

  @override
  _DashboardPageState createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> with TickerProviderStateMixin {
  // Animations
  late AnimationController _pulseController;
  late AnimationController _gateController;
  late Animation<double> _pulseAnim;
  bool gateOpen = false;

  // Slots
  List<Map<String, dynamic>> slots = [];
  int availableCount = 0;
  int occupiedCount = 0;
  final Map<String, bool> _tilted = {};
  Timer? _timer;

  // Bottom Navigation
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1300))
      ..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 0.92, end: 1.08).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _gateController = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));

    fetchSlots();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) => fetchSlots());
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _gateController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  Future<void> fetchSlots() async {
    try {
      final data = await widget.apiService.getSlots();
      setState(() {
        slots = data.map<Map<String, dynamic>>((e) => Map<String, dynamic>.from(e)).toList();
        _tilted.clear();
        for (var slot in slots) _tilted[slot['slotId']] = false;
        availableCount = slots.where((s) => s['occupied'] == false).length;
        occupiedCount = slots.where((s) => s['occupied'] == true).length;
      });
    } catch (e) {
      print("Error fetching slots: $e");
    }
  }

  void toggleGate() {
    setState(() => gateOpen = !gateOpen);
    gateOpen ? _gateController.forward() : _gateController.reverse();
  }

  // Bottom Navigation Pages
 List<Widget> get _pages => [
  _dashboardContent(), // reste ici car c'est interne
  ProfilePage(
    userName: widget.userName,
    userEmail: widget.userEmail,
  ),
  const MapPage(),
];


  void _onNavTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  // ---------------- Widgets ----------------
  Widget _topInfoCard({required String title, required String value, required Color color, bool pulsing = false}) {
    final child = Container(
      width: 110,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white24),
        boxShadow: [BoxShadow(color: color.withOpacity(0.25), blurRadius: 20, spreadRadius: pulsing ? 3 : 1)],
      ),
      child: Column(
        children: [
          Icon(Icons.circle, color: color, size: 28),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Text(value, style: TextStyle(color: color, fontSize: 24, fontWeight: FontWeight.bold)),
        ],
      ),
    );
    return pulsing ? ScaleTransition(scale: _pulseAnim, child: child) : child;
  }

  Widget _animatedGateCard() {
    return GestureDetector(
      onTap: toggleGate,
      child: Container(
        width: 110,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white24),
          boxShadow: [
            BoxShadow(
              color: gateOpen ? Colors.greenAccent.withOpacity(0.2) : Colors.amberAccent.withOpacity(0.2),
              blurRadius: 20,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          children: [
            AnimatedBuilder(
              animation: _gateController,
              builder: (_, __) {
                final angle = -(_gateController.value * (math.pi / 6));
                return Transform.rotate(
                  angle: angle,
                  child: Icon(Icons.exit_to_app, size: 30, color: gateOpen ? Colors.greenAccent : Colors.amberAccent),
                );
              },
            ),
            const SizedBox(height: 10),
            const Text("Gate", style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            Text(gateOpen ? "Open" : "Closed",
                style: TextStyle(color: gateOpen ? Colors.greenAccent : Colors.amberAccent, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text("Tap to ${gateOpen ? "Close" : "Open"}", style: const TextStyle(color: Colors.white38, fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget _slotCard(String slot, String status, Color glowColor) {
    final tilted = _tilted[slot] ?? false;
    final matrix = Matrix4.identity()
      ..setEntry(3, 2, 0.0015)
      ..rotateX(tilted ? -0.06 : 0)
      ..rotateY(tilted ? 0.08 : 0)
      ..translate(0.0, tilted ? -6.0 : 0.0);

    return GestureDetector(
      onTapDown: (_) => setState(() => _tilted[slot] = true),
      onTapUp: (_) => Future.delayed(const Duration(milliseconds: 150), () => setState(() => _tilted[slot] = false)),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: glowColor, width: 1.4),
          boxShadow: [BoxShadow(color: glowColor.withOpacity(0.22), blurRadius: 18, spreadRadius: 1, offset: const Offset(0, 6))],
        ),
        child: Transform(
          transform: matrix,
          alignment: Alignment.center,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(colors: [glowColor.withOpacity(0.28), Colors.transparent]))),
                  Icon(status == "Available" ? Icons.check_circle : Icons.cancel, color: glowColor, size: 45),
                ],
              ),
              const SizedBox(height: 10),
              Text(slot, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Text(status, style: TextStyle(color: glowColor, fontSize: 16, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dashboardContent() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [Color(0xFF3242AA), Color(0xFF02074A)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Builder(
                    builder: (context) {
                      return IconButton(
                        icon: const Icon(Icons.menu, color: Colors.white),
                        onPressed: () => Scaffold.of(context).openDrawer(),
                      );
                    },
                  ),
                  const SizedBox(width: 10),
                  const Text("Smart Parking", style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 6),
              const Text("Live monitoring • Tap a slot", style: TextStyle(color: Colors.white70, fontSize: 13)),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _topInfoCard(title: "Available", value: "$availableCount", color: Colors.greenAccent, pulsing: true),
                  _topInfoCard(title: "Occupied", value: "$occupiedCount", color: Colors.redAccent),
                  _animatedGateCard(),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: const [
              Text("Parking Slots", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              Spacer(),
              Icon(Icons.check_circle, color: Colors.greenAccent, size: 16),
              SizedBox(width: 6),
              Text("Available", style: TextStyle(color: Colors.white70)),
              SizedBox(width: 12),
              Icon(Icons.cancel, color: Colors.redAccent, size: 16),
              SizedBox(width: 6),
              Text("Occupied", style: TextStyle(color: Colors.white70)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, crossAxisSpacing: 16, mainAxisSpacing: 16),
              itemCount: slots.length,
              itemBuilder: (context, index) {
                final slot = slots[index];
                return _slotCard(slot['slotId'], slot['occupied'] ? "Occupied" : "Available",
                    slot['occupied'] ? Colors.redAccent : Colors.greenAccent);
              },
            ),
          ),
        ),
      ],
    );
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF02074A),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [Color(0xFF3242AA), Color(0xFF02074A)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
              ),
              accountName: Text(widget.userName, style: const TextStyle(fontSize: 18)),
              accountEmail: Text(widget.userEmail),
            ),
            ListTile(
  leading: const Icon(Icons.local_parking),
  title: const Text("Parking"),
  onTap: () {
    Navigator.pop(context); // يغلق الـ Drawer
   Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PickParkingSlotPage()
      ),
    );
  },
),

            ListTile(leading: const Icon(Icons.calendar_month), title: const Text("Reserve"), onTap: () => Navigator.pop(context)),
            ListTile(leading: const Icon(Icons.payment), title: const Text("Pay"), onTap: () {
    Navigator.pop(context); // يغلق الـ Drawer
   Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PayPage()
      ),
    );
  },
),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Logout"),
              onTap: () async {
                Navigator.pop(context);
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
      body: SafeArea(child: _pages[_selectedIndex]),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF02074A),
        selectedItemColor: Colors.greenAccent,
        unselectedItemColor: Colors.white70,
        currentIndex: _selectedIndex,
        onTap: _onNavTapped,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: "Dashboard"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: "Map"),
        ],
      ),
    );
  }
}
