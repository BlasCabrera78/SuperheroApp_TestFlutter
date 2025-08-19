import 'dart:convert';

import 'package:superhero_app/data/model/superhero_response.dart';
import 'package:http/http.dart' as http;

class Repository {
  Future<SuperheroResponse?> fetchSuperHeroInfo(String name)async{
    final response = await http.get(Uri.parse(
      "https://superheroapi.com/api/8c5b28ff42d59b4a4d46e3904a86e55f/search/$name"
      ));

      if(response.statusCode == 200){
        var decodeJson = jsonDecode(response.body);
        SuperheroResponse superheroResponse = SuperheroResponse.fromJson(decodeJson);
        return superheroResponse;
      }else{
        return null;
      }
  }
}