List<String> menuItems = [
  'Breakfast',
  'Lunch',
  'Dinner',
  'Snack',
  'Cheat Menu',
];

class RecipeItems {
  final String image, name, woner, wonerName, reviews;
  final int carb;
  final double rate;
  final int calorie, fat, protien, weight;
  final bool fav;

  RecipeItems({
    required this.image,
    required this.wonerName,
    required this.woner,
    required this.name,
    required this.reviews,
    required this.carb,
    required this.rate,
    required this.calorie,
    required this.fat,
    required this.protien,
    required this.weight,
    required this.fav,
  });
}
