import 'package:espressos_map/profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class EspressoMap extends StatelessWidget {
  const EspressoMap({super.key});

  // Hardcoded coordinates for simplicity (x, y in fraction of map width/height)
  final List<Map<String, dynamic>> pastEvents = const [
    {"city": "Denver", "country": "USA", "x": 0.22, "y": 0.40},
    {"city": "San Francisco", "country": "USA", "x": 0.18, "y": 0.45},
    {"city": "New York", "country": "USA", "x": 0.27, "y": 0.42},
    {"city": "Cannes", "country": "France", "x": 0.47, "y": 0.38},
    {"city": "Bangkok", "country": "Thailand", "x": 0.70, "y": 0.55},
    {"city": "Brussels", "country": "Belgium", "x": 0.46, "y": 0.36},
    {"city": "Berlin", "country": "Germany", "x": 0.48, "y": 0.34},
  ];

  final List<Map<String, dynamic>> upcomingEvents = const [
    {"city": "Seoul", "country": "Korea", "x": 0.72, "y": 0.32},
    {"city": "Buenos Aires", "country": "Argentina", "x": 0.33, "y": 0.78},
  ];

  final espressoColor = const Color(0xFFDE9E67);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        centerTitle: true,
        backgroundColor: espressoColor,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(
              height: 120,
              width: 120,
              child: Image.asset("assets/images/espressos-removebg.png"),
            ),
            const SizedBox(width: 12),
            const Text(
              "Espresso Map ☕",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),

      body: Column(
        children: [
          // ✅ Legend Section
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.location_on, color: espressoColor, size: 20),
                const SizedBox(width: 4),
                const Text("Past Events"),
                const SizedBox(width: 16),
                Icon(Icons.location_on, color: Colors.black87, size: 20),
                const SizedBox(width: 4),
                const Text("Upcoming Events"),
              ],
            ),
          ),

          // ✅ Map with markers
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final mapWidth = constraints.maxWidth;
                final mapHeight = constraints.maxHeight;

                return Stack(
                  children: [
                    // World map background
                    Positioned.fill(
                      child: SvgPicture.asset(
                        "assets/images/world_map.svg",
                        fit: BoxFit.contain,
                      ),
                    ),

                    // Past events markers
                    ...pastEvents.map((event) {
                      return _buildMarker(
                        context,
                        event,
                        mapWidth,
                        mapHeight,
                        espressoColor, // Past event color
                      );
                    }),

                    // Upcoming events markers
                    ...upcomingEvents.map((event) {
                      return _buildMarker(
                        context,
                        event,
                        mapWidth,
                        mapHeight,
                        Colors.black87, // Upcoming event color
                      );
                    }),
                  ],
                );
              },
            ),
          ),

          Container(
            height: 50,
            color: Colors.brown,
            child: Padding(
              padding: const EdgeInsets.only(left: 100.0, bottom: 10),
              child: Row(
                children: [
                  Text('Brewed by ', style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                  ),),
                  MyProfileLink(),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildMarker(
      BuildContext context,
      Map<String, dynamic> event,
      double mapWidth,
      double mapHeight,
      Color color,
      ) {
    return Positioned(
      left: event["x"] * mapWidth,
      top: event["y"] * mapHeight,
      child: GestureDetector(
        onTap: () {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: Text("${event['city']}, ${event['country']}"),
              content: Text(
                "Event type: ${color == espressoColor ? 'Past' : 'Upcoming'}",
              ),
            ),
          );
        },
        child: Icon(
          Icons.location_on,
          color: color,
          size: 30,
        ),
      ),
    );
  }
}
