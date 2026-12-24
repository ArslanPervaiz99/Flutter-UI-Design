import 'package:football_score_app_ui/constants.dart';
import 'package:football_score_app_ui/models/live_match_model.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';

class AppHomeScreen extends StatefulWidget {
  const AppHomeScreen({super.key});

  @override
  State<AppHomeScreen> createState() => _AppHomeScreenState();
}

class _AppHomeScreenState extends State<AppHomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: myHeader(),
      body: Column(
        children: [
          liveMatchHeadingRow(),
          SizedBox(
            height: 230,
            child: ListView.builder(
              itemCount: liveMatches.length,
              shrinkWrap: true,
              padding: const EdgeInsets.only(left: 20),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                final live = liveMatches[index];
                return GestureDetector(
                  onTap: () {},
                  child: LiveMatchData(live: live),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Padding liveMatchHeadingRow() {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Row(
        children: [
          Text(
            "Live Match",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w500,
              color: Colors.black54,
              letterSpacing: -1.5,
            ),
          ),
          Spacer(),
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12.withValues(alpha: 0.08),
                  blurRadius: 20,
                ),
              ],
            ),
            child: Row(
              children: [
                Image.asset('assets/pl.png', width: 30, height: 30),
                SizedBox(width: 3),
                Text(
                  "Premier League",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                    letterSpacing: -1,
                  ),
                ),
                SizedBox(width: 5),
                const Icon(Icons.keyboard_arrow_down_outlined),
              ],
            ),
          ),
        ],
      ),
    );
  }

  AppBar myHeader() {
    return AppBar(
      backgroundColor: Colors.white,
      actions: [
        const SizedBox(width: 20),
        Padding(
          padding: EdgeInsets.all(5),
          child: Material(
            elevation: 0.2,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.all(8),
              child: const Icon(Iconsax.category),
            ),
          ),
        ),
        const Spacer(),
        Row(
          children: [
            Text(
              "S",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 35,
                letterSpacing: -2,
              ),
            ),
            Icon(Icons.sports_soccer, color: kPrimaryColor, size: 25),
            Text(
              "ccer",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 30,
                letterSpacing: -2,
              ),
            ),
            SizedBox(width: 8),
            Text(
              "Nerds",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: kPrimaryColor,
                fontSize: 30,
                letterSpacing: -2,
              ),
            ),
          ],
        ),
        const Spacer(),
        Padding(
          padding: EdgeInsets.all(5),
          child: Material(
            elevation: 0.2,
            borderRadius: BorderRadius.circular(10),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.all(8),
              child: const Stack(
                children: [
                  Icon(Iconsax.notification),
                  Positioned(
                    right: 4,
                    child: CircleAvatar(
                      radius: 4,
                      backgroundColor: kPrimaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 15),
      ],
    );
  }
}

// this is match slider widget
class LiveMatchData extends StatelessWidget {
  const new({super.key, required this.live});

  final LiveMatchModel live;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 230,
      margin: EdgeInsets.only(right: 20),
      padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(35),
        color: live.color,
        image: live.backgroundImage,
      ),
      child: Column(
        children: [
          Text(
            live.stadium,
            style: TextStyle(
              color: live.textColors,
              fontSize: 16,
              letterSpacing: -1,
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            "Week 12",
            style: TextStyle(
              letterSpacing: -1,
              color: live.textColors,
              fontSize: 11,
            ),
          ),
          SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Image.asset(live.homeLogo, height: 90, width: 90),
                  const SizedBox(height: 10),
                  Text(
                    live.homeTitle.toUpperCase(),
                    style: TextStyle(
                      fontSize: 16,
                      color: live.textColors,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -1,
                    ),
                  ),
                  Text(
                    "Home",
                    style: TextStyle(
                      color: live.textColors,
                      fontSize: 13,
                      letterSpacing: -1,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 20),
              Column(
                children: [
                  SizedBox(height: 5),
                  Text(
                    "${live.time}'",
                    style: TextStyle(color: live.textColors, fontSize: 14),
                  ),
                  const SizedBox(height: 5),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: "${live.homeGoal} : ",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 36,
                            color: live.onTheWinner
                                ? kPrimaryColor
                                : live.textColors,
                          ),
                        ),
                        TextSpan(
                          text: live.awayGoal.toString(),
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: live.onTheWinner
                                ? live.textColors
                                : kPrimaryColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 20),

              Column(
                children: [
                  Image.asset(live.awayLogo, height: 90, width: 90),
                  const SizedBox(height: 10),
                  Text(
                    live.awayTitle.toUpperCase(),
                    style: TextStyle(
                      fontSize: 16,
                      color: live.textColors,
                      fontWeight: FontWeight.w500,
                      letterSpacing: -1,
                    ),
                  ),
                  Text(
                    "Away",
                    style: TextStyle(
                      color: live.textColors,
                      fontSize: 13,
                      letterSpacing: -1,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
