// To parse this JSON data, do
//
//     final recipeModelApi = recipeModelApiFromJson(jsonString);

import 'dart:convert';

RecipeModelApi recipeModelApiFromJson(String str) =>
    RecipeModelApi.fromJson(json.decode(str));

class RecipeModelApi {
  List<Recipe> recipes;

  RecipeModelApi({required this.recipes});

  factory RecipeModelApi.fromJson(Map<String, dynamic> json) => RecipeModelApi(
    recipes: List<Recipe>.from(json["recipes"].map((x) => Recipe.fromJson(x))),
  );
}

class Recipe {
  int id;
  String name;
  List<String> ingredients;
  List<String> instructions;
  int prepTimeMinutes;
  int cookTimeMinutes;
  int servings;
  String cuisine;
  String image;

  Recipe({
    required this.id,
    required this.name,
    required this.ingredients,
    required this.instructions,
    required this.prepTimeMinutes,
    required this.cookTimeMinutes,
    required this.servings,
    required this.cuisine,
    required this.image,
  });

  factory Recipe.fromJson(Map<String, dynamic> json) => Recipe(
    id: json["id"],
    name: json["name"],
    ingredients: List<String>.from(json["ingredients"].map((x) => x)),
    instructions: List<String>.from(json["instructions"].map((x) => x)),
    prepTimeMinutes: json["prepTimeMinutes"],
    cookTimeMinutes: json["cookTimeMinutes"],
    servings: json["servings"],
    cuisine: json["cuisine"],
    image: json["image"],
  );
}
