import 'package:material_ui/material_ui.dart';

class LiveMatchModel {
  final int awayGoal;
  final int homeGoal;
  final int time; // time of the match
  final String awayLogo;
  final String homeLogo;
  final String awayTitle;
  final String homeTitle;
  final String stadium;
  final Color color;
  final Color textColors;
  bool onTheWinner;
  final DecorationImage backgroundImage;
  final int shotOnTarget, possession, redCard, yellowCard, corner;

  LiveMatchModel({
    required this.awayGoal,
    required this.homeGoal,
    required this.time,
    required this.awayLogo,
    required this.homeLogo,
    required this.awayTitle,
    required this.homeTitle,
    required this.stadium,
    required this.color,
    required this.textColors,
    required this.onTheWinner,
    required this.backgroundImage,
    required this.shotOnTarget,
    required this.possession,
    required this.redCard,
    required this.yellowCard,
    required this.corner,
  });
}

List<LiveMatchModel> liveMatches = [
  LiveMatchModel(
    awayGoal: 3,
    homeGoal: 0,
    time: 83,
    awayLogo: "assets/leicester_city.png",
    homeLogo: "assets/chelsea.png",
    awayTitle: "Lester City",
    homeTitle: "Chelsea",
    stadium: "St James Park",
    color: const Color(0xff202020),
    textColors: Colors.white,
    onTheWinner: false,
    backgroundImage: const DecorationImage(
      image: AssetImage("assets/pl.png"),
      fit: BoxFit.contain,
      alignment: Alignment.bottomLeft,
    ),
    shotOnTarget: 2,
    possession: 60,
    redCard: 5,
    yellowCard: 6,
    corner: 12,
  ),
  LiveMatchModel(
    awayGoal: 1,
    homeGoal: 2,
    stadium: "London Stadium",
    time: 55,
    onTheWinner: true,
    awayLogo: "assets/southampton.png",
    homeLogo: "assets/west_ham.png",
    awayTitle: "Southampton",
    homeTitle: "West Ham",
    color: const Color(0xffe4e4e4),
    textColors: Colors.black,
    backgroundImage: const DecorationImage(
      image: AssetImage("assets/pl.png"),
      fit: BoxFit.contain,
      alignment: Alignment.bottomLeft,
      opacity: 0.1,
    ),
    shotOnTarget: 5,
    possession: 65,
    yellowCard: 5,
    redCard: 1,
    corner: 8,
  ),
  LiveMatchModel(
    awayGoal: 0,
    homeGoal: 2,
    stadium: "Camp Nou",
    time: 83,
    awayLogo: "assets/bayern.png",
    homeLogo: "assets/barcelona.png",
    awayTitle: "Bayern Munich",
    homeTitle: "FC Barcelona",
    onTheWinner: true,
    color: const Color(0xff202020),
    textColors: Colors.white,
    backgroundImage: const DecorationImage(
      image: AssetImage("assets/pl.png"),
      fit: BoxFit.contain,
      alignment: Alignment.bottomLeft,
      opacity: 0.3,
    ),
    shotOnTarget: 3,
    possession: 66,
    yellowCard: 2,
    redCard: 2,
    corner: 4,
  ),
  LiveMatchModel(
    awayGoal: 2,
    homeGoal: 3,
    time: 55,
    stadium: "Etihad Stadium",
    awayLogo: "assets/arsenal.png",
    homeLogo: "assets/man_city.png",
    awayTitle: "Arsenal",
    homeTitle: "Manchester City",
    onTheWinner: true,
    color: const Color(0xffe4e4e4),
    textColors: Colors.black,
    backgroundImage: const DecorationImage(
      image: AssetImage("assets/pl.png"),
      fit: BoxFit.contain,
      alignment: Alignment.bottomLeft,
      opacity: 0.2,
    ),
    shotOnTarget: 5,
    possession: 51,
    yellowCard: 3,
    redCard: 1,
    corner: 8,
  ),
];
