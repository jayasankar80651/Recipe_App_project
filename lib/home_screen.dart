import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:recipe_app_project/description.dart';
import 'package:recipe_app_project/recipe_model.dart';

class RecipeHomeScreen extends StatefulWidget {
  const RecipeHomeScreen({super.key});

  @override
  State<RecipeHomeScreen> createState() => _RecipeHomeScreenState();
}

class _RecipeHomeScreenState extends State<RecipeHomeScreen> {
  bool Loading = true;
  RecipeModelApi? datafromapi;
  getData() async {
    try {
      String url = "https://dummyjson.com/recipes";
      http.Response res = await http.get(Uri.parse(url));
      if (res.statusCode == 200) {
        setState(() {
          datafromapi = RecipeModelApi.fromJson(jsonDecode(res.body));
          Loading = false;
        });
      } else {
        setState(() {
          datafromapi = null;
          Loading = false;
        });
      }
    } catch (error) {
      print(error.toString());
    }
  }

  void initState() {
    super.initState();
    getData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.cyanAccent,
      appBar: AppBar(title: Text("Recipe App",style: TextStyle(fontWeight: FontWeight.bold),), backgroundColor: Colors.cyan),
      body: Loading
          ? const Center(child: CircularProgressIndicator())
          : datafromapi == null
          ? const Center(child: Text("Failed to Load Data"))
          : GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
              ),
              itemCount: datafromapi!.recipes.length,
              itemBuilder: (context, index) {
                final recipe = datafromapi!.recipes[index];
                return GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> DescriptionScreen(recipe:recipe)));
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    padding: EdgeInsets.all(10),
                    margin: EdgeInsets.all(10),
                    child: Column(
                      children: [
                        Container(
                          height: 100,
                          width: 100,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: NetworkImage(recipe.image),
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          recipe.name,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          recipe.cuisine,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
