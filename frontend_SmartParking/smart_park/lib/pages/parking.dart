import 'package:flutter/material.dart';

class PickParkingSlotPage extends StatefulWidget {
  const PickParkingSlotPage({super.key});

  @override
  State<PickParkingSlotPage> createState() => _PickParkingSlotPageState();
}

class _PickParkingSlotPageState extends State<PickParkingSlotPage>
    with TickerProviderStateMixin {
  int selectedFloor = 1;
  String? selectedSlot;

  // Example Data
  final Map<int, List<String>> floorSlots = {
    1: ["A01", "A02", "A03", "A04", "A05", "A06"],
    2: ["B01", "B02", "B03", "B04", "B05"],
    3: ["C01", "C02", "C03", "C04"],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Pick Parking Slot",
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// FLOOR TABS
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                buildFloorTab(1, "1st Floor"),
                buildFloorTab(2, "2nd Floor"),
                buildFloorTab(3, "3rd Floor"),
              ],
            ),
          ),

          const SizedBox(height: 10),

          /// PARKING MAP
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                const Text(
                  "Entry",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 15),

                buildParkingLayout(),
              ],
            ),
          ),

          /// SUBMIT BUTTON
          Container(
            padding: const EdgeInsets.all(20),
            child: ElevatedButton(
              onPressed: selectedSlot == null ? null : () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                minimumSize: const Size.fromHeight(55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                selectedSlot == null
                    ? "Select a Slot"
                    : "Proceed with Spot ($selectedSlot)",
                style: const TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// FLOOR TAB WIDGET
  Widget buildFloorTab(int floor, String title) {
    bool active = selectedFloor == floor;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedFloor = floor),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: active ? Colors.blue : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: Text(
            title,
            style: TextStyle(
              color: active ? Colors.white : Colors.black54,
              fontSize: 15,
              fontWeight: active ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  /// PARKING MAP UI
  Widget buildParkingLayout() {
    final slots = floorSlots[selectedFloor]!;

    return Column(
      children: List.generate(slots.length, (index) {
        final slotId = slots[index];

        return Container(
          margin: const EdgeInsets.only(bottom: 18),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(slotId, style: const TextStyle(fontSize: 16)),

              GestureDetector(
                onTap: () => setState(() => selectedSlot = slotId),
                child: Container(
                  width: 130,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: selectedSlot == slotId
                          ? Colors.blue
                          : Colors.grey.shade300,
                      width: 2,
                    ),
                    color: selectedSlot == slotId
                        ? Colors.blue.withOpacity(0.15)
                        : Colors.grey.shade200,
                  ),
                  alignment: Alignment.center,
                  child: selectedSlot == slotId
                      ? const Text(
                          "Selected",
                          style: TextStyle(
                              fontSize: 15, color: Colors.blue, fontWeight: FontWeight.bold),
                        )
                      : const Icon(Icons.directions_car, size: 28),
                ),
              ),

              Text(slotId),
            ],
          ),
        );
      }),
    );
  }
}
