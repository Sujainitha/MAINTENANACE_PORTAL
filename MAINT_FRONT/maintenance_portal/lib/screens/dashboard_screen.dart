import 'package:flutter/material.dart';
import 'package:maintenance_portal/utils/constants.dart';
import 'plant_detail_screen.dart';

class DashboardScreen extends StatefulWidget {
  final String userId;

  const DashboardScreen({super.key, required this.userId});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _showPlants = false;

  final List<Map<String, String>> plants = [
    {"id": "1009", "name": "Plant 1009 - KAAR"},
    {"id": "2206", "name": "Plant 2206 - AMUL"},
    {"id": "Z001", "name": "Plant Z001 - WERK 0001"},
    {"id": "0001", "name": "Plant 0001 - WERK 0001"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text("Maintenance Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pop(context),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppPadding.screen),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Welcome Section with Icon
            Row(
              children: [
                const Icon(Icons.account_circle, color: Colors.blue, size: 30),
                const SizedBox(width: 10),
                Text(
                  "Welcome, ${widget.userId}",
                  style: AppTextStyles.heading.copyWith(fontSize: 22),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // 🔹 Subtitle with Icon
            Row(
              children: const [
                Icon(Icons.assignment_turned_in,
                    color: Colors.blue, size: 22),
                SizedBox(width: 8),
                Text(
                  "These are the plants assigned to you",
                  style: AppTextStyles.subtitle,
                ),
              ],
            ),
            const SizedBox(height: 20),

            // 🔹 View Plants Button
            Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(
                      vertical: 12, horizontal: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                icon: const Icon(Icons.factory, color: Colors.white),
                label: Text(
                  _showPlants ? "Hide Plants" : "View Plants",
                  style:
                      const TextStyle(color: Colors.white, fontSize: 16),
                ),
                onPressed: () {
                  setState(() {
                    _showPlants = !_showPlants;
                  });
                },
              ),
            ),

            const SizedBox(height: 20),

            // 🔹 Plant Tiles
            if (_showPlants)
              Expanded(
                child: GridView.builder(
                  itemCount: plants.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // 2 tiles per row
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.3,
                  ),
                  itemBuilder: (context, index) {
                    final plant = plants[index];
                    return MouseRegion(
                      cursor: SystemMouseCursors.click, // 🔹 hand symbol
                      child: Card(
                        elevation: 8, // 🔹 stronger shadow
                        shadowColor: Colors.blue.withOpacity(0.6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        color: AppColors.card,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(12),
                          splashColor: Colors.blue.withOpacity(0.2),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => PlantDetailScreen(
                                  plantId: plant["id"]!,
                                ),
                              ),
                            );
                          },
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.factory,
                                  size: 40, color: AppColors.primary),
                              const SizedBox(height: 10),
                              Text(
                                plant["name"]!,
                                textAlign: TextAlign.center,
                                style: AppTextStyles.heading
                                    .copyWith(fontSize: 16),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
